"""Bind the native Pascal lexer's token method table and published Delphi version."""
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
EXP = v.D/'experiments'
REG = EXP/'tnt-unicode-registration-20261119/registration.py'
PROOF = EXP/'ansi-menu-comparison-20261118/proof.json'
LEXER = EXP/'synedit-78/proof.json'
SYNTAX = v.D/'recovered/pascal-synedit78/upstream/SynHighlighterPas.pas'
INPUTS = (Path(__file__).resolve(), REG, PROOF, LEXER, SYNTAX)
registration = v.load('_syn_pascal_token_cfg', REG)
TABLE = (0x474868,0x8BEEF8)
CONSTRUCTORS = (0x474B78,0x8BF208)
PREFIX = 'SynHighlighterPas.TSynPasSyn.'
CLASS = 'TSynPasSyn'
WRITES = {
    'SpaceProc': 0x183,
    'AsciiCharProc': 0x198,
    'IntegerProc': 0x1AD,
    'StringProc': 0x1C2,
    'NumberProc': 0x1D7,
    'BraceOpenProc': 0x201,
    'RoundOpenProc': 0x26C,
    'PointProc': 0x281,
    'SemicolonProc': 0x293,
    'SlashProc': 0x2A5,
    'ColonOrGreaterProc': 0x2B7,
    'LowerProc': 0x2C9,
    'AddressOpProc': 0x2DB,
    'SymbolProc': 0x2ED,
    'UnknownProc': 0x2FF,
}


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    for suffix in ('AnsiProc','BorProc'):
        symbol = PREFIX+suffix
        row, = [entry for entry in read(LEXER)['functions'] if entry['symbol']==symbol]
        ca, va = row['compiled_va'],row['va']
        left,right = (v.image_bytes(pe,at,row['size']) for pe,at in ((compiled,ca),(native,va)))
        require(mapped[1,symbol.casefold()]=={ca} and v.sha(left)==row['compiled_sha256']
                and v.sha(right)==row['native_sha256']
                and v.replay_link(left,ca,compiled,va,v.proof(row))==right,
                'Different retained Pascal comment helper')
        yield ca,va,dict(kind='Previously matched Pascal lexer comment scanner', symbol=symbol,
                         native_sha256=row['native_sha256'])
    source = SYNTAX.read_text(encoding='latin1')
    if 'fProcTable[I] := UnknownProc;' in source:
        require('if FLine[Run] in LeadBytes then' in source, 'Changed MBCS token logic')
        witness, = [r for r in read(PROOF)['retained_locale_cells'] if r['symbol']=='SysUtils.LeadBytes']
        cell = (0x4785B8,0x8FCD8C)
        for pe, at, target in (
            (compiled,cell[0],next(iter(mapped[2,'sysutils.leadbytes']))),
            (native,cell[1],witness['native']),
        ):
            require(relocation_types(pe).get(at)==3 and v.s.ptr(pe,at)==target,
                    'MBCS token reads alternate locale state')
        require(witness['native_cell']==cell[1] and witness['size']==32,
                'Different native 256-character set')
        yield *cell,dict(kind='Previously verified native SysUtils LeadBytes set', width=32, proof=witness)


def assign_owner(item, compiled, native, ca, mapped):
    symbol = item['symbol'].removeprefix(PREFIX)
    source = SYNTAX.read_text(encoding='latin1')
    require('fProcTable: array[#0..#255] of TProcTableProc;' in source
            and 'MakeMethodTables;' in source
            and f'fProcTable[I] := {symbol};' in source,
            'Changed typed token method table source')
    require(mapped[1,(PREFIX+'MakeMethodTables').casefold()]=={TABLE[0]}
            and mapped[1,(PREFIX+'Create').casefold()]=={CONSTRUCTORS[0]},
            'Different class initializer implementation in compiler MAP')
    site = WRITES[symbol]
    images = compiled,native
    vmts = v.s.class_identity(compiled,native,CLASS)
    observations = []
    for pe, vm, ctor, base, target in zip(images,vmts,CONSTRUCTORS,TABLE,(ca,item['va'])):
        relocs = relocation_types(pe)
        require(relocs.get(vm+44)==3 and v.s.ptr(pe,vm+44)==ctor
                and registration.direct_call(pe,ctor+0x2B0)==base,
                'Different virtual constructor or token table initializer')
        require(v.s.ptr(pe,vm-40) >= 0x78+256*8, 'Token table exceeds class extent')
        require(v.image_bytes(pe,base+site-8,8)==bytes.fromhex('8944c87cc744c878')
                and relocs.get(base+site)==3 and v.s.ptr(pe,base+site)==target,
                'Initializer stores a different bound Delphi method')
        observations.append(dict(class_vmt=vm, constructor=ctor, initializer=base, code_field=base+site))
    return dict(kind='Paired TSynPasSyn virtual constructor and token table method store',
                compiled=observations[0],native=observations[1])


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    owner = assign_owner(item,compiled,native,ca,mapped)
    row = registration.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    row['ownership'] = owner
    return row
