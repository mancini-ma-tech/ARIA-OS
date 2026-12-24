"""Boot the original ISO. Require a response from the Live session probe."""
import re, json, pathlib, shutil, socket, subprocess, time
from PIL import Image

out = pathlib.Path("evidence")
out.mkdir()
shutil.copyfile("/usr/share/OVMF/OVMF_VARS_4M.fd", "vars.fd")
subprocess.run(["qemu-img", "create", "-f", "qcow2", "blank.qcow2", "32G"], check=True)
args = """qemu-system-x86_64 -machine q35,accel=kvm:tcg -smbios type=1,product=ARIA-UEFI-TEST -smp 2 -m 4096
-drive if=pflash,format=raw,readonly=on,file=/usr/share/OVMF/OVMF_CODE_4M.fd
-drive if=pflash,format=raw,file=vars.fd
-drive file=blank.qcow2,format=qcow2,if=virtio
-device qemu-xhci -drive if=none,id=stick,format=raw,readonly=on,file=dist/ARIA-OS-Genesis-amd64.iso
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

    def call(name, **args):
        sock.sendall((json.dumps(dict(execute=name, arguments=args))+"\n").encode())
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
    for n in range(1, 41):
        time.sleep(20)
        capture("boot-%02d" % n)
        serial = (out/"serial.log").read_bytes().splitlines()
        if b"ARIA_LIVE_WAYLAND_OK" in serial:
            time.sleep(10)
            capture("plasma")
            print("UEFI, aria, KWin Wayland, Plasma and aria-info confirmed")
            break
        print("Waiting for Plasma", n, "aria present:", b"ARIA_USER_PRESENT" in serial, flush=True)
    else:
        raise RuntimeError("Inspect serial.log, qemu.log and boot screenshots")
finally:
    vm.terminate()
    try:
        vm.wait(timeout=5)
    except subprocess.TimeoutExpired:
        vm.kill()
        vm.wait()

