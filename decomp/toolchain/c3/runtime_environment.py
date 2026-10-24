"""Owned runtime assets/configuration; never edits an installed game."""
import hashlib,json,os,re,shutil
from pathlib import Path

def inventory(directory,limit=100000):
    directory=Path(directory);rows=[]
    if directory.is_symlink()or getattr(directory.lstat(),'st_file_attributes',0)&0x400:
        raise ValueError('Asset snapshot refuses reparse root: '+str(directory))
    def visit(parent):
        for item in os.scandir(parent):
            info=item.stat(follow_symlinks=False)
            if item.is_symlink()or getattr(info,'st_file_attributes',0)&0x400:
                raise ValueError('Asset snapshot refuses reparse points: '+item.path)
            if item.is_dir(follow_symlinks=False):visit(Path(item.path))
            elif item.is_file(follow_symlinks=False):
                rows.append((Path(item.path),info.st_size,info.st_mtime_ns))
                if len(rows)>limit:raise ValueError('Asset inventory limit exceeded')
    visit(directory);return rows

def copy_tree(source,destination):
    source,destination=Path(source),Path(destination)
    if destination.exists():raise ValueError('Preserve existing asset destination')
    rows=inventory(source);total=sum(size for _,size,_ in rows)
    if shutil.disk_usage(destination.parent).free<total+64*1024*1024:raise ValueError('Not enough disk space for owned asset copy')
    destination.mkdir();report=[]
    for original,size,mtime in rows:
        relative=original.relative_to(source);target=destination/relative;target.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(original,target)
        after=original.stat()
        if after.st_size!=size or after.st_mtime_ns!=mtime:raise ValueError('Source changed while copying: '+str(original))
        # Small mutable files receive content pins; large assets retain exact size/mtime provenance.
        report.append({'path':relative.as_posix(),'size':size,'source_mtime_ns':mtime,
                       'sha256':hashlib.sha256(target.read_bytes()).hexdigest()if size<=16*1024*1024 else None})
    return report

def active_mods(path):
    if not Path(path).exists():return []
    text=Path(path).read_text(encoding='utf-8-sig',errors='replace')
    return re.findall(r'dir\s*=\s*([^\r\n]+)\s+dis\s*=\s*False',text,re.I)

def configure_owned(package,profile='copy'):
    package=Path(package)
    if profile not in ('copy','none'):raise ValueError('Unknown owned mod profile')
    path=package/'mods/mods.ini';before=active_mods(path)
    if profile=='none'and path.exists():
        text=path.read_text(encoding='utf-8-sig');text=re.sub(r'(\bdis\s*=\s*)False',r'\1True',text,flags=re.I)
        path.write_bytes(text.encode('utf-8'))
    config=package/'cossacks.ini'
    if config.exists():
        text=config.read_text(encoding='utf-8-sig');text=re.sub(r'(LogFileEnabled\s*=\s*)false',r'\1true',text,flags=re.I)
        text=re.sub(r'(LogFileRoot\s*=\s*)false',r'\1true',text,flags=re.I)
        # Separate owned document/profile directory; never rewrites the user's cossacks profile.
        text=re.sub(r'(GameSaveDirectoryPath\s*=\s*)[^\r\n]+',lambda m:m[1]+'cossacks-deep-owned-'+package.parent.name+'-'+package.name,text)
        config.write_bytes(text.encode('utf-8'))
    return {'profile':profile,'active_mods_before':before,'active_mods_after':active_mods(path),
            'configs':{name:hashlib.sha256((package/name).read_bytes()).hexdigest()for name in ['mods/mods.ini','cossacks.ini']if(package/name).exists()},
            'claim':'Only owned copies edited. Bulk asset provenance and external Workshop paths require separate review.'}


