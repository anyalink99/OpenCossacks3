"""Owned buffers, real D7 streams, explicit retained-manager models.

Source and installed entry bodies remain untouched. No PE entry, Steam/DLL
loading, engine allocation or natural manager lifetime is executed.
"""
import ast,copy,json,struct,subprocess,re
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];UNIT='pascal-native-tools78'
BRIDGES={
 'NativePairMappings78.NativeClear':'OnClear','NativePairMappings78.NativeAdd':'OnAdd',
 'LiveManagerReaders78.TPostEffectView.BaseRead':'OnBaseRead',
 'LiveManagerReaders78.TPostEffectView.NativeOwner':'OnOwner',
 'LiveManagerReaders78.TRegistryView.Find':'OnFind',
 'LiveManagerReaders78.TLibraryEntryView.NativeKind':'OnKind',
 'LiveManagerReaders78.TFireEffectView.SetNativeManager':'OnManager',
 'LiveManagerReaders78.TFountainEffectView.SetNativeManager':'OnManager',
 'LiveManagerReaders78.TFountainEffectView.SetNativeState':'OnState',
 'LiveManagerReaders78.TFountainEffectView.NativeFinishRead':'OnFinish'}
RTL={0x42a020:'RTLInteger',0x42955c:'RTLBoolean',0x42ad70:'RTLString',0x429e48:'RTLSingle',0x4294d4:'RTLRaw',
     0x405400:'System.@LStrClr',0x405424:'System.@LStrArrayClr',0x404d1c:'System.@HandleFinally'}

