"""Resolve 32-bit formatter and ANSI trim overloads on the material carrier."""
from address_link import image_bytes
from runtime_slots import call


def bindings(v,c,n,mapped,installed,accepted,paired_fields,require):
    sites={}
    reader=installed[0x40C138]
    raw=image_bytes(n,0x40C138,reader['size'])
    require(reader['size']==77 and reader.get('map_symbol')=='SysUtils.Trim'
            and reader['baseline_sha256']==v.sha(raw)
            and accepted[0x40C138]['ranges']==[[0x40C138,0x40C185]], 'Different accepted ANSI Trim')
    equivalent=[]
    for ca in sorted(mapped[1,'sysutils.trim']):
        try:
            fields=paired_fields(v,c,n,ca,0x40C138,77)
            if fields and image_bytes(c,ca,10)==bytes.fromhex('535657558bea8bf88bc7'):
                equivalent.append(ca)
        except ValueError:
            continue
    (source,) = equivalent
    sites[source,0x40C138]=dict(kind='same_accepted_AnsiString_Trim_overload',size=77,
                               sha256=reader['baseline_sha256'])
    integer=[]
    for ca in sorted(mapped[1,'sysutils.inttostr']):
        try:
            fields=paired_fields(v,c,n,ca,0x40C758,29)
            raw=image_bytes(c,ca,29)
            if set(fields)=={12,20} and raw[:11]==bytes.fromhex('5689e683ec1031c95231d2') and raw[24:]==bytes.fromhex('83c4105ec3'):
                integer.append(ca)
        except ValueError:
            continue
    (source,)=integer
    arity32=call(c,source+11)
    require(call(n,0x40C758+11)==0x40C6AC and source-arity32==76
            and paired_fields(v,c,n,arity32,0x40C6AC,76),
            'Different 32-bit integer formatter helper')
    sites[source,0x40C758]=dict(kind='same_Delphi_Int32_integer_to_AnsiString_wrapper',
                               size=29,formatter=0x40C6AC,value='EAX signed integer',result='EDX')
    return sites