def bootstrap_owned_profile(package,hardware_info,documents=None):
    """Copy only a prior hardware detection result into a fresh owned profile.

    A fresh profile otherwise opens the configuration utility before the game
    window/context exists. Source hardware.info is read-only; no user profile,
    mod selection, saved game, or installed config is rewritten.
    """
    package,hardware_info=Path(package),Path(hardware_info)
    if hardware_info.name.lower()!='hardware.info' or not hardware_info.is_file():
        raise ValueError('An existing hardware.info is required')
    if hardware_info.is_symlink() or getattr(hardware_info.lstat(),'st_file_attributes',0)&0x400:
        raise ValueError('Hardware source refuses reparse points')
    raw=hardware_info.read_bytes()
    if not raw or len(raw)>1024*1024:raise ValueError('Invalid hardware.info size')
    text=(package/'cossacks.ini').read_text(encoding='utf-8-sig')
    values=re.findall(r'GameSaveDirectoryPath\s*=\s*([^\r\n]+)',text)
    expected='cossacks-deep-owned-'+package.parent.name+'-'+package.name
    if values!=[expected]:raise ValueError('Owned profile configuration does not match package')
    if documents is None:
        import ctypes
        buffer=ctypes.create_unicode_buffer(32768)
        if ctypes.windll.shell32.SHGetFolderPathW(None,5,None,0,buffer):
            raise ValueError('Windows Documents folder is unavailable')
        documents=Path(buffer.value)
    documents=Path(documents).resolve()
    destination=documents/expected
    if destination.parent!=documents or destination.exists():
        raise ValueError('Preserve existing owned profile')
    destination.mkdir()
    target=destination/'hardware.info';target.write_bytes(raw)
    if hardware_info.read_bytes()!=raw:raise ValueError('Hardware source changed while copying')
    return {'source':str(hardware_info.resolve()),'destination':str(target),
            'sha256':hashlib.sha256(raw).hexdigest(),'bytes':len(raw),
            'claim':'Only hardware detection result copied into a fresh owned profile; source remains unchanged.'}

def snapshot(installed,destination):
    installed,destination=Path(installed),Path(destination)
    if destination.exists():raise ValueError('Snapshot destination already exists')
    destination.mkdir(parents=True);report={'source':str(installed.resolve()),'owned_snapshot':str(destination.resolve()),'folders':{}}
    for name in ['data','dlcs','mods','scripts']:
        if(installed/name).is_dir():report['folders'][name]=copy_tree(installed/name,destination/name)
    for item in installed.iterdir():
        if item.is_file()and item.suffix.lower()in ('.dll','.ini','.vdf'):shutil.copyfile(item,destination/item.name)
    report['configuration']=configure_owned(destination,'none')
    (destination/'owned-assets.json').write_bytes((json.dumps(report,indent=2)+'\n').encode())
    return report


def verify_snapshot(directory):
    """Check an owned copy before any game process may write through its junctions.

    The manifest is provenance, not a trust boundary against a malicious author.
    Large assets have size provenance only; small assets have content pins.
    """
    directory=Path(directory).resolve()
    if not directory.is_dir():raise ValueError('Owned asset snapshot directory is missing')
    inventory(directory)  # Reject reparse points anywhere, including mutable trees.
    manifest=directory/'owned-assets.json'
    if not manifest.is_file():raise ValueError('Full owned asset snapshot manifest is required')
    report=json.loads(manifest.read_text(encoding='utf-8'))
    if Path(report.get('owned_snapshot','')).resolve()!=directory:
        raise ValueError('Owned asset snapshot path does not match its manifest')
    source=Path(report.get('source','')).resolve()
    if source==directory or source in directory.parents or directory in source.parents:
        raise ValueError('Owned asset snapshot must be separate from the installed source')
    folders=report.get('folders',{})
    if not {'data','scripts','mods'}<=folders.keys():
        raise ValueError('Owned snapshot is missing required asset folders')
    total=0;small=0;large=0
    for name,entries in folders.items():
        if name not in ('data','dlcs','mods','scripts'):raise ValueError('Unknown snapshot asset folder')
        actual={p.relative_to(directory/name).as_posix():(p,size)for p,size,_ in inventory(directory/name)}
        expected={row['path']:row for row in entries}
        if len(expected)!=len(entries)or set(actual)!=set(expected):
            raise ValueError('Owned asset inventory changed: '+name)
        for relative,row in expected.items():
            path,size=actual[relative]
            # configure_owned deliberately changes only the copied mods.ini.
            configured=report.get('configuration',{}).get('configs',{}).get(name+'/'+relative)
            if not configured and size!=row['size']:
                raise ValueError('Owned asset size changed: '+name+'/'+relative)
            pin=configured or row.get('sha256')
            if pin:
                if hashlib.sha256(path.read_bytes()).hexdigest()!=pin:
                    raise ValueError('Owned asset content changed: '+name+'/'+relative)
                small+=1
            else:large+=1
            total+=size
    if not(directory/'steam_api.dll').is_file():raise ValueError('Owned Steam DLL is missing')
    return {'owned_snapshot':str(directory),'source':str(source),'files':small+large,
            'bytes':total,'content_pinned_files':small,'size_only_files':large,
            'manifest_sha256':hashlib.sha256(manifest.read_bytes()).hexdigest(),
            'claim':'No reparse points; exact folder inventories and small-file content pins. Large assets checked by size, not full cryptographic proof.'}
