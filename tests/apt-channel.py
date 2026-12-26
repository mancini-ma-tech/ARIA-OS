"""Exercise the installed helper against a local signed staging archive."""
import pathlib
import runpy
import sys
import tempfile
from unittest.mock import patch

root = pathlib.Path(__file__).resolve().parents[1]
apply = runpy.run_path(str(root / "live/config/includes.chroot/usr/local/bin/aria-channel"))["apply"]
state = apply.__globals__
with tempfile.TemporaryDirectory() as tmp:
    target = pathlib.Path(tmp) / "aria-channel.list"
    state["TARGET"] = target
    with patch.dict(state, verify=lambda: sys.exit(9)):
        try:
            apply("beta")
        except SystemExit as error:
            assert error.code == 9
        else:
            raise AssertionError("Skipped verification")
        assert not target.exists()
    target.write_text("# custom")
    for action in ("beta", "off", "stable", "nightly"):
        try:
            apply(action)
        except ValueError:
            pass
        else:
            raise AssertionError(action)
        assert target.read_text() == "# custom"
    target.unlink()
    with patch.dict(state, verify=lambda: None):
        apply("beta")
        assert target.read_text() == state["SOURCE"]
        apply("off")
        assert not target.exists()
    if len(sys.argv) == 2:
        archive = pathlib.Path(sys.argv[1]).resolve()
        state["KEY"] = archive / "aria-archive-keyring.gpg"
        state["SOURCE"] = f"deb [signed-by={state['KEY']}] {(archive / 'beta').as_uri()}/ ./\n"
        apply("beta")
        assert target.read_text() == state["SOURCE"]
        apply("off")
        assert not target.exists()
print("ARIA_CHANNEL_OK")
