"""Version 1 migration of two already installed Delphi SysUtils DCU slots."""
import hashlib
import json


STOCK = 'pascal-stock-rtl'
SOURCE = 'delphi-sysutils-calendar-exception-20261122'
SEED = 'fast-sysutils-106'
BEFORE = '59bd8e645af729318d3cdc5f9302ffbc269cffdba80f27f9ce7860b8dc212257'
AFTER = 'af9868c9d2c5d50c43e2570a4ee538a5ea43c3f2455798f0cd7ddfacab067f5e'
SLOTS = {0x40ECEC: 57, 0x411198: 127}


def digest(layer):
    return hashlib.sha256(json.dumps(layer, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def carrier(layer):
    return {key: value for key, value in layer.items() if key not in ('module', 'claim', 'functions')}


def normalize_previous(before, after):
    """Authorize precisely this ownership exchange before the ordinary prefix check."""
    previous, current = before['pascal_layers'], after['pascal_layers']
    stock = [i for i, layer in enumerate(previous) if layer.get('source_directory') == STOCK]
    if len(stock) != 1 or len(current) <= stock[0] or previous[stock[0]] == current[stock[0]]:
        return before
    index, = stock
    old, retained = previous[index], current[index]
    if (old.get('origin') != 'stock_dcu' or digest(old) != BEFORE or digest(retained) != AFTER):
        raise ValueError('Unreviewed stock RTL layer transition')

    seed = [layer for layer in previous if layer.get('module') == SEED]
    source = [layer for layer in current[len(previous):] if layer.get('module') == SOURCE]
    if len(seed) != 1 or len(source) != 1 or carrier(seed[0]) != carrier(source[0]):
        raise ValueError('Missing reviewed SysUtils source carrier')
    if source[0].get('origin') != 'recovered_pascal':
        raise ValueError('SysUtils replacement requires editable Pascal')

    retired = {row['va']: row for row in old['functions'] if row['va'] in SLOTS}
    kept = [row for row in old['functions'] if row['va'] not in SLOTS]
    replacements = {row['va']: row for row in source[0]['functions']}
    if (retained != dict(old, functions=kept) or retired.keys() != SLOTS.keys()
            or len(source[0]['functions']) != len(SLOTS) or replacements.keys() != SLOTS.keys()):
        raise ValueError('SysUtils transition must replace exactly the two reviewed slots')

    for va, size in SLOTS.items():
        stock_row, source_row = retired[va], replacements[va]
        if (stock_row['size'] != size or source_row['indexed_bytes'] != size
                or any(stock_row[key] != source_row[key]
                       for key in ('size', 'file_offset', 'baseline_sha256', 'map_symbol'))
                or source_row['link_proof']['native_va'] != va
                or source_row['link_proof']['size'] != size
                or source_row['link_proof']['native_sha256'] != stock_row['baseline_sha256']):
            raise ValueError(f'SysUtils replacement changes the reviewed interval at {va:08X}')

    return dict(before, pascal_layers=[*previous[:index], retained, *previous[index + 1:]])
