"""Delphi PACKAGEINFO, Win32 dialog, icon group and VERSIONINFO records."""
import struct
from emitter import Stream

def read_wide(raw,pos):
    start=pos
    while raw[pos:pos+2]!=b'\0\0':
        pos+=2
        if pos+2>len(raw):raise ValueError('Unterminated resource string')
    return raw[start:pos].decode('utf-16le'),pos+2

def read_version(raw,start=0):
    length,n,t=struct.unpack_from('<HHH',raw,start)
    key,p=read_wide(raw,start+6);end=start+length
    p=(p+3)&~3
    node=dict(key=key,text=bool(t))
    if key=='VS_VERSION_INFO':
        fields=struct.unpack_from('<13I',raw,p)
        labels='signature structure_version file_version_ms file_version_ls product_version_ms product_version_ls flag_mask flags os file_type subtype date_ms date_ls'.split()
        node['fixed']=dict(zip(labels,fields))
    elif key=='Translation':
        node['translations']=[list(v) for v in struct.iter_unpack('<HH',raw[p:p+n])]
    elif n:
        if not t:raise ValueError('Unknown binary version field')
        value=raw[p:p+2*n].decode('utf-16le')
        if not value.endswith('\0'):raise ValueError('Expected terminated version text')
        node['value']=value[:-1]
    p+=n*(2 if t else 1)
    kids=[]
    while (p+3)&~3<end:
        p=(p+3)&~3
        child,p=read_version(raw,p);kids.append(child)
    if kids:node['children']=kids
    return node,end

def version(node):
    key=node['key'];value=Stream()
    if 'fixed' in node:
        labels='signature structure_version file_version_ms file_version_ls product_version_ms product_version_ls flag_mask flags os file_type subtype date_ms date_ls'.split()
        for name in labels:value.dword(node['fixed'][name],name)
    elif 'translations' in node:
        for lang,page in node['translations']:value.nums(2,[lang,page],'language and code page')
    elif 'value' in node:value.string(node['value']+'\0',key,True)
    body=Stream();body.string(key+'\0','version key',True)
    body.zeros(-(6+body.size)%4,'version value alignment');body.extend(value)
    for child in node.get('children',[]):
        body.zeros(-(6+body.size)%4,'version child alignment');body.extend(version(child))
    out=Stream();out.nums(2,[6+body.size,value.size//(2 if node['text'] else 1),int(node['text'])],'version block length, value length and type')
    out.extend(body);return out

def read_package(raw):
    flags,requires,count=struct.unpack_from('<III',raw)
    if requires:raise ValueError('Unsupported required package table')
    units=[];p=12
    for _ in range(count):
        flags_unit,lookup=raw[p:p+2];j=raw.index(0,p+2)
        units.append(dict(name=raw[p+2:j].decode('ascii'),flags=flags_unit,lookup_hash=lookup));p=j+1
    if raw[p:]!=bytes((-p)%4):raise ValueError('Unexpected package trailer')
    return dict(flags=flags,units=units)

def package(data):
    out=Stream();out.nums(4,[data['flags'],0,len(data['units'])],'package flags, requires and contains counts')
    for unit in data['units']:
        out.nums(1,[unit['flags'],unit['lookup_hash']],'TUnitName flags and lookup hash')
        out.string(unit['name'],'Pascal unit');out.zeros(1,'unit name terminator')
    out.align(4,'PACKAGEINFO alignment');return out

def dialog(d):
    out=Stream();out.nums(4,[d['style'],d['extended_style']],'DLGTEMPLATE styles')
    out.nums(2,[len(d['controls']),*d['rectangle']],'item count and dialog units')
    for key in ('menu','class','title'):out.string(d[key]+'\0',key,True)
    out.word(d['point_size'],'font size');out.string(d['font']+'\0','typeface',True)
    for c in d['controls']:
        out.align(4,'control alignment')
        out.nums(4,[c['style'],c['extended_style']],'DLGITEMTEMPLATE styles')
        out.nums(2,[*c['rectangle'],c['id'],65535,c['class_ordinal']],'geometry, ID and control class')
        out.string(c['title']+'\0','control title',True);out.word(0,'creation data size')
    return out

def read_dialog(raw):
    style,ext,n,*rect=struct.unpack_from('<IIHhhhh',raw)
    d=dict(style=style,extended_style=ext,rectangle=rect);p=18
    for k in ('menu','class','title'):d[k],p=read_wide(raw,p)
    d['point_size'],=struct.unpack_from('<H',raw,p);d['font'],p=read_wide(raw,p+2)
    controls=[]
    for _ in range(n):
        p=(p+3)&~3;cs,ex,*fields=struct.unpack_from('<IIhhhhHHH',raw,p)
        if fields[-2]!=65535:raise ValueError('Expected ordinal window class')
        title,p=read_wide(raw,p+22)
        if raw[p:p+2]!=b'\0\0':raise ValueError('Unexpected dialog creation data')
        p+=2;controls.append(dict(style=cs,extended_style=ex,rectangle=fields[:4],id=fields[4],class_ordinal=fields[6],title=title))
    if p!=len(raw):raise ValueError('Dialog size mismatch')
    return dict(d,controls=controls)
