"""Link independent retained toolbar calls and Delphi's date locale storage."""
from address_link import address_fields, ansi_literal, image_bytes
from runtime_slots import call


def toolbar(v, helper, c, n, mapped, idr, accepted, installed, row, source, prior, paired):
    require = helper.require
    root = 0x45D028
    info = installed[root]
    rc, = mapped[1, 'comctrls.wrapsizehorz']
    name = 'function TToolBar.WrapButtons(var NewWidth, NewHeight: Integer): Boolean;'
    require(row['source']['parent'] == name and info['size'] == 160
            and accepted[root]['ranges'] == [[root, root + 160]]
            and v.sha(image_bytes(n, root, 160)) == info['baseline_sha256'],
            'Different retained horizontal layout helper')
    fc, fn = row['compiled_va'], row['va']
    _, extra = prior.toolbar(v, helper, c, n, mapped, idr, accepted, installed,
        dict(va=root, compiled_va=rc, source={'parent': name}), source, paired)
    require((fc, fn) in extra, 'Unproved WrapHorz entry')
    fields = paired(v, c, n, rc, root, 160)
    old = {q['offset']: q for q in info['link_proof']['patches']}
    offsets = (25, 40, 77, 108, 145)
    for offset in offsets:
        a, b = fields[offset]
        require((a.target, b.target) == (fc, fn) and old[offset]['native_target'] == fn
                and old[offset]['evidence'] == 'pinned_symbol_binding',
                'Different previously verified WrapHorz caller operand')
    return dict(kind='retained_lexical_WrapHorz_calls', parent=root, offsets=offsets,
                native_sha256=info['baseline_sha256'], identity=extra[fc, fn]), {}


