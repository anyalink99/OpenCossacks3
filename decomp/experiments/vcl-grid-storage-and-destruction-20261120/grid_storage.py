"""Witness sparse-list callbacks and the exact Longint writer overload."""
from pathlib import Path

from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG = BASE / 'tnt-unicode-registration-20261119/registration.py'
ABI = BASE / 'ds-array-support-20261117/runtime_abi.py'
NORMALIZED = BASE / 'save-replay-01/runtime_identity.py'
RENDER = BASE / 'vcl-control-render-and-cleanup-20261120/proof.json'
PROPERTY = BASE / 'vcl-property-writes-and-identifiers-20261120/proof.json'
GRID = v.D / 'recovered/pascal-vcl-142/Grids.pas'
CLASSES = v.D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
INPUTS = (HERE / 'grid_storage.py', REG, ABI, NORMALIZED, RENDER, PROPERTY, GRID, CLASSES)
prove_owner = v.load('_grid_storage_extent', REG).prove_owner
writer_abi = v.load('_grid_storage_writer', ABI)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = GRID.read_text(encoding='latin1')
    for name, report in (('FreeItem',RENDER),('CountItem',RENDER),('StoreItem',PROPERTY)):
        require(f'.ForAll(@{name});' in source, 'Missing Pascal callback ' + name)
        symbol = 'Grids.' + name
        row, = (entry for entry in read(report)['functions'] if entry['symbol'] == symbol)
        ca, = mapped[1, symbol.casefold()]
        va, = idr[symbol.casefold()]
        require((ca, va) == (row['compiled_va'], row['va']) and row['status'] == 'full_pascal_exact',
                'Different callback site')
        require(v.sha(v.image_bytes(compiled, ca, row['size'])) == row['compiled_sha256'] and
                v.sha(v.image_bytes(native, va, row['size'])) == row['native_sha256'],
                'Previously proved callback changed')
        yield ca, va, dict(kind='Previously proved sparse-list callback', symbol=symbol,
                           proof=report.relative_to(v.D).as_posix(), body_sha256=row['native_sha256'])
    name = 'classes.twriter.writeinteger'
    ca, va = 0x41FC50, 0x42C238
    require(ca in mapped[1, name] and va in idr[name] and
            'procedure TWriter.WriteInteger(Value: Longint);' in CLASSES.read_text(encoding='latin1') and
            'WriteInteger(itemCount);' in source, 'Changed sparse-list count writer')
    upper = v.code_symbols(map_text, compiled, 'Classes', allow_methods=True)[ca]['upper_bound']
    code, _ = v.s.managed.bounded(compiled, ca, upper, 0)
    original, _ = v.s.managed.bounded(native, va, va + upper - ca, 0)
    require(len(code) == len(original), 'Longint writer extent differs')
    yield ca, va, dict(kind='Unique complete TWriter.WriteInteger(Longint) identity',
                       **writer_abi.unique(code, ca, compiled, native, va))
