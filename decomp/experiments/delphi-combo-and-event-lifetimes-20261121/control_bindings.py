"""Prove fresh VCL references to owned COM GUIDs and retained object storage."""
import re
from uuid import UUID
from address_link import address_fields, image_bytes, relocation_types
from graph_link import bounded_body
from runtime_slots import slot

def recover(v,helper,exp,index,c,n,entries,txt,idr):
    require=helper.require
    mapped,_=helper.symbols(entries)
    source=v.D/'recovered/pascal-vcl-142'
    cr,nr=relocation_types(c),relocation_types(n)
    known={}
    def single(segment,symbol):
        value,=mapped[segment,symbol.casefold()]
        return value
    def raw(im,at,size):
        return image_bytes(im,at,size)
    def field(im,rel,at,offset,expected):
        require(rel.get(at+offset)==3,'Missing relocated operand')
        a=slot(im,at+offset)
        require(expected is None or a==expected,'Different relocated operand target')
        return a
    def call(im,at):
        blob=raw(im,at,5)
        require(blob[0]==0xe8,'Expected direct call')
        return at+5+int.from_bytes(blob[1:],'little',signed=True)
    def zero(im,at,width):
        sec=im.get_section_by_rva(at-im.OPTIONAL_HEADER.ImageBase)
        loc=at-im.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
        length=max(0,min(width,sec.SizeOfRawData-loc))
        require(sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
                and 0<=loc<=loc+width<=sec.Misc_VirtualSize and (not length or raw(im,at,length)==bytes(length)),
                'Expected typed writable zero storage')

    shl=(v.D/'reference/delphi7/Source/Rtl/Win/ShlObj.pas').read_text(encoding='latin1')
    combo=(source/'ComCtrls.pas').read_text(encoding='latin1')
    require('FAutoCompleteIntf: IAutoComplete;' in combo
            and 'CoCreateInstance(CLSID_AutoComplete, nil, CLSCTX_INPROC_SERVER,' in combo,
            'Delphi ComboBoxEx COM access declaration changed')
    iid,=re.findall(r"IAutoComplete = interface\(IUnknown\)\s*\['(\{[^']+\})'\]",shl)
    clsid,=re.findall(r"CLSID_AutoComplete: TGUID = '(\{[^']+\})';",shl)
    cc=single(1,'ComCtrls.TCustomComboBoxEx.CreateWnd')
    combo_slots=[]
    imports=helper.import_thunks(c),helper.import_thunks(n)
    require(idr['comctrls.tcustomcomboboxex.createwnd']=={0x45FBB4},'Native ComboBoxEx owner differs')
    for pe,start,rel,imp in ((c,cc,cr,imports[0]),(n,0x45FBB4,nr,imports[1])):
        require(raw(pe,start+0x279,2)==b'\x50\x68' and raw(pe,start+0x27f,5)==bytes.fromhex('6a016a00a1')
                and raw(pe,start+0x288,1)==b'\x50'
                and imp(call(pe,start+0x289))==(b'ole32.dll',b'CoCreateInstance'),
                'CoCreateInstance COM argument placement differs')
        ia=field(pe,rel,start,0x27b,None)
        cell=field(pe,rel,start,0x284,None)
        ca=field(pe,rel,cell,0,None)
        require(raw(pe,ia,16)==UUID(iid).bytes_le and raw(pe,ca,16)==UUID(clsid).bytes_le
                and not any(ia<=a<ia+16 or ca<=a<ca+16 for a in rel),
                'Complete Delphi COM declarations differ')
        combo_slots.append((ia,cell))
    for i,(symbol,value,kind) in enumerate((('ShlObj.IAutoComplete',iid,'direct_complete_guid'),
                                           ('ShlObj.CLSID_AutoComplete',clsid,'relocated_complete_guid_cell'))):
        a,b=(pair[i] for pair in combo_slots)
        known[a,b]=dict(kind=kind,symbol=symbol,uuid=value,width=16 if i==0 else 4)

    winhelp=(source/'WinHelpViewer.pas').read_text(encoding='latin1')
    require('HelpViewerIntf: ICustomHelpViewer;' in winhelp and 'HelpViewerIntf := Self;' in winhelp
            and 'HelpIntfs.RegisterViewer(HelpViewerIntf, HelpViewer.FHelpManager);' in winhelp,
            'WinHelpViewer interface lifetime differs')
    require(idr['winhelpviewer.initialization']=={0x46F04C}
            and idr['winhelpviewer.twinhelpviewer.create']=={0x46EF60}
            and idr['helpintfs.registerviewer']=={0x43B38C},'WinHelp owner or registration differs')
    win_cell=single(2,'WinHelpViewer.HelpViewerIntf')
    for pe,at,ctor,register,cell,rel in (
        (c,single(1,'WinHelpViewer.WinHelpViewer'),single(1,'WinHelpViewer.TWinHelpViewer.Create'),
         single(1,'HelpIntfs.RegisterViewer'),win_cell,cr),
        (n,0x46F04C,0x46EF60,0x43B38C,0x90002C,nr),
    ):
        require(raw(pe,at+0x38,3)==bytes.fromhex('8bd0a1') and raw(pe,ctor+0x1b,1)==b'\xb8'
                and call(pe,at+0x21)==ctor and call(pe,at+0x3f)==register,
                'WinHelp interface cell is not assigned and read by the class initializer')
        field(pe,rel,at,0x3b,cell)
        field(pe,rel,ctor,0x1c,cell)
        zero(pe,cell,4)
    known[win_cell,0x90002C]=dict(kind='typed_help_viewer_interface',symbol='WinHelpViewer.HelpViewerIntf',width=4)

    app=(source/'AppEvnts.pas').read_text(encoding='latin1')
    require('MultiCaster: TMultiCaster = nil;' in app
            and 'MultiCaster := TMultiCaster.Create(Application);' in app,
            'AppEvnts singleton creation declaration differs')
    require(idr['appevnts.initialization']=={0x8D1488} and idr['appevnts.tmulticaster.create']=={0x8D0944},
            'AppEvnts owner or constructor identity differs')
    original=v.load('_controls_lifetimes_original',exp/'official-vcl-142/build.py')
    names={e['symbol']:e['address'] for e in entries if len(mapped[e['segment'],e['symbol'].casefold()])==1}
    objects,reports=original.objects.pin(c,n,names,index,original.s)
    application,=(a for a,b in objects.items() if b==0x8FC6AC)
    vmt=original.s.class_identity(c,n,'TMultiCaster')
    cell=single(2,'AppEvnts.MultiCaster')
    for pe,at,ctor,vm,app_cell,target,rel in (
        (c,single(1,'AppEvnts.AppEvnts'),single(1,'AppEvnts.TMultiCaster.Create'),vmt[0],application,cell,cr),
        (n,0x8D1488,0x8D0944,vmt[1],0x8FC6AC,0x8FB8A8,nr),
    ):
        body,graph=bounded_body(pe,at,at+51,profile='recovery')
        require(len(body)==51 and body[0x19:0x1b]==b'\x8b\x0d' and body[0x1f:0x24]==bytes.fromhex('8b09b201a1')
                and call(pe,at+0x28)==ctor and body[0x2d]==0xa3,'AppEvnts allocation and store flow differs')
        field(pe,rel,at,0x1b,app_cell)
        field(pe,rel,at,0x24,vm-76)
        field(pe,rel,vm-76,0,vm)
        field(pe,rel,at,0x2e,target)
        zero(pe,target,4)
    known[cell,0x8FB8A8]=dict(kind='typed_multicast_singleton',symbol='AppEvnts.MultiCaster',width=4)
    return known
