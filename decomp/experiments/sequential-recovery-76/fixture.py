"""Owned source/mapped serializers with real pinned RTL and explicit object models."""
import ast,copy,json,subprocess,struct
from pathlib import Path
EXP=Path(__file__).resolve().parent;UNIT='pascal-recovery-queue-76'
SOURCE_BRIDGES={'C3MeshNative.TPersistentObject.RaiseFilerException':('host','OnError'),'Effects76.TStateView.BaseWrite':('host','OnBaseWrite'),'Effects76.TStateView.BaseRead':('host','OnBaseRead'),'Effects76.TEffectStateView.SetEnabled':('host','OnEnabled'),'FaceGroups76.TFaceView.AddToList':('host','OnFaceAdd'),'Animated76.TNativeListView.GetItem':('host','OnListGet'),'Animated76.TVectorListView.Get':('host','OnVectorGet'),'Animated76.TColorStateView.WriteState':('host','OnColorWrite'),'Animated76.TCurveStateView.WriteState':('host','OnCurveWrite'),'Animated76.TSectionView.GetScalar':('host','OnSectionScalar'),'Animated76.TSectionView.WriteState':('host','OnSectionWrite'),'Animated76.TAnimationParametersView.GetScalar':('host','OnParameterScalar')}
NATIVE_MODELS={0x89d870:'OnError',0x4c4474:'OnBaseWrite',0x4c4490:'OnBaseRead',0x4cc92c:'OnEnabled',0x506454:'OnFaceAdd',0x4c49a8:'OnListGet',0x4aa220:'OnVectorGet',0x890980:'OnColorWrite',0x4e9af0:'OnCurveWrite',0x7ed80c:'OnSectionScalar',0x7ed3d0:'OnSectionWrite',0x7ef7dc:'OnParameterScalar'}
RTL={0x42c238:'RTLWriteInteger',0x42ba14:'RTLWriteBoolean',0x42da78:'RTLWriteString',0x42c108:'RTLWriteSingle',0x42b928:'RTLWriteRaw',0x42a020:'RTLReadInteger',0x42955c:'RTLReadBoolean'}
import fixture_extra
_targets=json.loads((EXP/'targets.json').read_bytes())
SOURCE_BRIDGES.update({k:('host',v)for k,v in fixture_extra.BRIDGES.items()})
NATIVE_MODELS.update({_targets[k]:v for k,v in fixture_extra.BRIDGES.items()})
RTL.update(fixture_extra.RTL)
HEADER=r"""program QueueChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}
uses Windows,Classes,SysUtils,Serializers76,Effects76,Animated76,FaceGroups76,C3MeshNative;
type PCard=^Cardinal;TProc=procedure(Owner,Filer:Pointer);
 TFaceProc=procedure(Owner:TFaceView;A,B,C:TListView);
 TWriterProbe=class(Classes.TWriter);
 TWireReader=class(C3MeshNative.TVirtualReader)
 Values:array[0..2]of Integer;Cursor,RawCalls,LastSize:Integer;
 procedure Read(var Buffer;Count:Integer);override;
 function NextValue:Integer;override;
 function ReadInteger:Integer;override;
 function ReadBoolean:Boolean;override;
 function ReadString:AnsiString;override;
 end;
 TBuf=record Pre:array[0..15]of Byte;Data:array[0..767]of Byte;Post:array[0..15]of Byte;end;
var Raw:TMemoryStream;Image,ReaderAddress:Pointer;ImageSize:Cardinal;
 Entries:array[0..6]of Pointer;HookKeep:array[0..11]of Pointer;RTLKeep:array[0..6]of Pointer;SourceMode,Edited:Boolean;
 Checks,Scenarios,Pattern,SectionCount,ChildCount,VectorCount,CaseNo,I,J,K,N,Calls,FaceCalls,ErrorCalls,EnabledCalls,CapacityCalls:Integer;
 Context:string;OwnerBuf,ParamBuf,ResourceBuf:TBuf;SectionBuf,ChildBuf,RectBuf:array[0..1]of TBuf;
 SectionsBuf:TBuf;ChildrenBuf:array[0..1]of TBuf;VectorBuf:TBuf;ColorBuf:array[0..3]of TBuf;CurveBuf:array[0..2]of TBuf;
 S:TAnimatedSpriteView;P:TAnimationParametersView;Res:TResourceView;
 Sections:TNativeListView;Children:array[0..1]of TNativeListView;Sec:array[0..1]of TSectionView;Child:array[0..1]of TSectionChildView;
 Vectors:TVectorListView;VectorData:array[0..1]of Animated76.TVector4;
 Stream:TMemoryStream;Writer:TWriterAccess;Reader:Classes.TReader;Filer:TWireReader;
 ListBuf:TBuf;List:TListFilerView;Payload:array[0..127]of Byte;VTable:array[0..31]of Pointer;
 FaceBuf,GroupsBuf,MeshBuf:TBuf;Face:TFaceView;Groups:TGroupsView;Mesh:TMeshView;Dest:array[0..2]of TListView;
 Before:TBuf;ArgEntry,ArgOwner,ArgFiler:Pointer;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('FAIL ',Checks,' ',Context);Halt(1);end;end;
procedure RTLWriteInteger(W:Classes.TWriter;Value:Longint);begin W.WriteInteger(Value);end;
procedure RTLWriteBoolean(W:Classes.TWriter;Value:Boolean);begin W.WriteBoolean(Value);end;
procedure RTLWriteString(W:Classes.TWriter;const Value:AnsiString);begin W.WriteString(Value);end;
procedure RTLWriteSingle(W:Classes.TWriter;Value:Single);begin W.WriteSingle(Value);end;
procedure RTLWriteRaw(W:Classes.TWriter;var Buffer;Count:Longint);begin TWriterProbe(W).Write(Buffer,Count);end;
function RTLReadInteger(R:Classes.TReader):Longint;begin Result:=R.ReadInteger;end;
function RTLReadBoolean(R:Classes.TReader):Boolean;begin Result:=R.ReadBoolean;end;
procedure InitBuf(var B:TBuf);begin FillChar(B,SizeOf(B),$A5);FillChar(B.Data,SizeOf(B.Data),0);end;
procedure Guard(const B:TBuf);var X:Integer;begin for X:=0 to 15 do begin Check(B.Pre[X]=$A5);Check(B.Post[X]=$A5);end;end;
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
 mov edx,ArgFiler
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
begin ArgEntry:=Entries[Index];ArgOwner:=A;ArgFiler:=B;Invoke;
 Context:='ABI';Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);end;
procedure OnBaseWrite(Owner:Pointer;W:Classes.TWriter);begin Check(Owner<>nil);W.WriteInteger(-314159);end;
procedure OnBaseRead(Owner:Pointer;R:Classes.TReader);begin Check(Owner<>nil);Check(R.ReadInteger=-314159);end;
procedure OnEnabled(Owner:TEffectStateView;Value:Boolean);begin Inc(EnabledCalls);Owner.Enabled:=Value;end;
procedure OnError(Owner:Pointer;Version:Integer);begin Inc(ErrorCalls);Check(Version=77);raise Exception.Create('owned version boundary');end;
procedure OnCapacity(Owner:TListFilerView;Value:Integer);begin Inc(CapacityCalls);Check(Owner=List);Check(Value>=0);Owner.Capacity:=Value;end;
procedure TWireReader.Read(var Buffer;Count:Integer);var X:Integer;
begin Inc(RawCalls);LastSize:=Count;Check(@Buffer=@Payload[0]);Check((Count>=0)and(Count<=SizeOf(Payload)));for X:=0 to Count-1 do PByte(Cardinal(@Buffer)+Cardinal(X))^:=Byte(X+17);end;
function TWireReader.NextValue:Integer;begin Check(False);Result:=0;end;
function TWireReader.ReadInteger:Integer;begin Check(Cursor<=2);Result:=Values[Cursor];Inc(Cursor);end;
function TWireReader.ReadBoolean:Boolean;begin Check(False);Result:=False;end;
function TWireReader.ReadString:AnsiString;begin Check(False);Result:='';end;
function SectionIndex(Owner:Pointer):Integer;begin if Owner=Sec[0]then Result:=0 else if Owner=Sec[1]then Result:=1 else begin Check(False);Result:=0;end;end;
function OnListGet(Owner:TNativeListView;Index:Integer):TObject;
var X:Integer;
begin Check(Index>=0);if Owner=Sections then begin Check(Index<SectionCount);Result:=TObject(Sec[Index]);end
 else begin if Owner=Children[0]then X:=0 else begin Check(Owner=Children[1]);X:=1;end;Check(Index<ChildCount);Result:=TObject(Child[Index]);end;end;
function OnVectorGet(Owner:TVectorListView;Index:Integer):Animated76.TVector4;
begin Check(Owner=Vectors);Check((Index>=0)and(Index<VectorCount));Result:=VectorData[Index];end;
procedure OnColorWrite(Owner:TColorStateView;W:Classes.TWriter);
var X:Integer;
begin X:=0;while(X<4)and(Pointer(Owner)<>@ColorBuf[X].Data[0])do Inc(X);Check(X<4);W.WriteInteger($C000+X);end;
procedure OnCurveWrite(Owner:TCurveStateView;W:Classes.TWriter);
var X:Integer;
begin X:=0;while(X<3)and(Pointer(Owner)<>@CurveBuf[X].Data[0])do Inc(X);Check(X<3);W.WriteInteger($D000+X);end;
function OnSectionScalar(Owner:TSectionView):Single;begin Result:=SectionIndex(Owner)+0.5;end;
procedure OnSectionWrite(Owner:TSectionView;W:Classes.TWriter);begin W.WriteInteger($E000+SectionIndex(Owner));end;
function OnParameterScalar(Owner:TAnimationParametersView):Single;begin Check(Owner=P);Result:=Pattern+0.25;end;
procedure OnFaceAdd(Owner:TFaceView;Source,Destination,Indices:TListView);
begin Check(Owner=Face);case FaceCalls of
0:begin Check(Source=Mesh.Vertices);Check(Destination=Dest[0]);Check(Indices=Face.VertexIndices);end;
1:begin Check(Source=Mesh.TexCoords);Check(Destination=Dest[1]);Check(Indices=Face.TexCoordIndices);end;
2:begin Check(Source=Mesh.Normals);Check(Destination=Dest[2]);Check(Indices=Face.NormalIndices);end;
else Check(False);end;Inc(FaceCalls);end;
procedure PatchHost(At,Target:Cardinal);
var Old,Unused:Cardinal;
begin Check(VirtualProtect(Pointer(At),5,PAGE_EXECUTE_READWRITE,Old));PByte(At)^:=$E9;PCard(At+1)^:=Target-At-5;Check(VirtualProtect(Pointer(At),5,Old,Unused));Check(FlushInstructionCache(GetCurrentProcess,Pointer(At),5));end;
procedure PatchEntry(RVA:Cardinal;Target:Pointer);forward;
procedure Bind;
var B:TFileStream;Kind,At,Target:Cardinal;
begin B:=TFileStream.Create(ParamStr(3),fmOpenRead or fmShareDenyNone);try Check(B.Size mod 12=0);
while B.Position<B.Size do begin B.ReadBuffer(Kind,4);B.ReadBuffer(At,4);B.ReadBuffer(Target,4);
 if Kind=0 then PatchEntry(At-$400000,Pointer(Target))
 else if Kind=1 then PatchHost(At,Target)
 else begin Check(Kind=2);PatchHost(At,Cardinal(Image)+Target-$400000);end;
end;finally B.Free;end;Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));end;
procedure NewStream;begin Stream:=TMemoryStream.Create;Writer:=TWriterAccess.Create(Stream,4096);end;
procedure ReadStream;begin Writer.Free;Writer:=nil;Stream.Position:=0;Reader:=Classes.TReader.Create(Stream,4096);end;
procedure EndStream;begin Reader.Free;Reader:=nil;Stream.Free;Stream:=nil;end;
procedure TestList;
var X,Y:Integer;Proc:TProc;
begin InitBuf(ListBuf);List:=TListFilerView(@ListBuf.Data[0]);FillChar(VTable,SizeOf(VTable),0);VTable[16]:=@OnCapacity;PCard(List)^:=Cardinal(@VTable[0]);List.Data:=@Payload[0];
 Filer:=TWireReader(TWireReader.NewInstance);try
 for X:=0 to 2 do for Y:=0 to 2 do begin
  Filer.Values[0]:=0;Filer.Values[1]:=X;Filer.Values[2]:=1 shl Y;Filer.Cursor:=0;Filer.RawCalls:=0;CapacityCalls:=0;FillChar(Payload,SizeOf(Payload),$A5);Before:=ListBuf;
  CallEntry(0,List,Filer);Context:='list state';Check(List.Count=X);Check(List.Capacity=X);Check(List.ItemSize=1 shl Y);Check(Filer.Cursor=3);Check(CapacityCalls=1);
  if(X>0)or Edited then begin Check(Filer.RawCalls=1);Check(Filer.LastSize=X*(1 shl Y));end else Check(Filer.RawCalls=0);
  for N:=0 to 767 do if not(((N>=8)and(N<16))or((N>=32)and(N<36)))then Check(ListBuf.Data[N]=Before.Data[N]);
  for N:=0 to High(Payload)do if N<X*(1 shl Y)then Check(Payload[N]=Byte(N+17))else Check(Payload[N]=$A5);Guard(ListBuf);Inc(Scenarios);
 end;
 Filer.Values[0]:=77;Filer.Cursor:=0;ErrorCalls:=0;Before:=ListBuf;Proc:=TProc(Entries[0]);try Proc(List,Filer);Check(False);except on E:Exception do Check(E.Message='owned version boundary');end;
 Check(ErrorCalls=1);Check(Filer.Cursor=1);for N:=0 to 767 do Check(ListBuf.Data[N]=Before.Data[N]);Guard(ListBuf);Inc(Scenarios);
 finally Filer.Free;end;
end;
procedure TestStates;
var X:Integer;State:TEffectStateView;
begin InitBuf(OwnerBuf);State:=TEffectStateView(@OwnerBuf.Data[0]);
 for X:=0 to 1 do begin
  State.Enabled:=X<>0;NewStream;CallEntry(1,State,Writer);ReadStream;Check(Reader.ReadInteger=-314159);Check(Reader.ReadInteger=0);EndStream;Inc(Scenarios);
  NewStream;CallEntry(3,State,Writer);ReadStream;Check(Reader.ReadInteger=-314159);Check(Reader.ReadInteger=0);Check(Reader.ReadInteger=0);Check(Reader.ReadBoolean=State.Enabled);EndStream;Inc(Scenarios);
  NewStream;Writer.WriteInteger(-314159);Writer.WriteInteger(17);ReadStream;CallEntry(2,State,Reader);EndStream;Inc(Scenarios);
  NewStream;Writer.WriteInteger(-314159);Writer.WriteInteger(23);Writer.WriteInteger(29);Writer.WriteBoolean(X=0);ReadStream;EnabledCalls:=0;CallEntry(4,State,Reader);Check(EnabledCalls=1);Check(State.Enabled=(X=0));EndStream;Guard(OwnerBuf);Inc(Scenarios);
 end;
end;
procedure TestFace;
var X:Integer;FaceProc:TFaceProc;
begin InitBuf(FaceBuf);InitBuf(GroupsBuf);InitBuf(MeshBuf);Face:=TFaceView(@FaceBuf.Data[0]);Groups:=TGroupsView(@GroupsBuf.Data[0]);Mesh:=TMeshView(@MeshBuf.Data[0]);
 Face.Owner:=Groups;Groups.Owner:=Mesh;Mesh.Vertices:=TListView($11110000);Mesh.Normals:=TListView($22220000);Mesh.TexCoords:=TListView($33330000);Face.VertexIndices:=TListView($44440000);Face.NormalIndices:=TListView($55550000);Face.TexCoordIndices:=TListView($66660000);
 FaceProc:=TFaceProc(Entries[6]);for X:=0 to 1 do begin Dest[0]:=nil;Dest[1]:=nil;Dest[2]:=nil;if X<>0 then begin Dest[0]:=TListView($77770000);Dest[1]:=TListView($88880000);Dest[2]:=TListView($99990000);end;
 FaceCalls:=0;FaceProc(Face,Dest[0],Dest[1],Dest[2]);Check(FaceCalls=3);Guard(FaceBuf);Guard(GroupsBuf);Guard(MeshBuf);Inc(Scenarios);end;
end;
"""