HEADER=r'''program NativeToolsChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}
uses Windows,Classes,SysUtils,NativePairMappings78,LiveManagerReaders78;
type PCard=^Cardinal;PInt=^Integer;PSingleValue=^Single;PDoubleValue=^Double;
 TWriterAccess=class(TWriter);
 TBuffer=record Pre:array[0..15]of Byte;Data:array[0..319]of Byte;Post:array[0..15]of Byte;end;
 TEntry=procedure(A,B:Pointer);
var Raw:TMemoryStream;Image:Pointer;ImageSize:Cardinal;
 Checks,Scenarios,Pattern,CaseNo,Effect,I,J,BaseCalls,OwnerCalls,FindCalls,KindCalls,ManagerCalls,StateCalls,FinishCalls,AddCount,ClearCount:Integer;
 SourceMode,Edited:Boolean;Context,SeenState:AnsiString;
 OwnerBuf,Expected,EntryBuf,RootBuf:TBuffer;RootSlot:TRegistryView;
 Owner:TFireEffectView;Fountain:TFountainEffectView;Entry:TLibraryEntryView;
 Entries:array[0..2]of Pointer;HookKeep:array[0..9]of Pointer;RTLKeep:array[0..4]of Pointer;
 SelectedBytes:array[0..2,0..1733]of Byte;
 SelectedSizes:array[0..2]of Integer=(1734,200,732);
 ArgEntry,ArgOwner,ArgReader:Pointer;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
 Stream:TMemoryStream;Writer:TWriterAccess;Reader:TReaderAccess;
 Payload:array[0..15]of Byte;ValueS:Single;ValueD:Double;
 PairTable:Integer;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('FAIL ',Checks,' ',Context);Halt(1);end;end;
procedure InitBuf(var B:TBuffer);begin FillChar(B,SizeOf(B),$A5);FillChar(B.Data,SizeOf(B.Data),0);PCard(@B.Data[0])^:=$51525354;end;
procedure Guards(const B:TBuffer);var X:Integer;begin for X:=0 to15 do begin Check(B.Pre[X]=$A5);Check(B.Post[X]=$A5);end;end;
procedure PatchAddress(Address,Target:Pointer);
var Old,Ignored:Cardinal;
begin Check(Address<>nil);Check(Target<>nil);Check(VirtualProtect(Address,5,PAGE_EXECUTE_READWRITE,Old));
 PByte(Address)^:=$E9;PCard(Cardinal(Address)+1)^:=Cardinal(Target)-Cardinal(Address)-5;
 Check(FlushInstructionCache(GetCurrentProcess,Address,5));Check(VirtualProtect(Address,5,Old,Ignored));end;
procedure Invoke;
asm
 push ebx
 push esi
 push edi
 push ebp
 mov BeforeSP,esp
 mov eax,fs:[0]
 mov BeforeFS,eax
 mov ebx,$11223344
 mov esi,$22334455
 mov edi,$33445566
 mov ebp,$44556677
 mov eax,ArgOwner
 mov edx,ArgReader
 call dword ptr [ArgEntry]
 mov SeenBX,ebx
 mov SeenSI,esi
 mov SeenDI,edi
 mov SeenBP,ebp
 mov AfterSP,esp
 mov eax,fs:[0]
 mov AfterFS,eax
 pop ebp
 pop edi
 pop esi
 pop ebx
end;
procedure CallEntry(Index:Integer;A,B:Pointer);
begin ArgEntry:=Entries[Index];ArgOwner:=A;ArgReader:=B;Invoke;
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);end;
function RTLInteger(R:Classes.TReader):Integer;begin Result:=R.ReadInteger;end;
function RTLBoolean(R:Classes.TReader):Boolean;begin Result:=R.ReadBoolean;end;
function RTLString(R:Classes.TReader):AnsiString;begin Result:=R.ReadString;end;
function RTLSingle(R:Classes.TReader):Single;begin Result:=R.ReadSingle;end;
procedure RTLRaw(R:Classes.TReader;var Buffer;Count:Integer);begin TReaderAccess(R).Read(Buffer,Count);end;
procedure OnBaseRead(A:Pointer;R:Classes.TReader);begin Check(A=Owner);Inc(BaseCalls);Check(R.ReadInteger=-314159);end;
function OnOwner(A:Pointer):Pointer;begin Check(A=Owner);Inc(OwnerCalls);if CaseNo=1 then Result:=nil else Result:=@RootBuf.Data[0];end;
function OnFind(A:TRegistryView;const Name:AnsiString):TLibraryEntryView;
begin Check(A=RootSlot);Check(Name='owned manager');Inc(FindCalls);if CaseNo=3 then Result:=nil else Result:=Entry;end;
function OnKind(A:TLibraryEntryView):Byte;
begin Check(A=Entry);Inc(KindCalls);if CaseNo=6 then Result:=0 else if Effect=0 then Result:=2 else Result:=5;end;
procedure OnManager(A:TFireEffectView;Value:Pointer);
begin Check(A=Owner);Check(Value=Entry.Manager);Inc(ManagerCalls);A.Manager:=Value;end;
procedure OnState(A:TFountainEffectView;const Name:AnsiString);
begin Check(Pointer(A)=Owner);Check(Name='state-'+IntToStr(Pattern));Inc(StateCalls);SeenState:=Name;end;
procedure OnFinish(A:TFountainEffectView);begin Check(Pointer(A)=Owner);Check(StateCalls=1);Inc(FinishCalls);end;
procedure OnClear(Table:Pointer);begin Check(Table=@PairTable);Inc(ClearCount);AddCount:=0;end;
%%KEY_MODEL%%
procedure Bind;
var S:TFileStream;Count:Integer;Kind,A,B:Cardinal;
begin S:=TFileStream.Create(ParamStr(3),fmOpenRead or fmShareDenyWrite);try Check(S.Size mod12=0);Count:=S.Size div12;
 while Count>0 do begin S.ReadBuffer(Kind,4);S.ReadBuffer(A,4);S.ReadBuffer(B,4);
 if Kind=0 then PatchAddress(Pointer(Cardinal(Image)+A-$400000),Pointer(B))
 else begin Check(Kind=1);PatchAddress(Pointer(A),Pointer(B));end;Dec(Count);end;
 finally S.Free;end;end;
procedure TestPairs;
begin Context:='default key mappings';ClearCount:=0;AddCount:=99;CallEntry(0,@PairTable,nil);Check(ClearCount=1);Check(AddCount=82);Inc(Scenarios);end;
procedure TestReaders;
begin
 for Effect:=0 to1 do for Pattern:=0 to7 do for CaseNo:=0 to7 do begin
 Context:='readers';InitBuf(OwnerBuf);InitBuf(EntryBuf);InitBuf(RootBuf);Expected:=OwnerBuf;
 Owner:=TFireEffectView(@OwnerBuf.Data[0]);Fountain:=TFountainEffectView(Owner);Entry:=TLibraryEntryView(@EntryBuf.Data[0]);
 Owner.Manager:=Pointer($12340000);Entry.Manager:=Pointer($12340004);
 if CaseNo=4 then Entry.Manager:=nil;if CaseNo=5 then Entry.Manager:=Owner.Manager;
 RootSlot:=TRegistryView(@RootBuf.Data[0]);if CaseNo=2 then RootSlot:=nil;
 if SourceMode then RegistryReference:=@RootSlot
 else begin Check(PCard(Cardinal(Image)+$4FBFA0)^=Cardinal(Image)+$4F4D4C);PCard(Cardinal(Image)+$4F4D4C)^:=Cardinal(RootSlot);end;
 PCard(@Expected.Data[16])^:=Cardinal(Owner.Manager);if CaseNo=7 then PCard(@Expected.Data[16])^:=Cardinal(Entry.Manager);
 BaseCalls:=0;OwnerCalls:=0;FindCalls:=0;KindCalls:=0;ManagerCalls:=0;StateCalls:=0;FinishCalls:=0;SeenState:='';
 Stream:=TMemoryStream.Create;Writer:=TWriterAccess.Create(Stream,256);
 Writer.WriteInteger(-314159);Writer.WriteInteger(Pattern-3);
 if CaseNo=0 then Writer.WriteString('')else Writer.WriteString('owned manager');
 if Effect=0 then begin
 for I:=0 to2 do begin Writer.WriteBoolean(Pattern and(1 shl I)<>0);Expected.Data[20+I]:=Ord(Pattern and(1 shl I)<>0);end;
 end else begin
 %%FOUNTAIN_WIRE%%
 end;
 Writer.Free;Stream.Position:=0;Reader:=TReaderAccess.Create(Stream,256);
 CallEntry(1+Effect,Owner,Reader);Check(BaseCalls=1);Check(OwnerCalls=Ord(CaseNo<>0));Check(FindCalls=Ord(CaseNo>=3));Check(KindCalls=Ord(CaseNo>=6));Check(ManagerCalls=Ord(CaseNo=7));
 if Effect=0 then begin Check(StateCalls=0);Check(FinishCalls=0);end
 else begin Check(StateCalls=1);Check(FinishCalls=1);Check(SeenState='state-'+IntToStr(Pattern));end;
 Reader.Free;Stream.Free;Check(CompareMem(@OwnerBuf,@Expected,SizeOf(OwnerBuf)));Guards(OwnerBuf);Guards(EntryBuf);Guards(RootBuf);SeenState:='';Inc(Scenarios);
 end;
end;
'''

