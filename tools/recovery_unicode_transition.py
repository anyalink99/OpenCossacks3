"""Allow only the two reviewed System UTF-8 stock DCU slot replacements."""
from recovery_sysutils_transition import STOCK, carrier, digest


SOURCE = 'delphi-system-unicode-overloads-20261122'
SEED = 'delphi-system-file-allocator-20261121'
BEFORE = 'af9868c9d2c5d50c43e2570a4ee538a5ea43c3f2455798f0cd7ddfacab067f5e'
AFTER = 'f907973ca1fdbe9ae87960f549a24f0afede22bcd62c84825f5ec35dc001c284'
SLOTS = {0x40772C: (220, 4212620), 0x407808: (309, 4212840)}
FIELDS = ('size', 'file_offset', 'baseline_sha256', 'map_symbol')


def normalize_unicode_previous(before, after):
    """Return the original manifest shape with its two reviewed slots retired."""
    previous, current = before['pascal_layers'], after['pascal_layers']
    stock = [i for i, layer in enumerate(previous) if layer.get('source_directory') == STOCK]
    if len(stock) != 1 or len(current) <= stock[0]:
        return before
    index, = stock
    old, kept = previous[index], current[index]
    if old == kept or digest(old) != BEFORE or digest(kept) != AFTER:
        return before
    if old.get('origin') != 'stock_dcu':
        raise ValueError('Unicode migration requires the pinned stock DCU layer')

    seed = [layer for layer in previous if layer.get('module') == SEED]
    source = [layer for layer in current[len(previous):] if layer.get('module') == SOURCE]
    if (len(seed) != 1 or len(source) != 1 or source[0].get('origin') != 'recovered_pascal'
            or carrier(seed[0]) != carrier(source[0])):
        raise ValueError('Missing reviewed editable Unicode System carrier')

    retired = {row['va']: row for row in old['functions'] if row['va'] in SLOTS}
    remaining = [row for row in old['functions'] if row['va'] not in SLOTS]
    replacements = {row['va']: row for row in source[0]['functions']}
    if (kept != dict(old, functions=remaining) or retired.keys() != SLOTS.keys()
            or len(source[0]['functions']) != len(SLOTS) or replacements.keys() != SLOTS.keys()):
        raise ValueError('Unicode migration must replace exactly the two reviewed slots')

    for va, (size, compiled_va) in SLOTS.items():
        stock_row, new = retired[va], replacements[va]
        proof = new['link_proof']
        if (new.get('unit') != 'System' or new['indexed_bytes'] != size or stock_row['size'] != size
                or any(new[key] != stock_row[key] for key in FIELDS)
                or proof['native_va'] != va or proof['compiled_va'] != compiled_va or proof['size'] != size
                or proof['cfg_profile'] != 'd7-system-source-fixed-slot-v1'
                or proof['native_sha256'] != stock_row['baseline_sha256']
                or proof['compiled_sha256'] != stock_row['baseline_sha256']
                or any(not va <= patch['native_target'] < va + size for patch in proof['patches'])):
            raise ValueError(f'Unicode migration changes the reviewed interval at {va:08X}')

    return dict(before, pascal_layers=[*previous[:index], kept, *previous[index + 1:]])
