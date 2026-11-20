"""Check the data-file virtual roots, inherited destructor, and file modes."""
from pathlib import Path
import re

from address_link import relocation_types
from dispatch_tables import TABLE_INPUTS, verify_dispatch
from trial import require, v

HERE = Path(__file__).resolve().parent
SOURCE = v.D/'recovered/pascal-glscene-scene/svn-2004-06-30-GLScene/ApplicationFileIO.pas'
INPUTS = (HERE/'datafile_owners.py', SOURCE, *TABLE_INPUTS)


def datafile_bindings(compiled,native,mapped,rows):
    yield from verify_dispatch(compiled,native,mapped,rows)
    images=compiled,native
    parent=0x418CA0,0x42566C
    vmts=v.s.class_identity(compiled,native,'TPersistent')
    source=SOURCE.read_text(encoding='latin1')
    require(mapped[1,'classes.tpersistent.destroy']=={parent[0]} and
            'destructor TDataFile.Destroy;' in source,'Different inherited data-file destructor declaration')
    for pe,at,target in zip(images,vmts,parent):
        require(relocation_types(pe).get(at-4)==3 and v.s.ptr(pe,at-4)==target,
                'Different inherited TPersistent destructor slot')
    yield *parent,dict(kind='Paired inherited TPersistent destructor slot',slot=-4,vmts=vmts)

    pair=0x4244C0,0x4C3D98
    require(re.search(r'TDataFileCapability\s*=\s*\(dfcRead,\s*dfcWrite\)',source,re.I)
            and 'TDataFileCapabilities = set of TDataFileCapability;' in source
            and 'Result:=[dfcRead];' in source
            and all(v.image_bytes(pe,at,4)==b'\x01\0\0\0'
                    and all(at+k not in relocation_types(pe) for k in range(4))
                    for pe,at in zip(images,pair)), 'Different data file read capability set')
    yield *pair,dict(kind='Paired Delphi capabilities set with dfcRead enabled',mask=1)
