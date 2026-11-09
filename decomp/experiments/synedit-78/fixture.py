"""Owned full-EXE CPU checks for pure coordinate/tab/character-table APIs.

No PE entry, import resolution, Windows editor window, allocation/destruction of
native editor objects or exception path is executed. The complete CODE section
is checked unchanged after calls. No selected entry or dependency is patched.
"""
import copy,json,subprocess
PROGRAM=r'''program SynEditCPUChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}
uses Windows,SysUtils,Classes;
type PCard=^Cardinal;PInt=^Integer;TCoord=record X,Y:Integer;end;
 TCoordFn=function(A,B:Integer):TCoord;
 TClamp=function(X,Lo,Hi:Integer):Integer;
 TSwap=procedure(var A,B:Integer);
 TMinPoint=function(const A,B:TCoord):TCoord;
 TPower=function(V:Integer):Boolean;
 TEOL=function(P:PChar):PChar;
 TWriter=procedure;
 TKeyComp=function(Self:Pointer;const Key:AnsiString):Boolean;
var Raw:TMemoryStream;Image,CodeCopy:Pointer;ImageSize,CodeRVA,CodeSize:Cardinal;
 Checks,Scenarios,I,J,K,A,B,W:Integer;Edited:Boolean;
 Coord:TCoordFn;Clamp:TClamp;Swap:TSwap;MinPoint:TMinPoint;Power:TPower;EOL:TEOL;MakeTables:TWriter;KeyComp:TKeyComp;
 P,Q,V:TCoord;Expected:Integer;S,T:AnsiString;Owner:array[-16..3800]of Byte;
 CharTable:PByte;HashTable:PInt;BoolExpected:Boolean;HashExpected:Integer;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('FAIL ',Checks,' scenario ',Scenarios,' i ',I,' j ',J);Halt(1);end;end;
function U16(O:Cardinal):Word;begin Check(O+2<=Cardinal(Raw.Size));Result:=PWord(Cardinal(Raw.Memory)+O)^;end;
function U32(O:Cardinal):Cardinal;begin Check(O+4<=Cardinal(Raw.Size));Result:=PCard(Cardinal(Raw.Memory)+O)^;end;
function At(VA:Cardinal):Pointer;begin Check((VA>=$400000)and(VA-$400000<ImageSize));Result:=Pointer(Cardinal(Image)+VA-$400000);end;
procedure RelocateImage(Opt:Cardinal);
var RVA,Size,Pos,N,K,Fixup,Kind,Target,Delta:Cardinal;Entry:Word;
begin RVA:=U32(Opt+96+5*8);Size:=U32(Opt+96+5*8+4);Check((RVA>0)and(RVA+Size<=ImageSize));Pos:=RVA;Delta:=Cardinal(Image)-$400000;
 while Pos<RVA+Size do begin Check(Pos+8<=RVA+Size);N:=PCard(Cardinal(Image)+Pos+4)^;Check((N>=8)and(Pos+N<=RVA+Size)and(N mod 2=0));K:=8;
  while K<N do begin Entry:=PWord(Cardinal(Image)+Pos+K)^;Kind:=Entry shr 12;if Kind<>0 then begin Check(Kind=3);Target:=PCard(Cardinal(Image)+Pos)^+(Entry and $FFF);Check(Target+4<=ImageSize);Inc(PCard(Cardinal(Image)+Target)^,Delta);end;Inc(K,2);end;Inc(Pos,N);end;Check(Pos=RVA+Size);
end;
procedure LoadOwnedImage;
var PE,Opt,Sections,N,I,Pos,VA,Size,Offset,Headers:Cardinal;
begin Raw:=TMemoryStream.Create;Raw.LoadFromFile(ParamStr(1));Check(U16(0)=$5A4D);PE:=U32($3C);Check(U32(PE)=$4550);Check(U16(PE+4)=$14C);
 Opt:=PE+24;Check(U16(Opt)=$10B);Check(U32(Opt+28)=$400000);ImageSize:=U32(Opt+56);Headers:=U32(Opt+60);Check((ImageSize>$500000)and(ImageSize<$1000000));Check(Headers<=Cardinal(Raw.Size));
 Image:=VirtualAlloc(nil,ImageSize,MEM_RESERVE or MEM_COMMIT,PAGE_EXECUTE_READWRITE);Check(Image<>nil);Move(Raw.Memory^,Image^,Headers);
 Sections:=Opt+U16(PE+20);N:=U16(PE+6);Check((N>0)and(N<64));CodeSize:=0;
 for I:=0 to N-1 do begin Pos:=Sections+40*I;VA:=U32(Pos+12);Size:=U32(Pos+16);Offset:=U32(Pos+20);Check((VA+Size<=ImageSize)and(Offset+Size<=Cardinal(Raw.Size)));if Size>0 then Move(PByte(Cardinal(Raw.Memory)+Offset)^,PByte(Cardinal(Image)+VA)^,Size);
 if U32(Pos+36)and$20<>0 then begin Check(CodeSize=0);CodeRVA:=VA;CodeSize:=Size;end;end;
 RelocateImage(Opt);Check(CodeSize>0);GetMem(CodeCopy,CodeSize);Move(PByte(Cardinal(Image)+CodeRVA)^,CodeCopy^,CodeSize);Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));
 Coord:=TCoordFn(At($8A1304));Clamp:=TClamp(At($8A2E44));Swap:=TSwap(At($8A2E58));MinPoint:=TMinPoint(At($8A2E64));Power:=TPower(At($8A30B4));EOL:=TEOL(At($8A3370));MakeTables:=TWriter(At($8BD5B8));KeyComp:=TKeyComp(At($8BDB24));
 CharTable:=At($90549C);HashTable:=At($90559C);
end;
var EntryArg:Pointer;Arg0,Arg1,Arg2,ReturnAX:Cardinal;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
procedure Invoke;assembler;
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
 mov eax,Arg0
 mov edx,Arg1
 mov ecx,Arg2
 call dword ptr [EntryArg]
 mov ReturnAX,eax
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
procedure CheckedCall(VA:Cardinal);
begin EntryArg:=At(VA);Invoke;Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);end;
function CallCoord(A,B:Integer):TCoord;
begin Arg0:=Cardinal(A);Arg1:=Cardinal(B);Arg2:=Cardinal(@Result);CheckedCall($8A1304);end;
function CallClamp(X,Lo,Hi:Integer):Integer;
begin Arg0:=Cardinal(X);Arg1:=Cardinal(Lo);Arg2:=Cardinal(Hi);CheckedCall($8A2E44);Result:=Integer(ReturnAX);end;
procedure CallSwap(var A,B:Integer);
begin Arg0:=Cardinal(@A);Arg1:=Cardinal(@B);Arg2:=0;CheckedCall($8A2E58);end;
function CallMinPoint(const A,B:TCoord):TCoord;
begin Arg0:=Cardinal(@A);Arg1:=Cardinal(@B);Arg2:=Cardinal(@Result);CheckedCall($8A2E64);end;
function CallPower(V:Integer):Boolean;
begin Arg0:=Cardinal(V);Arg1:=0;Arg2:=0;CheckedCall($8A30B4);Result:=Byte(ReturnAX)<>0;end;
function CallEOL(P:PChar):PChar;
begin Arg0:=Cardinal(P);Arg1:=0;Arg2:=0;CheckedCall($8A3370);Result:=PChar(ReturnAX);end;
procedure CallMakeTables;
begin Arg0:=0;Arg1:=0;Arg2:=0;CheckedCall($8BD5B8);end;
function CallKeyComp(Self:Pointer;const Key:AnsiString):Boolean;
begin Arg0:=Cardinal(Self);Arg1:=Cardinal(Pointer(Key));Arg2:=0;CheckedCall($8BDB24);Result:=Byte(ReturnAX)<>0;end;
procedure TestHelpers;
const Values:array[0..8]of Integer=(-2147483647-1,-65536,-1,0,1,2,65536,2147483646,2147483647);
begin
 for I:=Low(Values)to High(Values)do for J:=Low(Values)to High(Values)do begin Inc(Scenarios);A:=Values[I];B:=Values[J];V:=CallCoord(A,B);Check(V.X=A);Check(V.Y=B);CallSwap(A,B);Check(A=Values[J]);Check(B=Values[I]);CallSwap(A,A);Check(A=Values[J]);
  P.X:=Values[I];P.Y:=Values[J];Q.X:=Values[J];Q.Y:=Values[I];V:=CallMinPoint(P,Q);if(Q.Y<P.Y)or((Q.Y=P.Y)and(Q.X<P.X))then begin Check(V.X=Q.X);Check(V.Y=Q.Y);end else begin Check(V.X=P.X);Check(V.Y=P.Y);end;
  B:=Values[J];for K:=Low(Values)to High(Values)do begin A:=Values[K];if A>B then Expected:=B else Expected:=A;if Expected<Values[I]then Expected:=Values[I];Check(CallClamp(A,Values[I],B)=Expected);end;
 end;
 for I:=-2 to 65537 do begin Inc(Scenarios);W:=1;BoolExpected:=False;for J:=1 to 16 do begin W:=W*2;if(I=W)and(not Edited or(W<>2))then BoolExpected:=True;end;Check(CallPower(I)=BoolExpected);end;
 for I:=0 to 31 do begin S:=StringOfChar('x',I);for J:=0 to 2 do begin Inc(Scenarios);case J of 0:T:=S;1:T:=S+#10+'tail';2:T:=S+#13+'tail';end;Check(CallEOL(PChar(T))=PChar(T)+I);end;end;Check(CallEOL(nil)=nil);
end;
procedure TestTables;
var C:Char;OwnerPtr:Pointer;Saved:array[-16..3800]of Byte;
begin
 FillChar(PByte(Cardinal(CharTable)-16)^,16,$A5);FillChar(PByte(Cardinal(HashTable)+1024)^,16,$A5);
 FillChar(CharTable^,256,$A5);FillChar(HashTable^,1024,$A5);CallMakeTables;
 for I:=0 to 15 do begin Check(PByte(Cardinal(CharTable)-16+Cardinal(I))^=$A5);Check(PByte(Cardinal(HashTable)+1024+Cardinal(I))^=$A5);end;
 for I:=0 to 255 do begin Inc(Scenarios);C:=Char(I);BoolExpected:=(C in['A'..'Z','a'..'z','0'..'9','_']);if BoolExpected then Check(PByte(Cardinal(CharTable)+Cardinal(I))^=$FF)else Check(PByte(Cardinal(CharTable)+Cardinal(I))^=0);
  HashExpected:=0;if C in['A'..'Z','_']then HashExpected:=Ord(C)-64 else if C in['a'..'z']then HashExpected:=Ord(C)-96;Check(PInt(Cardinal(HashTable)+Cardinal(I*4))^=HashExpected);
 end;
 OwnerPtr:=@Owner[0];FillChar(Owner,SizeOf(Owner),$A5);
 for I:=1 to 128 do begin
  S:=StringOfChar('a',I);PInt(Cardinal(OwnerPtr)+$87C)^:=Length(S);PCard(Cardinal(OwnerPtr)+$880)^:=Cardinal(PChar(S));Move(Owner,Saved,SizeOf(Owner));
  Inc(Scenarios);T:=StringOfChar('A',I);Check(CallKeyComp(OwnerPtr,T));Check(CompareMem(@Owner,@Saved,SizeOf(Owner)));
  T:=StringOfChar('b',I);Check(not CallKeyComp(OwnerPtr,T));Check(CompareMem(@Owner,@Saved,SizeOf(Owner)));
  T:=StringOfChar('a',I+1);Check(not CallKeyComp(OwnerPtr,T));Check(CompareMem(@Owner,@Saved,SizeOf(Owner)));
 end;
 S:='';PInt(Cardinal(OwnerPtr)+$87C)^:=0;PCard(Cardinal(OwnerPtr)+$880)^:=0;Check(CallKeyComp(OwnerPtr,S));
end;
begin Edited:=ParamStr(2)='1';LoadOwnedImage;TestHelpers;TestTables;
 Check(CompareMem(PByte(Cardinal(Image)+CodeRVA),CodeCopy,CodeSize));FreeMem(CodeCopy);Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"scenarios":',Scenarios,',"selected_entry_patches":0,"dependency_patches":0,"CODE_unchanged":true,"stack_FS_four_registers_checked":true,"entry_executed":false}');
end.
'''
def run(project,cfg,compiler,baseline,edited):
 directory=project/'pascal-synedit78';path=directory/'SynEditCPUChecks.dpr';path.write_bytes(PROGRAM.encode('ascii'))
 try:
  settings=copy.deepcopy(cfg);settings.update(entry_point=path.name,output_image='SynEditCPUChecks.exe');compiler(project,settings);results=[]
  for image,flag in [(baseline,'0'),(edited,'1')]:
   value=subprocess.run([str(directory/'build/SynEditCPUChecks.exe'),str(image),flag],cwd=directory,capture_output=True,text=True,timeout=30)
   assert value.returncode==0,(value.returncode,value.stdout,value.stderr);results.append(json.loads(value.stdout))
  return dict(baseline=results[0],edited=results[1],scope='Eight installed pure helper/table/key-comparison bodies in two owned full EXEs; no selected/dependency patches, PE entry, imports, windows, native editor construction/destruction or exception unwinding. Native Math.Min/Max, System.UpCase and string-length leaf dependencies execute on owned values only. Other installed editor methods have complete byte/CFG proof; their interactive GUI behavior is untested.')
 finally:path.unlink()