def program(source):
    old_tree=ast.parse((EXP.parent/'scene-profiles-62/mapped_fixture.py').read_text())
    old=next(ast.literal_eval(q.value)for q in old_tree.body if isinstance(q,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='PROGRAM'for t in q.targets))
    def part(a,b):return old[old.index(a):old.index(b)]
    loader=part('procedure LoadOwnedImage;','procedure Test;').replace('PatchEntry($496A8C,@OnReadInteger);','').replace('Move(ReaderAddress^,Selected,SizeOf(Selected));','')
    schema=json.loads((EXP/'wire-schema.json').read_bytes());init=[];colors=[];curves=[]
    for owner,fields in schema['fields'].items():
        who='S'if owner=='Self'else'P'
        for at,(name,kind)in sorted(fields.items(),key=lambda q:int(q[0])):
            at=int(at);init.append(f"Context:='{who}.{name} offset';Check(Cardinal(@{who}.{name})-Cardinal({who})={at});")
            if kind in ['Resource','Parameters','List','Vectors']:continue
            if kind=='Integer':value=f'-{at*17+1}+Pattern'
            elif kind=='Single':value=f'({at}+Pattern)*0.125'
            elif kind=='Boolean':value=f'(({at}+Pattern)and 1)<>0'
            elif kind=='Byte':value='Byte(Pattern mod 3)'
            elif kind=='AnsiString':value="'wire'#0'value'"
            elif kind=='Raw1':value=f'Byte({at}+Pattern)'
            elif kind=='Raw12':init.append(f'for N:=0 to 11 do {who}.{name}[N]:=Byte({at}+N+Pattern);');continue
            elif kind=='Color':colors.append(name);value=f'TColorStateView(@ColorBuf[{len(colors)-1}].Data[0])'
            elif kind=='Curve':curves.append(name);value=f'TCurveStateView(@CurveBuf[{len(curves)-1}].Data[0])'
            else:raise ValueError(kind)
            init.append(f'{who}.{name}:={value};')
    golden=[]
    for s in schema['statements']:
        s=s.strip().replace('TWriterAccess(Writer).Write','Writer.Write').replace('Parameters.','P.')
        for at,(name,kind)in schema['fields']['Self'].items():s=s.replace('('+name+')','(S.'+name+')')
        if s.startswith('Writer.WriteInteger('):golden.append('Check(Reader.ReadInteger='+s[len('Writer.WriteInteger('):-2]+');')
        elif s.startswith('Writer.WriteBoolean('):golden.append('Check(Reader.ReadBoolean='+s[len('Writer.WriteBoolean('):-2]+');')
        elif s.startswith('Writer.WriteString('):golden.append('Check(Reader.ReadString='+s[len('Writer.WriteString('):-2]+');')
        elif s.startswith('Writer.WriteSingle('):golden.append('Check(Reader.ReadFloat='+s[len('Writer.WriteSingle('):-2].replace('P.GetScalar','Pattern+0.25')+');')
        elif s.startswith('Writer.Write('):
            expr,count=s[len('Writer.Write('):-2].split(',');golden.append(f'Check(Reader.ReadFloat=0);')if False else None
            golden.append(f'TReaderProbe(Reader).Read(RawExpected,{count});Check(CompareMem(@RawExpected,@{expr},{count}));')
        elif '.WriteState(Writer)'in s:
            expr=s.split('.WriteState')[0];name=expr.split('.')[1];golden.append(f'Check(Reader.ReadInteger=${"C"if name in colors else"D"}000+{colors.index(name)if name in colors else curves.index(name)});')
        else:raise ValueError(s)
    header=HEADER.replace('TWriterProbe=class(Classes.TWriter);','TWriterProbe=class(Classes.TWriter);TReaderProbe=class(Classes.TReader);').replace('Before:TBuf;','RawExpected:array[0..31]of Byte;VExpected:Animated76.TVector4;Before:TBuf;')
    header=header.replace('uses Windows,Classes,SysUtils,Serializers76,Effects76,Animated76,FaceGroups76,C3MeshNative;', 'uses Windows,Classes,SysUtils,Serializers76,Effects76,Animated76,FaceGroups76,C3MeshNative,ListReaders76,FaceFilers76,BehaviourFilers76,FallFilers76,TailFilers76;')
    header=header.replace('Entries:array[0..6]',f"Entries:array[0..{len(json.loads((EXP/'api.json').read_bytes()))-1}]")
    header=header.replace('HookKeep:array[0..11]',f'HookKeep:array[0..{len(NATIVE_MODELS)-1}]').replace('RTLKeep:array[0..6]',f'RTLKeep:array[0..{len(RTL)-1}]')
    header=header.replace('procedure Check(B:Boolean);',fixture_extra.DECL+'\nprocedure Check(B:Boolean);')+fixture_extra.CODE
    animation=r"""
procedure TestAnimation;
var A,B,X:Integer;V:Animated76.TVector4;
begin
 for Pattern:=0 to 2 do for CaseNo:=0 to 3 do begin
 InitBuf(OwnerBuf);InitBuf(ParamBuf);InitBuf(ResourceBuf);InitBuf(SectionsBuf);InitBuf(VectorBuf);
 S:=TAnimatedSpriteView(@OwnerBuf.Data[0]);P:=TAnimationParametersView(@ParamBuf.Data[0]);Res:=TResourceView(@ResourceBuf.Data[0]);Sections:=TNativeListView(@SectionsBuf.Data[0]);Vectors:=TVectorListView(@VectorBuf.Data[0]);
 for A:=0 to 3 do InitBuf(ColorBuf[A]);for A:=0 to 2 do InitBuf(CurveBuf[A]);
 S.Parameters:=P;P.Sections:=Sections;S.Resource:=nil;if CaseNo and 1<>0 then S.Resource:=Res;Res.Name:='resource';
 SectionCount:=CaseNo mod 3;ChildCount:=Pattern mod 3;VectorCount:=Pattern mod 3;Sections.Count:=SectionCount;Vectors.Count:=VectorCount;
 P.Vectors:=nil;if CaseNo>=2 then P.Vectors:=Vectors;
 for A:=0 to 1 do begin InitBuf(SectionBuf[A]);InitBuf(ChildBuf[A]);InitBuf(RectBuf[A]);InitBuf(ChildrenBuf[A]);
 Sec[A]:=TSectionView(@SectionBuf[A].Data[0]);Child[A]:=TSectionChildView(@ChildBuf[A].Data[0]);Children[A]:=TNativeListView(@ChildrenBuf[A].Data[0]);Children[A].Count:=ChildCount;
 Sec[A].Children:=Children[A];Sec[A].Text:='section';Sec[A].Mode:=A;Sec[A].I00C:=A+1;Sec[A].I010:=A+2;Sec[A].I014:=A+3;Sec[A].I018:=A+4;Sec[A].I01C:=A+5;Sec[A].I020:=A+6;Sec[A].I03C:=A+7;Sec[A].I040:=A+8;
 Sec[A].Rectangle:=TRectangleView(@RectBuf[A].Data[0]);Sec[A].Rectangle.I008:=10;Sec[A].Rectangle.I00C:=20;Sec[A].Rectangle.I010:=30;Sec[A].Rectangle.I014:=40;
 Child[A].I00C:=A+101;Child[A].I010:=A+102;Child[A].I014:=A+103;Child[A].I018:=A+104;
 for B:=0 to 3 do VectorData[A,B]:=A*4+B+0.125;end;
 %%INIT%%
 S.Enabled:=Pattern and 1<>0;Before:=OwnerBuf;NewStream;CallEntry(5,S,Writer);ReadStream;
 Context:='animated wire';Check(Reader.ReadInteger=-314159);Check(Reader.ReadInteger=0);Check(Reader.ReadInteger=0);Check(Reader.ReadBoolean=S.Enabled);Check(Reader.ReadInteger=5);
 if S.Resource=nil then Check(Reader.ReadString='')else Check(Reader.ReadString=Res.Name);
 Check(Reader.ReadInteger=SectionCount);
 for A:=0 to SectionCount-1 do begin
 Check(Reader.ReadInteger=A+1);Check(Reader.ReadInteger=A+2);Check(Reader.ReadInteger=A+3);Check(Reader.ReadInteger=A+4);Check(Reader.ReadInteger=A+5);Check(Reader.ReadString='section');Check(Reader.ReadInteger=ChildCount);
 for B:=0 to ChildCount-1 do begin Check(Reader.ReadInteger=B+101);Check(Reader.ReadInteger=B+102);Check(Reader.ReadInteger=B+103);Check(Reader.ReadInteger=B+104);end;
 Check(Reader.ReadInteger=A);Check(Reader.ReadInteger=A+6);Check(Reader.ReadFloat=A+0.5);
 Check(Reader.ReadInteger=10);Check(Reader.ReadInteger=20);Check(Reader.ReadInteger=30);Check(Reader.ReadInteger=40);Check(Reader.ReadInteger=A+7);Check(Reader.ReadInteger=A+8);Check(Reader.ReadInteger=$E000+A);end;
 %%GOLDEN%%
 if P.Vectors=nil then Check(Reader.ReadInteger=0)else begin Check(Reader.ReadInteger=VectorCount);for A:=0 to VectorCount-1 do begin TReaderProbe(Reader).Read(V,16);Check(CompareMem(@V,@VectorData[A],16));end;end;
 Check(Reader.ReadInteger=P.Integer1D0);Check(Reader.ReadFloat=P.Single1D4);Check(Reader.ReadFloat=P.Single1D8);EndStream;
 for N:=0 to 767 do Check(OwnerBuf.Data[N]=Before.Data[N]);Guard(OwnerBuf);Guard(ParamBuf);Guard(ResourceBuf);Guard(SectionsBuf);Guard(VectorBuf);
 for A:=0 to 1 do begin Guard(SectionBuf[A]);Guard(ChildBuf[A]);Guard(RectBuf[A]);Guard(ChildrenBuf[A]);Sec[A].Text:='';end;
 %%CLEAR%%
 Res.Name:='';Inc(Scenarios);
 end;
end;
"""
    clear='\n'.join(f'{"S"if owner=="Self"else"P"}.{name}:=\'\';'for owner,fields in schema['fields'].items()for at,(name,kind)in fields.items()if kind=='AnsiString')
    animation=animation.replace('%%INIT%%','\n'.join(init)).replace('%%GOLDEN%%','\n'.join(golden)).replace('%%CLEAR%%',clear).replace('Reader.ReadFloat','Reader.ReadSingle')
    keep='\n'.join(f'HookKeep[{i}]:=@{label};'for i,label in enumerate(NATIVE_MODELS.values()))
    keep+='\n'+'\n'.join(f'RTLKeep[{i}]:=@{label.replace("Classes.TWriter.Write;","TWriterProbe.Write;")};'for i,label in enumerate(v for v in RTL.values()if not v.startswith("System.")))
    keep=keep.replace('@Classes.TWriter.Write;','@TWriterProbe.Write;')
    setup=f"SourceMode:={'True'if source else'False'};Edited:=ParamStr(2)='1';\n"+keep+"\nContext:='loader';LoadOwnedImage;Bind;\n"
    labels=[q['symbol']for q in json.loads((EXP/'api.json').read_bytes())]
    setup+='\n'.join(f'Entries[{i}]:=@{label};'if source else f'Entries[{i}]:=Pointer(Cardinal(Image)+${q["va"]-0x400000:X});'for i,(label,q)in enumerate(zip(labels,json.loads((EXP/'api.json').read_bytes()))))
    setup+='\ntry Context:=\'test-list\';TestList;Context:=\'test-states\';TestStates;Context:=\'test-face\';TestFace;Context:=\'test-animation\';TestAnimation;Context:=\'extra-lists\';TestExtraLists;Context:=\'face-filers\';TestFaceFilers;Context:=\'behaviours\';TestBehaviours;Context:=\'fall\';TestFall;Context:=\'tail\';TestTail;except on E:Exception do begin WriteLn(\'UNEXPECTED \',Context,\' pattern=\',Pattern,\' case=\',CaseNo,\' \',E.ClassName,\': \',E.Message);Halt(1);end;end;Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;WriteLn(\'{"checks":\',Checks,\',"scenarios":\',Scenarios,\',"entry_executed":false}\');end.\n'
    return header+animation+part('function U16','function OnReadInteger')+part('procedure RelocateImage(','procedure LoadOwnedImage;')+loader+'\nbegin\n'+setup

