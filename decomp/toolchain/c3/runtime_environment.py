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
        text=re.sub(r'(GameSaveDirectoryPath\s*=\s*)[^\r\n]+',r'\1cossacks-deep-owned-'+package.parent.name,text)
        config.write_bytes(text.encode('utf-8'))
    return {'profile':profile,'active_mods_before':before,'active_mods_after':active_mods(path),
            'configs':{name:hashlib.sha256((package/name).read_bytes()).hexdigest()for name in ['mods/mods.ini','cossacks.ini']if(package/name).exists()},
            'claim':'Only owned copies edited. Bulk asset provenance and external Workshop paths require separate review.'}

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
