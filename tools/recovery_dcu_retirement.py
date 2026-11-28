"""General exchange of installed stock-DCU slots for proved Pascal at identical intervals.

Version 1 generalizes the reviewed two-slot SysUtils migration. A stock DCU row may
leave its layer only when the same candidate manifest appends a new
``recovered_pascal`` layer that installs a proved body at exactly that interval:
same VA, size, file offset, native baseline hash and routine name, with a link
proof replaying to that native hash. Every other difference to an earlier layer is
left for the ordinary prefix check to reject.

The earlier reviewed SysUtils transition keeps its exact behaviour for its own
pinned base. Retired DCU rows earned no credit; replacements are ordinary new
Pascal layers and still need their full fresh proofs.
"""
import recovery_sysutils_transition as sysutils

VERSION = 1


def routine(symbol):
    """Routine part of a MAP symbol; units may be renamed source copies (Variants -> C3StockVariants)."""
    if not symbol or '.' not in symbol:
        raise ValueError('Replacement needs a qualified MAP symbol')
    name = symbol.split('.', 1)[1].casefold()
    # System's compiler helpers are `_Name` in System.pas and `@Name` in the MAP (System.@LStrClr): one routine
    return '_' + name[1:] if name.startswith('@') else name


def exchange(old, retained, appended):
    """Return the retired rows after checking each against exactly one appended replacement."""
    keep = {row['va'] for row in retained['functions']}
    if retained != dict(old, functions=[row for row in old['functions'] if row['va'] in keep]):
        raise ValueError('Stock DCU layer may only drop whole rows')
    retired = [row for row in old['functions'] if row['va'] not in keep]
    if not retired:
        raise ValueError('Changed stock DCU layer retires no row')
    replacements = {}
    for layer in appended:
        if layer.get('origin') != 'recovered_pascal':
            continue
        for row in layer['functions']:
            replacements.setdefault(row['va'], []).append(row)
    for row in retired:
        found = replacements.get(row['va'], [])
        if len(found) != 1:
            raise ValueError(f'Retired DCU slot {row["va"]:08X} needs exactly one Pascal replacement')
        new, = found
        proof = new.get('link_proof') or {}
        if (new.get('size') != row['size'] or new.get('indexed_bytes') != row['size']
                or new.get('file_offset') != row['file_offset']
                or new.get('baseline_sha256') != row['baseline_sha256']
                or routine(new.get('map_symbol')) != routine(row.get('map_symbol'))
                or proof.get('native_va') != row['va'] or proof.get('size') != row['size']
                or proof.get('native_sha256') != row['baseline_sha256']):
            raise ValueError(f'Pascal replacement changes the DCU interval at {row["va"]:08X}')
    return retired


def normalize_previous(before, after):
    """Authorize reviewed DCU retirements before the ordinary prefix check."""
    stock = [layer for layer in before['pascal_layers'] if layer.get('source_directory') == sysutils.STOCK]
    if stock and sysutils.digest(stock[0]) == sysutils.BEFORE:
        return sysutils.normalize_previous(before, after)
    previous, current = before['pascal_layers'], after['pascal_layers']
    if len(current) < len(previous):
        return before
    appended = current[len(previous):]
    layers = list(previous)
    for index, old in enumerate(previous):
        if old.get('origin') != 'stock_dcu' or current[index] == old:
            continue
        exchange(old, current[index], appended)
        layers[index] = current[index]
    return dict(before, pascal_layers=layers) if layers != previous else before