def era(v, helper, c, n, mapped, idr, accepted, installed, row, source, paired):
    require = helper.require
    top, append, sibling = 0x40FC10, 0x40F438, 0x40F330
    info, year = installed[top], installed[sibling]
    c_era, n_era = row['compiled_va'], row['va']
    parents = []
    for ca in mapped[1, 'sysutils.datetimetostring']:
        try:
            sites = paired(v, c, n, ca, top, info['size'])
        except ValueError:
            continue
        parents.append((ca, sites))
    (root, sites), = parents
    require(info['size'] == 85 and accepted[top]['ranges'] == [[top, top + 85]]
            and v.sha(image_bytes(n, top, 85)) == info['baseline_sha256']
            and idr['sysutils.datetimetostring'] == {top}
            and idr['sysutils.appendformat'] == {append}
            and idr['sysutils.sub_0040f1c4'] == {n_era},
            'Different retained DateTimeToString overload and lexical ancestry')
    ca = call(c, root + 38)
    require(ca in mapped[1, 'sysutils.appendformat']
            and call(c, root + 52) == ca and call(n, top + 38) == append and call(n, top + 52) == append
            and all((sites[k][0].target, sites[k][1].target) == (ca, append) for k in (39, 53)),
            'Different date formatting frame carrier')
    require(row['source']['parent'] == 'procedure AppendFormat(Format: PChar);'
            and "AppendString(ConvertEraString(Count));" in source
            and "AppendString(ConvertYearString(Count));" in source
            and "EraFormat := 'gg';" in source,
            'Different typed era and year branches in AppendFormat')
    y = call(c, ca + 497)
    require(y in mapped[1, 'sysutils.convertyearstring']
            and accepted[sibling]['ranges'] == [[sibling, sibling + year['size']]]
            and v.sha(image_bytes(n, sibling, year['size'])) == year['baseline_sha256']
            and call(c, ca + 452) == c_era and call(n, append + 456) == n_era
            and call(n, append + 501) == sibling,
            'Different independently named year sibling or adjacent era branch')
    for pe, base, era_at, year_at in ((c, ca, 452, 497), (n, append, 456, 501)):
        for offset in (era_at, year_at):
            prefix = image_bytes(pe, base + offset - 12, 12)
            post = image_bytes(pe, base + offset + 5, 5)
            require(prefix[:7] == bytes.fromhex('598b450850558d') and prefix[7] == 0x55
                    and prefix[9:] == b'\x8b\x45\xf4' and post[:3] == b'\x59\x8b\x45'
                    and post[3] == prefix[8] and post[4] == 0xe8,
                    'Different lexical static link, Count and managed return storage')
    owner = dict(kind='retained_date_overload_and_paired_era_year_calls',
                 grandparent=top, parent=append, sibling=sibling, compiled_parent=ca,
                 era_call_offsets=[452,456], year_call_offsets=[497,501],
                 grandparent_sha256=info['baseline_sha256'])
    extra = {}
    init_n = 0x411F14
    init_c, = mapped[1, 'sysutils.initsyslocale']
    require(idr['sysutils.initsyslocale'] == {init_n}
            and 'TSysLocale = packed record' in source and 'PriLangID: Integer;' in source
            and 'SubLangID: Integer;' in source, 'Different typed System locale declaration')
    prefixes = [bytearray(image_bytes(image, entry, 88)) for image, entry in ((c, init_c), (n, init_n))]
    require(prefixes[0][:9] == bytes.fromhex('558bec81c468feffff')
            and prefixes[1][:9] == bytes.fromhex('558bec81c464feffff'),
            'Different local stack envelope for read-only locale producer witness')
    all_fields = [address_fields(v.decode(raw, entry), entry, image)
                  for raw, entry, image in zip(map(bytes, prefixes), (init_c, init_n), (c,n))]
    stores = {}
    for f, g in zip(*all_fields):
        require((f.offset,f.width,f.kind,f.relative,f.read_width) ==
                (g.offset,g.width,g.kind,g.relative,g.read_width), 'Different initialized locale operand roles')
        stores[f.offset] = f,g
        if not f.relative or f.offset==43:
            for raw in prefixes:
                raw[f.offset:f.offset+f.width] = bytes(f.width)
    prefixes[0][5] = prefixes[1][5] = 0
    require(len(all_fields[0]) == len(all_fields[1]) and prefixes[0] == prefixes[1],
            'Different exact locale producers outside unrelated stack allocation')
    a, b = stores[43]
    imports = helper.import_thunks(c), helper.import_thunks(n)
    require(imports[0](a.target) == imports[1](b.target) == (b'kernel32.dll', b'GetThreadLocale'),
            'Different independently imported locale producer')
    bases = (stores[14][0].target, stores[14][1].target)
    require(mapped[2, 'sysutils.syslocale'] == {bases[0]}, 'Different compiled SysLocale record address')
    for name, offset, initial, dynamic in (('PriLangID',4,24,73),('SubLangID',8,34,84)):
        f, g = stores[initial]
        p, q = stores[dynamic]
        pair = (bases[0] + offset, bases[1] + offset)
        require((f.target, g.target) == (p.target, q.target) == pair
                and all(s.kind == 'image_memory' and s.read_width == 4 for s in (f,g,p,q)),
                'Different initialized locale record member')
        extra[pair] = dict(kind='typed_SysLocale_32bit_field', field=name, offset=offset,
                           initializer=init_n, default_store=initial, query_store=dynamic)
    (imm_c, imm_n), = [(a.target,b.target) for a,b in zip(row['compiled_fields_raw'],row['native_fields_raw'])
                      if a.offset == b.offset == 84 and a.kind == b.kind == 'image_immediate']
    expected = bytes.fromhex('ffffffff02000000676700')
    require(ansi_literal(c,imm_c) == ansi_literal(n,imm_n) == expected,
            'Different complete compiler-produced ANSI era format')
    extra[imm_c,imm_n] = dict(kind='source_owned_Delphi_ANSISTRING', value='gg',
                             references=-1, extent=len(expected), sha256=v.sha(expected))
    return owner, extra