def program(source):
    # Reuse the existing owned PE loader text, never an old verification run.
    tree=ast.parse((D/'experiments/scene-profiles-62/mapped_fixture.py').read_bytes())
    old=next(ast.literal_eval(node.value)for node in tree.body if isinstance(node,ast.Assign)and any(isinstance(k,ast.Name)and k.id=='PROGRAM'for k in node.targets))
    part=lambda a,b:old[old.index(a):old.index(b)]
    loader=part('function U16','procedure PatchEntry')+part('procedure RelocateImage(','procedure LoadOwnedImage;')+part('procedure LoadOwnedImage;',' ReaderAddress:=')+'end;\n'
    pairs=json.loads((EXP/'mappings.json').read_bytes())['rows']
    arrays='const GoldFirst:array[0..81]of Word=('+','.join(str(x['first'])for x in pairs)+');\n'
    arrays+='GoldSecond:array[0..81]of Word=('+','.join(str(x['second'])for x in pairs)+');\n'
    arrays+='GoldFlags:array[0..81]of Byte=('+','.join(str(x['value'])for x in pairs)+');\n'
    key=arrays+'''procedure OnAdd(Table:Pointer;First,Second:Word;Flags:TPairFlags);
var Bits:Byte;Want:Word;
begin Check(Table=@PairTable);Check(ClearCount=1);Check(AddCount<82);Move(Flags,Bits,1);
 Want:=GoldSecond[AddCount];if Edited and(AddCount=0)then Want:=$28;
 Check(First=GoldFirst[AddCount]);Check(Second=Want);Check(Bits=GoldFlags[AddCount]);Inc(AddCount);end;
'''
    wire=[]
    for q in json.loads((EXP/'wire-schema.json').read_bytes())['fountain']:
        kind=q['kind'];off=q.get('offset');width=q.get('width')
        if kind=='state_name_callback':wire.append("Writer.WriteString('state-'+IntToStr(Pattern));");continue
        if kind=='boolean':wire.append(f'Writer.WriteBoolean((Pattern+{off})and1<>0);Expected.Data[{off}]:=Ord((Pattern+{off})and1<>0);')
        elif kind=='byte':wire.append(f'Writer.WriteInteger(Pattern*10000+{off});Expected.Data[{off}]:=Byte(Pattern*10000+{off});')
        elif kind=='integer':wire.append(f'Writer.WriteInteger(Pattern*97-{off});PInt(@Expected.Data[{off}])^:=Pattern*97-{off};')
        elif kind in('single','double_from_single'):
            wire.append(f'ValueS:=Pattern+{off}/16;Writer.WriteSingle(ValueS);'+(f'PSingleValue(@Expected.Data[{off}])^:=ValueS;'if kind=='single'else f'PDoubleValue(@Expected.Data[{off}])^:=ValueS;'))
        else:
            assert kind=='raw';wire.append(f'for J:=0 to{width-1} do begin Payload[J]:=Byte(Pattern*31+{off}+J);Expected.Data[{off}+J]:=Payload[J];end;Writer.Write(Payload,{width});')
    labels=[x['symbol']for x in json.loads((EXP/'api.json').read_bytes())]
    keep='\n'.join(f'HookKeep[{i}]:=@{label};'for i,label in enumerate(dict.fromkeys(BRIDGES.values())))
    keep+='\n'+'\n'.join(f'RTLKeep[{i}]:=@{label};'for i,label in enumerate(x for x in RTL.values()if not x.startswith('System.')))
    setup=f"begin SourceMode:={'True'if source else'False'};Edited:=ParamStr(2)='1';\n"+keep+'\nLoadOwnedImage;Bind;\n'
    setup+='\n'.join(f'Entries[{i}]:=@{label};'if source else f'Entries[{i}]:=Pointer(Cardinal(Image)+${q["va"]-0x400000:X});'for i,(label,q)in enumerate(zip(labels,json.loads((EXP/'api.json').read_bytes()))))
    setup+='\nfor I:=0 to2 do Move(Entries[I]^,SelectedBytes[I],SelectedSizes[I]);TestPairs;TestReaders;\n'
    setup+='for I:=0 to2 do Check(CompareMem(Entries[I],@SelectedBytes[I],SelectedSizes[I]));Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;WriteLn(\'{"checks":\',Checks,\',"scenarios":\',Scenarios,\',"entry_executed":false}\');end.\n'
    text=HEADER.replace('%%KEY_MODEL%%',key).replace('%%FOUNTAIN_WIRE%%','\n'.join(wire))+loader+setup
    return re.sub(r'\b(to|mod|div|and)(?=[0-9])',r'\1 ',text)

