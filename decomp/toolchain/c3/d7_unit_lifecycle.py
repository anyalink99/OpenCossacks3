"""Resolve Delphi lifecycle bodies through the producer's validated startup table."""
from struct import unpack

from address_link import image_bytes, relocation_types, replay_link

PROFILE = 'd7-unit-lifecycle-startup-table-v1'
NATIVE_STARTUP_TABLE = 0x8F0B48


def startup_tables(image):
    relocations = relocation_types(image)

    def code_pointer(address):
        section = image.get_section_by_rva(address-image.OPTIONAL_HEADER.ImageBase)
        return section and bool(section.Characteristics&0x20000000)

    for pointer,kind in relocations.items():
        if kind!=3 or image_bytes(image,pointer,4)!=(pointer+4).to_bytes(4,'little'):
            continue
        header=pointer-4
        try:
            count,=unpack('<I',image_bytes(image,header,4))
            if not 2<=count<=1024:
                continue
            start=pointer+4
            entries=unpack('<'+'I'*(count*2),image_bytes(image,start,count*8))
            if not all((address==0 and start+4*i not in relocations)
                       or (code_pointer(address) and relocations.get(start+4*i)==3)
                       for i,address in enumerate(entries)):
                continue
            yield header,list(zip(entries[::2],entries[1::2]))
        except ValueError:
            continue


def select_table(image, initializers, expected=None):
    matches=[(header,entries) for header,entries in startup_tables(image)
             if (expected is None or header==expected) and
             all(sum(initial==entry[0] for entry in entries)==1 for initial in initializers)]
    if len(matches)!=1:
        raise ValueError('Different complete Delphi startup table')
    return matches[0]


def resolve_layer(mapped, image, rows):
    initializers=[]
    for row in rows:
        proof=row['link_proof']
        initial=proof['compiled_initializer']
        source={**row,'link_proof':{**proof,'compiled_va':initial}}
        initializers.append(mapped.resolve(source))
    _,entries=select_table(image,initializers)
    locations={}
    for row,initial in zip(rows,initializers):
        proof=row['link_proof']
        slot,(init,term)=next((index,pair) for index,pair in enumerate(entries) if pair[0]==initial)
        actual=init if proof['unit_role']=='initialization' else term
        if (proof['unit_role'] not in ('initialization','finalization') or
            proof['compiled_initializer']!=init or proof['compiled_finalizer']!=term or
            proof['compiled_va']!=actual or not actual or proof['compiled_unit_index']!=slot):
            raise ValueError('Different unit role or lifecycle MAP entry')
        locations[row['va']]=actual
    return locations


def replay(code,compiled_va,image,native_va,proof,allow_changes=False):
    if proof.get('cfg_profile')!=PROFILE:
        raise ValueError('Different unit lifecycle replay profile')
    return replay_link(code,compiled_va,image,native_va,proof,False)
