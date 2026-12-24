"""Boot the original ISO. Require a response from a terminal in Plasma."""
import re, json, pathlib, shutil, socket, subprocess, time
from PIL import Image

out = pathlib.Path("evidence")
out.mkdir()
shutil.copyfile("/usr/share/OVMF/OVMF_VARS_4M.fd", "vars.fd")
subprocess.run(["qemu-img", "create", "-f", "qcow2", "blank.qcow2", "32G"], check=True)
args = """qemu-system-x86_64 -machine q35,accel=kvm:tcg -smp 2 -m 4096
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

    def key(code):
        call("human-monitor-command", **{"command-line": "sendkey "+code+" 55"})
        time.sleep(.17)

    def type_line(line):
        for char in line:
            key({" ": "spc", "-": "minus", "/": "slash"}.get(char, char))
        key("ret")

    def capture(label):
        call("screendump", filename="frame.ppm")
        path = out/(label+".png")
        with Image.open("frame.ppm") as frame:
            frame.save(path)
        return path

    call("qmp_capabilities")
    for n in range(1, 21):
        time.sleep(25)
        capture("boot-%02d" % n)
        if n < 3 or n % 2:
            continue
        key("alt-f2")
        time.sleep(3)
        type_line("konsole")
        time.sleep(10)
        # Expected text is never typed as a literal, avoiding echo matches.
        type_line("aria-info")
        time.sleep(2)
        type_line("ls /sys/firmware/efi")
        time.sleep(1)
        type_line("pgrep -a -x plasmashell")
        time.sleep(4)
        shot = capture("terminal-%02d" % n)
        text = subprocess.check_output(["tesseract", str(shot), "stdout", "--psm", "6"], text=True)
        shot.with_suffix(".txt").write_text(text)
        if ("efivars" in text.lower() and "aria os" in text.lower()
                and re.search(r"\b[0-9]+ +(?:/usr/bin/)?plasmashell", text.lower())):
            print("UEFI Plasma live session and aria-info detected")
            break
    else:
        raise RuntimeError("Desktop unconfirmed. Inspect screenshots, keyboard layout and OCR.")
finally:
    vm.terminate()
    try:
        vm.wait(timeout=5)
    except subprocess.TimeoutExpired:
        vm.kill()
        vm.wait()