def execute(project,cfg,compiler,images,source):
    import build
    folder=project/UNIT;(folder/'QueueChecks.dpr').write_bytes(program(source).encode());settings=copy.deepcopy(cfg);settings.update(entry_point='QueueChecks.dpr',output_image='QueueChecks.exe');pe=compiler(project,settings);assert pe.OPTIONAL_HEADER.ImageBase==0x10000000
    entries=build.base.b.b.b.map_entries((folder/'build/QueueChecks.map').read_text(),pe);names={q['symbol']:q['address']for q in entries}
    def host(label):
        if label in names:return names[label]
        found=[v for k,v in names.items()if k.endswith('.'+label)];assert len(found)==1,(label,found);return found[0]
    pairs=[]
    if source:
        selected={host(q['symbol'])for q in build.read('api.json')}
        for label,(kind,target)in SOURCE_BRIDGES.items():
            at=host(label);assert at not in selected;pairs.append((1 if kind=='host'else 2,at,host(target)if kind=='host'else target))
    else:
        selected={q['va']for q in build.read('api.json')};assert not selected&(set(NATIVE_MODELS)|set(RTL))
        pairs=[(0,va,host(target))for va,target in {**NATIVE_MODELS,**RTL}.items()]
    path=folder/'build/runtime-bindings.bin';path.write_bytes(b''.join(struct.pack('<III',*q)for q in pairs));rows=[]
    for image,flag in images:
        r=subprocess.run([str(folder/'build/QueueChecks.exe'),str(image),flag,str(path)],cwd=folder,capture_output=True,text=True,timeout=45);assert r.returncode==0,(r.stdout,r.stderr);rows.append(json.loads(r.stdout))
    return rows

