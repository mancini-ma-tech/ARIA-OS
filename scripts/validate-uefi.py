"""Boot the original ISO. Require a response from the Live session probe."""
import os, re, json, pathlib, shutil, socket, subprocess, time
from PIL import Image

def read_screen(shot, *options):
    try:
        return subprocess.check_output(
            ["tesseract", str(shot), "stdout", *options],
            env=dict(os.environ, OMP_THREAD_LIMIT="1"),
            text=True, timeout=30).lower()
    except subprocess.TimeoutExpired:
        print(f"OCR timeout on {shot}, waiting for next frame", flush=True)
        return ""

def visible_desktop(path):
    # Reject black frames, splash-only screens and missing desktop panel.
    with Image.open(path) as frame:
        sample = frame.convert("RGB").resize((320, 180))
        scene = list(sample.crop((0, 0, 320, 160)).getdata())
        panel = list(sample.crop((0, 164, 320, 180)).getdata())
    violet = sum(b > 52 and b > g + 22 and r > g + 5 for r, g, b in scene)
    controls = sum(min(rgb) > 130 for rgb in panel)
    print("Violet pixels:", violet, "panel highlights:", controls, flush=True)
    return violet > 900 and controls >= 8


out = pathlib.Path("evidence")
out.mkdir()
shutil.copyfile("/usr/share/OVMF/OVMF_VARS_4M.fd", "vars.fd")
subprocess.run(["qemu-img", "create", "-f", "qcow2", "blank.qcow2", "32G"], check=True)
args = """qemu-system-x86_64 -machine q35,accel=kvm:tcg -smbios type=1,product=ARIA-UEFI-TEST -smp 2 -m 4096
-drive if=pflash,format=raw,readonly=on,file=/usr/share/OVMF/OVMF_CODE_4M.fd
-drive if=pflash,format=raw,file=vars.fd
-drive file=blank.qcow2,format=qcow2,if=virtio
-device qemu-xhci -device usb-tablet -device virtio-serial-pci,id=ariaio -chardev null,id=welcomeport -drive if=none,id=stick,format=raw,readonly=on,file=dist/ARIA-OS-Genesis-amd64.iso
-device usb-storage,drive=stick,bootindex=1,removable=on
-display none -vga virtio -nic none -no-reboot
-serial file:evidence/serial.log -qmp unix:qmp.sock,server=on,wait=off""".split()
vm = subprocess.Popen(args, stderr=open(out/"qemu.log", "w"))
try:
    sock = socket.socket(socket.AF_UNIX)
    sock.settimeout(15)
    for _ in range(100):
        if vm.poll() is not None:
            raise RuntimeError("QEMU stopped, see qemu.log")
        if pathlib.Path("qmp.sock").exists():
            break
        time.sleep(.1)
    sock.connect("qmp.sock")
    stream = sock.makefile("rb")
    assert "QMP" in json.loads(stream.readline())

    def call(command, **args):
        sock.sendall((json.dumps(dict(execute=command, arguments=args))+"\n").encode())
        while True:
            msg = json.loads(stream.readline())
            if "error" in msg:
                raise RuntimeError(msg)
            if "return" in msg:
                return msg["return"]

    def capture(label):
        call("screendump", filename="frame.ppm")
        path = out/(label+".png")
        with Image.open("frame.ppm") as frame:
            frame.save(path)
        return path

    call("qmp_capabilities")
    selected = False
    for n in range(1, 41):
        time.sleep(20)
        shot = capture("boot-%02d" % n)
        if not selected and n <= 6:
            menu = read_screen(shot, "--psm", "6")
            if "live system (amd64)" in menu and "enter: boot" in menu:
                call("send-key", keys=[{"type": "qcode", "data": "ret"}])
                selected = True
                print("GRUB: selected default Live entry", flush=True)
        serial = (out/"serial.log").read_bytes().splitlines()
        if b"ARIA_LIVE_WAYLAND_OK" in serial:
            for attempt in range(12):
                time.sleep(10)
                frame = capture("desktop-%02d" % attempt)
                if visible_desktop(frame):
                    shutil.copyfile(frame, out/"plasma.png")
                    break
            else:
                raise RuntimeError("Plasma started but Underground desktop could not be visually confirmed")
            print("UEFI, aria, KWin Wayland, Plasma and aria-info confirmed")
            if "--install" in __import__("sys").argv:
                from installer_vm import exercise
                exercise(call, capture)
            break
        print("Waiting for Plasma", n, "probe:", next((line for line in reversed(serial) if line.startswith(b"ARIA_")), b"no signal"), flush=True)
    else:
        raise RuntimeError("Inspect serial.log, qemu.log and boot screenshots")
finally:
    vm.terminate()
    try:
        vm.wait(timeout=5)
    except subprocess.TimeoutExpired:
        vm.kill()
        vm.wait()

if "--install" in __import__("sys").argv:
    # Reuse the same OVMF variables. No installation media on second boot.
    disk = args[:args.index("qemu-xhci")-1] + [
        "-display","none","-vga","virtio","-nic","none","-no-reboot",
        "-serial","file:evidence/installed.log","-qmp","unix:installed.sock,server=on,wait=off"]
    assert not any("iso" in arg for arg in disk)
    vm = subprocess.Popen(disk, stderr=open(out/"installed-qemu.log","w"))
    try:
        time.sleep(5)
        sock=socket.socket(socket.AF_UNIX)
        sock.settimeout(15)
        sock.connect("installed.sock")
        stream=sock.makefile("rb")
        assert "QMP" in json.loads(stream.readline())
        call("qmp_capabilities")
        for i in range(32):
            time.sleep(20)
            shot=capture("installed-%02d"%i)
            text = read_screen(shot, "-l", "ita+eng", "--psm", "11")
            if "genesis" in text and ("password" in text or "session" in text):
                print("Installed login screen confirmed")
                break
        else:
            raise RuntimeError("Installed login not confirmed")
    finally:
        vm.terminate()
        vm.wait(timeout=15)
