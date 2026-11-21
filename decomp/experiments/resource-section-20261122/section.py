"""Lay out the Delphi PE resource tree and serialize the newly owned fields."""
import json
from pathlib import Path
from emitter import Stream
import dib
import metadata

OLD='source-editor-resources'
LAYOUT='source-editor-layouts'
def read(p):return json.loads(p.read_bytes())
def ident(t,n,l):return (t,n,l)

def image_list(source,spec):
    out=Stream()
    out.string('IL','ImageList stream signature')
    out.nums(2,[spec[k] for k in ('version','count','capacity','growth','width','height')],'image list version, allocation and geometry')
    out.dword(spec['background'],'background COLORREF');out.word(spec['flags'],'ILC flags')
    out.nums(2,spec['overlays'],'overlay indices')
    for plane in ('colors','mask'):out.extend(dib.encode(source,spec[plane],bmp=True))
    out.zeros(22,'reserved trailing space in the VCL image list stream')
    field=Stream();field.nums(1,[10],'Delphi vaBinary property');field.dword(out.size,'image list stream length')
    field.extend(out);return field

def payload(source,r,old,forms,resources):
    t,n,l=r['type'],r['name'],r['language']
    out=Stream()
    if (t,str(n),l) in old:
        slot=old[t,str(n),l];out.skip(slot['size'])
        if t==6:out.zeros(slot['resource_size']-slot['size'],'unused capacity of RT_STRING block')
    elif t==10 and n in forms:
        f=forms[n];out.skip(f['offset'])
        field=image_list(source,r['image_list'])
        if field.size!=f['retained']:raise ValueError('Changed fixed-size image list')
        out.extend(field);out.skip(f['size']-f['offset']-field.size)
    elif 'dib' in r:
        if t==1:out.nums(2,r['hotspot'],'cursor hotspot x,y',10)
        out.extend(dib.encode(source,r['dib']))
    elif t in (12,14):
        out.nums(2,[0,2 if t==12 else 1,1],'reserved, group type and image count')
        target=resources[(1 if t==12 else 3,r['image'],l)]
        spec=target['dib'];w,h,_,_,_=dib.raster.load(source/spec['image'])
        if t==12:out.nums(2,[w,2*h],'cursor group dimensions')
        else:out.nums(1,[w%256,h%256,0,0],'icon group dimensions, color count and reserved')
        out.nums(2,[1,spec['bits']],'planes and bits per pixel')
        out.dword(target['size'],'image resource size');out.word(r['image'],'resource ID')
    elif t==5:out=metadata.dialog(read(source/r['description']))
    elif t==16:out=metadata.version(read(source/r['description']))
    elif n=='PACKAGEINFO':out=metadata.package(read(source/r['description']))
    elif n=='DVCLAL':out.skip(r['size'])
    else:raise ValueError('Unclassified resource '+str((t,n,l)))
    if out.size!=r['size']:raise ValueError(f'Resource size changed: {t}/{n} ({out.size} vs {r["size"]})')
    return out

def build(rec,source):
    catalog=read(source/'resources.json');entries=catalog['leaves']
    old={(i['kind'],i['name'],i['language']):i for i in read(rec/OLD/'resources.json')}
    forms={f['name']:f for f in read(rec/LAYOUT/'forms.json')}
    lookup={ident(r['type'],r['name'],r['language']):r for r in entries}
    if len(lookup)!=len(entries):raise ValueError('Duplicate resource identity')
    # The Borland linker lays out the three directory levels breadth first.
    tree={}
    for keys,r in lookup.items():
        t,n,l=keys;tree.setdefault(t,{}).setdefault(n,{})[l]=r
    def order(key):return (0,key.upper()) if isinstance(key,str) else (1,key)
    levels=[[ ((),tree) ]]
    for _ in range(2):
        levels.append([(path+(k,),node[k]) for path,node in levels[-1] for k in sorted(node,key=order)])
    nodes=[item for level in levels for item in level]
    node_offsets={};cursor=0
    for path,node in nodes:
        node_offsets[path]=cursor;cursor+=16+8*len(node)
    sequence=[path+(k,) for path,node in levels[-1] for k in sorted(node,key=order)]
    data_entries={k:cursor+16*i for i,k in enumerate(sequence)};cursor+=16*len(sequence)
    names={}
    for _,node in nodes:
        for k in sorted(node,key=order):
            if isinstance(k,str) and k not in names:
                names[k]=cursor;cursor+=2+len(k.encode('utf-16le'))
    cursor=(cursor+3)&~3
    offsets={}
    for k in sequence:
        offsets[k]=cursor;cursor=(cursor+lookup[k]['size']+3)&~3
    out=Stream()
    for path,node in nodes:
        named=sum(isinstance(k,str) for k in node)
        out.nums(4,[0,catalog['timestamp']],'resource directory characteristics and linker timestamp')
        out.nums(2,[0,0,named,len(node)-named],'directory version and entry counts')
        for k in sorted(node,key=order):
            destination=path+(k,)
            name=(0x80000000|names[k]) if isinstance(k,str) else k
            ptr=(0x80000000|node_offsets[destination]) if len(path)<2 else data_entries[destination]
            out.nums(4,[name,ptr],str(destination))
    for k in sequence:
        r=lookup[k]
        out.nums(4,[catalog['rva']+offsets[k],r['size'],r['codepage'],0],f'data entry {k}')
    for name,offset in names.items():
        if out.size!=offset:raise ValueError('Name pool layout changed')
        out.word(len(name.encode('utf-16le'))//2,'UTF-16 name length');out.string(name,'resource name',True)
    out.align(4,'payload alignment')
    for k in sequence:
        if offsets[k]!=out.size:raise ValueError('Unexpected payload ordering')
        out.extend(payload(source,lookup[k],old,forms,lookup));out.align(4,'next resource alignment')
    out.align(catalog['file_alignment'],'PE file alignment')
    if out.size!=catalog['extent']:raise ValueError('Unexpected section size')
    return out,offsets
