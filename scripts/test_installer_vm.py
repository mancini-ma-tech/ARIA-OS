import unittest
from installer_vm import disposable_disk

class GuardTests(unittest.TestCase):
    def test_partition(self):
        for label in ("cancellare disco","cancella disco","erase disk"):
            for device, size, allow in (("/dev/vda","32,00",True),("/dev/sda","32,00",False),("/dev/vda /dev/sdb","32,00",False),("/dev/vda","132,00",False),("/dev/vda1","32,00",False)):
                words=[(w,0,0) for w in f"vda - {size} gib ({device}) {label}".split()]
                if allow:
                    self.assertEqual(disposable_disk(words)[0],label.split()[0])
                else:
                    with self.assertRaises(RuntimeError):
                        disposable_disk(words)
if __name__ == "__main__": unittest.main()
