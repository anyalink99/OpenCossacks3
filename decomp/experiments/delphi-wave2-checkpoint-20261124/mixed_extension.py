"""Authenticate the exact mixed-build extension used by four older storage proofs."""
import hashlib

ROUTER = "decomp/decomp.py"
PREVIOUS = "6b35d573ba86fc5eb9e084d960023c11eff530517b6972c0eaef049428822828"
PINS = {'decomp/decomp.py': '1fe799c6151439954cba105d3cfa12e647f1883c43824ce10df96d3c3b272211', 'decomp/toolchain/c3/combined_source_install.py': 'b7f4985afb4bf278aa1355c210219c1c2338eabc943073da93bdc5aed30dfbec', 'decomp/toolchain/c3/zlib104_source_install.py': '69c57489917bfbf61a27bb118a7b8aa13d628ce5c9f5d3731e6dac060c747072'}
AFFECTED = {"delphi-dialogs-panel-data-20261122", "delphi-extctrls-color-storage-20261122",
            "delphi-managed-string-storage-20261122", "delphi-vcl-ordinal-options-20261122"}

def historic_reader(read):
    original = read(ROUTER)
    digest = lambda data: hashlib.sha256(data).hexdigest()
    if digest(original) == PREVIOUS:
        return read
    for path,expected in PINS.items():
        if digest(read(path)) != expected:
            raise ValueError("Unreviewed mixed-build extension: "+path)
    extension = b"from zlib104_source_install import mixed_main as build_mixed"
    prior = b"from combined_source_install import mixed_main as build_mixed"
    old = original.replace(extension,prior)
    if original.count(extension) != 1 or digest(old) != PREVIOUS:
        raise ValueError("Different historical entry point")
    return lambda path: old if path==ROUTER else read(path)
