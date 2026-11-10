"""Only explicit native models may be patched; selected installed code is immutable."""
import json,re

def protect(program,root,selected,modeled=()):
    current=json.loads((root/'decomp/experiments/asset-libraries-83/api.json').read_bytes())
    allrows={q['va']:q for q in current+selected};modeled=set(modeled);selected_vas={q['va']for q in selected}
    assert not modeled&selected_vas
    patches=[int(x,16)+0x400000 for x in re.findall(r'PatchEntry\(\$([0-9A-Fa-f]+),@',program)]
    assert len(patches)==len(set(patches)) and patches
    for at in patches:
        for va,q in allrows.items():
            assert at+5<=va or va+q['size']<=at or(va in modeled and at==va),'Fixture model overlaps installed proof body'
    checks=[]
    for va,q in sorted(allrows.items()):
        if va not in modeled:checks.append(f'Check((RVA+5<=${va-0x400000:X})or(RVA>=${va+q["size"]-0x400000:X}));')
    needle='begin Check(RVA+5<ImageSize);';assert program.count(needle)==1
    return program.replace(needle,needle+'\n'+'\n'.join(checks)+'\n')
