"""Operate only the private QMP socket of validate-uefi's throwaway VM."""
import csv
from pathlib import Path
import re
import io
import secrets
import string
import subprocess
import time
import unicodedata
from PIL import Image, ImageOps

def disposable_disk(words):
    text = " ".join(w[0] for w in words)
    devices = set(re.findall(r"/dev/[a-z0-9]+", text))
    if devices != {"/dev/vda"} or not re.search(r"\b32(?:[,.]0+)?\s+gib\b", text):
        raise RuntimeError("Disposable 32 GiB vda not confirmed")
    for first, second in zip(words, words[1:]):
        if (first[0], second[0]) in {("cancellare","disco"), ("cancella","disco"), ("erase","disk")} and abs(first[2]-second[2]) < .02:
            return first
    raise RuntimeError("Cannot identify the erase disk option")


def exercise(call, capture):
    def key(data):
        call("send-key", keys=[{"type":"qcode","data":x} for x in data.split("+")], **{"hold-time":60})
        time.sleep(.20)

    def type_text(text):
        for char in text:
            key("shift+" + char.lower() if char.isupper() else char)

    def keep_awake():
        # Modifier alone has no text or confirmation effect.
        key("shift")

    def page(tag):
        keep_awake()
        path = capture(tag)
        with Image.open(path) as im:
            w,h=im.size
            gray=ImageOps.grayscale(im)
            if gray.getpixel((w//2,h//2)) < 100:
                gray=ImageOps.invert(gray)
            gray.resize((w*2,h*2)).save("ocr.png")
        result=subprocess.check_output(["tesseract","ocr.png","stdout","-l","ita+eng","--psm","11","tsv"],timeout=25,text=True)
        words=[]
        for row in csv.DictReader(io.StringIO(result), delimiter="\t",quoting=csv.QUOTE_NONE):
            text=unicodedata.normalize("NFKD",row["text"] or "").encode("ascii","ignore").decode().strip(" |:._<>»«").lower()
            if text:
                words.append((text,(int(row["left"])+int(row["width"])/2)/(2*w),(int(row["top"])+int(row["height"])/2)/(2*h)))
        path.with_suffix(".txt").write_text(" ".join(i[0] for i in words))
        return words

    def find(words,labels):
        return next((row for row in words if row[0] in labels.split()),None)

    def click(row):
        if not row:
            raise RuntimeError("Missing UI control")
        _,x,y=row
        call("input-send-event",events=[{"type":"abs","data":{"axis":a,"value":int(v*32767)}} for a,v in zip("xy",(x,y))])
        time.sleep(.3)
        for down in (True,False):
            call("input-send-event",events=[{"type":"btn","data":{"button":"left","down":down}}])
            time.sleep(.2)

    def wait_page(tag,labels,tries=8):
        for i in range(tries):
            time.sleep(8)
            words=page("%s-%02d"%(tag,i))
            serial = Path("evidence/serial.log").read_text(errors="replace")
            if tag == "user-ready" and find(words,"dictionary dizionario"):
                raise RuntimeError("Calamares rejected the test account at dictionary validation")
            if "ERROR: FATAL" in serial or "key not found:" in serial:
                raise RuntimeError("Calamares configuration failed; inspect serial.log")
            if tag == "welcome" and "ARIA_INSTALLER_EXIT=" in serial:
                raise RuntimeError("Calamares exited before showing welcome; inspect serial.log")
            if tag in ("welcome","locale","keyboard"):
                if not find([r for r in words if r[1]>.5 and r[2]>.55],labels):
                    continue
            if find(words,labels) and (tag != "welcome" or find(words, "aria benvenuti benvenuto welcome")):
                print("Calamares page detected:", tag, flush=True)
                return words
        raise RuntimeError("Cannot confirm installer page "+tag)

    def advance(words):
        click(find([r for r in words if r[1]>.5 and r[2]>.55],"avanti next"))

    # Only the disposable Live VM receives this named port.
    call("device_add", driver="virtserialport", bus="ariaio.0", id="welcome", chardev="welcomeport", name="org.aria.welcome")
    print("Requested Calamares welcome from the Plasma session", flush=True)
    for tag in ("welcome","locale","keyboard"):
        words=wait_page(tag,"avanti next",32 if tag=="welcome" else 6)
        advance(words)
    words=wait_page("partition","cancellare cancella erase")
    click(disposable_disk(words))
    advance(wait_page("erase-selected","avanti next"))
    words=wait_page("account","password accesso utente")
    # Calamares focuses the full-name field and generates the account name.
    type_text("genesis")
    for _ in range(3):
        key("tab")
    # Interleave character classes so CrackLib cannot classify the password as a word.
    # Letters and digits use layout-independent QMP keys on Italian and US keyboards.
    password="".join(secrets.choice(string.ascii_uppercase)+secrets.choice(string.digits)+secrets.choice(string.ascii_lowercase) for _ in range(8))
    type_text(password)
    key("tab")
    type_text(password)
    advance(wait_page("user-ready","avanti next"))
    words=wait_page("summary","riepilogo summary sommario")
    if set(re.findall(r"/dev/[a-z]+", " ".join(w[0] for w in words))) != {"/dev/vda"}:
        raise RuntimeError("Target not confirmed in summary")
    click(find([r for r in words if r[1]>.5 and r[2]>.55],"installa install"))
    time.sleep(4)
    words=page("confirm")
    confirm=find([r for r in words if .25 < r[1] < .8 and .35 < r[2] < .75],"ora adesso now")
    if not confirm:
        raise RuntimeError("No confirmation dialog on disposable disk")
    click(confirm)
    for i in range(90):
        time.sleep(25)
        words=page("install-%02d"%i)
        if find(words,"fallita failed errore error"):
            raise RuntimeError("Installer reported an error")
        if find([r for r in words if r[1]>.5 and r[2]>.55],"fatto fine done termina finito") and find(words,"riavvia restart riavviare riavvio reboot"):
            print("Calamares reached the final screen",flush=True)
            return
    raise RuntimeError("Calamares completion not confirmed")