def execute(out,cfg,compiler,images,source):
    import build
    folder=out/UNIT;(folder/'NativeToolsChecks.dpr').write_text(program(source),encoding='ascii')
    settings=copy.deepcopy(cfg);settings.update(entry_point='NativeToolsChecks.dpr',output_image='NativeToolsChecks.exe')
    c=compiler(out,settings);assert c.OPTIONAL_HEADER.ImageBase==0x10000000
    entries=build.base.b.b.b.map_entries((folder/'build/NativeToolsChecks.map').read_text(),c);names={x['symbol']:x['address']for x in entries}
    def host(label):
        if label in names:return names[label]
        values=[v for k,v in names.items()if k.endswith('.'+label)];assert len(values)==1,(label,values);return values[0]
    selected={host(q['symbol'])for q in build.read('api.json')}if source else{q['va']for q in build.read('api.json')}
    if source:pairs=[(1,host(k),host(v))for k,v in BRIDGES.items()]
    else:pairs=[(0,build.read('targets.json')[k],host(v))for k,v in BRIDGES.items()]+[(0,k,host(v))for k,v in RTL.items()]
    assert not selected&{a for _,a,_ in pairs}
    path=folder/'build/native-tools-bindings.bin';path.write_bytes(b''.join(struct.pack('<III',*x)for x in pairs))
    results=[]
    for image,flag in images:
        p=subprocess.run([str(folder/'build/NativeToolsChecks.exe'),str(image),flag,str(path)],cwd=folder,capture_output=True,text=True,timeout=30)
        assert p.returncode==0,(p.returncode,p.stdout,p.stderr);results.append(json.loads(p.stdout))
    return results

def run(out,cfg,compiler,n):
    path=out/'owned-native.exe';path.write_bytes(n.__data__)
    value=execute(out,cfg,compiler,[(path,'0')],True)[0]
    return dict(value,source_entry_models=0,retained_boundary_models=len(BRIDGES),scope='All three source bodies; real pinned wire encoding/decoding; normal-path empty/owner/registry/entry/manager/same/kind gates;128 readers plus full82-pair table. Manager/lookup/base/state/finish/table entry semantics are explicit owned models. Native allocation/lifetime/helper behavior/exception unwinding and PE entry excluded.')

def mapped(out,cfg,compiler,baseline,edited):
    a,b=execute(out,cfg,compiler,[(baseline,'0'),(edited,'1')],False)
    return dict(baseline=a,edited=b,source_entry_models=0,scope='Actual three installed entries in owned full EXEs; HIGHLOW relocation and real RTL bridges. Same explicit retained-boundary models and exclusions as source checks. One default key changes in edited EXE.')