def run(project,cfg,compiler,n):
    native=project/'owned-native.exe';native.write_bytes(n.__data__);r=execute(project,cfg,compiler,[(native,'0')],True)[0]
    return dict(r,source_facade_bridges=len(SOURCE_BRIDGES),object_helper_models=len(NATIVE_MODELS),owned_virtual_capacity_model=True,owned_virtual_reader_model=True,RTL='real pinned Classes streams',scope='All fresh source bodies on owned borrowed buffers; actual RTL serialization/decoding and explicit object/error/accessor models. No owning engine allocation, actual helper semantics, native game exception unwinding, PE entry or game.')

def mapped(project,cfg,compiler,baseline,edited):
    a,b=execute(project,cfg,compiler,[(baseline,'0'),(edited,'1')],False)
    return dict(baseline=a,edited=b,installed_source_entry_patches=0,native_object_entry_models=len(NATIVE_MODELS),real_pinned_RTL_bridges=len(RTL),owned_virtual_capacity_model=True,owned_virtual_reader_model=True,scope='All selected installed source bodies execute. Retained object/error/accessor/factory/registry boundaries are explicit models; RTL bridges execute real pinned stream methods. Empty-list raw-read edit changes the expected callback count. Natural engine graph/lifetime/helper semantics, native exception unwinding, PE entry and installed game excluded.')
