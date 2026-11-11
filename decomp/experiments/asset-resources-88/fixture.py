"""Closed DXT call graph in owned whole EXEs; zero entrypoint/model patches."""
import copy,json,subprocess,shutil,tempfile
from pathlib import Path
import build
from capstone.x86 import X86_OP_IMM

HEADER=r'''program Assets88DXTOwned;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}
uses Windows,Classes,SysUtils,DXTC88;
type PCard=^Cardinal;
var Raw:TMemoryStream;Image,ImageSaved,Entry,EncPtr,DecPtr:Pointer;ImageSize:Cardinal;
 Encoded,EncSaved,Dest,Expected:array[0..4095]of Byte;
 WordGuard:array[0..34]of Byte;InputWord:Word;
 W,H,Kind,Seed,Calls,Checks,LowPart,MidPart,HighPart,I,J,Mode,NullMode:Integer;
 Edited:Boolean;Witness:Integer;
 SeenBX,SeenSI,SeenDI,SeenBP,BeforeSP,AfterSP,BeforeFS,AfterFS,AfterFlags:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Assets88 check ',Checks);Halt(1);end;end;
procedure Invoke565;assembler;
asm
 push ebx
 push esi
 push edi
 push ebp
 mov ebx,$11223344
 mov esi,$22334455
 mov edi,$33445566
 mov ebp,$44556677
 mov BeforeSP,esp
 mov eax,fs:[0]
 mov BeforeFS,eax
 lea eax,WordGuard+18
 push eax
 lea ecx,WordGuard+17
 lea edx,WordGuard+16
 movzx eax,InputWord
 call dword ptr [Entry]
 mov AfterSP,esp
 mov eax,fs:[0]
 mov AfterFS,eax
 pushfd
 pop AfterFlags
 mov SeenBX,ebx
 mov SeenSI,esi
 mov SeenDI,edi
 mov SeenBP,ebp
 pop ebp
 pop edi
 pop esi
 pop ebx
end;
procedure InvokeCodec;assembler;
asm
 push ebx
 push esi
 push edi
 push ebp
 mov ebx,$11223344
 mov esi,$22334455
 mov edi,$33445566
 mov ebp,$44556677
 mov BeforeSP,esp
 mov eax,fs:[0]
 mov BeforeFS,eax
 push H
 mov ecx,W
 mov edx,DecPtr
 mov eax,EncPtr
 call dword ptr [Entry]
 mov AfterSP,esp
 mov eax,fs:[0]
 mov AfterFS,eax
 pushfd
 pop AfterFlags
 mov SeenBX,ebx
 mov SeenSI,esi
 mov SeenDI,edi
 mov SeenBP,ebp
 pop ebp
 pop edi
 pop esi
 pop ebx
end;
procedure ABI;
begin Inc(Calls);Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);
Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);Check(AfterFlags and $400=0);end;
'''
TAIL=r'''
procedure Test565;
var L:Integer;
begin Entry:=Pointer(Cardinal(Image)+$48D9EC);
for LowPart:=0 to 31 do for MidPart:=0 to 63 do for HighPart:=0 to 31 do begin
 InputWord:=LowPart+MidPart*32+HighPart*2048;FillChar(WordGuard,SizeOf(WordGuard),$A5);
 Invoke565;ABI;L:=LowPart;if Edited and(L>=16)then Dec(L,16);
 Check(WordGuard[16]=L);Check(WordGuard[17]=MidPart);Check(WordGuard[18]=HighPart);
 for I:=0 to 15 do Check(WordGuard[I]=$A5);for I:=19 to 34 do Check(WordGuard[I]=$A5);
end;
Witness:=WordGuard[16];Check(CompareMem(Image,ImageSaved,ImageSize));end;
procedure MakeBlock(Base,Block:Integer);
var A,B,P,T,Color0,Color1,Size,ColorAt:Integer;Mask:Cardinal;Bits:Int64;
begin
 if Kind=1 then Size:=8 else Size:=16;ColorAt:=Base;if Kind<>1 then Inc(ColorAt,8);
 case (Seed+Block)mod 4 of
 0:begin Color0:=$F81F;Color1:=$07E0;end;
 1:begin Color0:=$07E0;Color1:=$F81F;end;
 2:begin Color0:=$FFFF;Color1:=$FFFF;end;
 else begin Color0:=$1234;Color1:=$ABCD;end;end;
 Encoded[ColorAt]:=Color0 mod 256;Encoded[ColorAt+1]:=Color0 div 256;
 Encoded[ColorAt+2]:=Color1 mod 256;Encoded[ColorAt+3]:=Color1 div 256;
 Mask:=0;for P:=0 to 15 do Mask:=Mask or(Cardinal((P+Seed+Block)mod 4)shl(P*2));Move(Mask,Encoded[ColorAt+4],4);
 if Kind=3 then for P:=0 to 7 do Encoded[Base+P]:=((P*2+Seed)mod 16)+16*((P*2+1+Seed)mod 16);
 if Kind=5 then begin
  case Seed mod 3 of 0:begin A:=240;B:=12;end;1:begin A:=12;B:=240;end;else begin A:=100;B:=100;end;end;
  Encoded[Base]:=A;Encoded[Base+1]:=B;Bits:=0;
  for P:=0 to 15 do Bits:=Bits or(Int64((P+Seed+Block)mod 8)shl(P*3));
  for T:=0 to 5 do Encoded[Base+2+T]:=Byte(Bits shr(T*8));
 end;
end;
function Component(C,Channel:Integer):Integer;
begin case Channel of
0:begin Result:=C mod 32;if Edited then Result:=Result mod 16;Result:=Result*8;end;
1:Result:=((C div 32)mod 64)*4;
else Result:=(C div 2048)*8;end;end;
function RefAlpha(Base,Pixel:Integer):Integer;
var A,B,S,T,BitValue:Integer;
begin
 if Kind=3 then begin Result:=(Encoded[Base+Pixel div 2]div(1 shl((Pixel mod 2)*4)))mod 16;Result:=Result*17;Exit;end;
 A:=Encoded[Base];B:=Encoded[Base+1];S:=0;
 for T:=0 to 2 do begin
  BitValue:=(Encoded[Base+2+(Pixel*3+T)div 8]div(1 shl((Pixel*3+T)mod 8)))mod 2;
  S:=S+BitValue*(1 shl T);
 end;
 if S=0 then Result:=A else if S=1 then Result:=B
 else if A>B then Result:=((8-S)*A+(S-1)*B+3)div 7
 else if S=6 then Result:=0 else if S=7 then Result:=255
 else Result:=((6-S)*A+(S-1)*B+2)div 5;
end;
procedure Reference;
var BX,BY,X,Y,Block,Base,ColorAt,Color0,Color1,Sel,Channel,A,B,V,Pixel,Offset,Size:Integer;Mask:Cardinal;
begin
 if(EncPtr=nil)or(DecPtr=nil)then Exit;
 if Kind=1 then Size:=8 else Size:=16;Block:=0;
 for BY:=0 to H div 4-1 do for BX:=0 to W div 4-1 do begin
  Base:=16+Block*Size;ColorAt:=Base;if Kind<>1 then Inc(ColorAt,8);
  Color0:=Encoded[ColorAt]+256*Encoded[ColorAt+1];Color1:=Encoded[ColorAt+2]+256*Encoded[ColorAt+3];
  Move(Encoded[ColorAt+4],Mask,4);
  for Y:=0 to 3 do for X:=0 to 3 do begin
   Pixel:=Y*4+X;Sel:=(Mask shr(Pixel*2))mod 4;Offset:=16+((BY*4+Y)*W+BX*4+X)*4;
   for Channel:=0 to 2 do begin
    A:=Component(Color0,Channel);B:=Component(Color1,Channel);
    case Sel of 0:V:=A;1:V:=B;2:if(Kind=1)and(Color0<=Color1)then V:=(A+B)div 2 else V:=(2*A+B+1)div 3;
    else V:=(A+2*B+1)div 3;end;
    Expected[Offset+Channel]:=V;
   end;
   V:=255;if(Kind=1)and(Color0<=Color1)and(Sel=3)then V:=0;
   if Kind<>1 then V:=RefAlpha(Base,Pixel);Expected[Offset+3]:=V;
  end;Inc(Block);
 end;
end;
procedure OneCodecCase;
var Block,Count,Size:Integer;
begin
 FillChar(Encoded,SizeOf(Encoded),$A5);FillChar(Dest,SizeOf(Dest),$A5);FillChar(Expected,SizeOf(Expected),$A5);
 if Kind=1 then begin Size:=8;Entry:=Pointer(Cardinal(Image)+$48DA14);end
 else if Kind=3 then begin Size:=16;Entry:=Pointer(Cardinal(Image)+$48DCC8);end
 else begin Size:=16;Entry:=Pointer(Cardinal(Image)+$48DF98);end;
 Count:=(W div 4)*(H div 4);if(W<=0)or(H<=0)then Count:=0;
 for Block:=0 to Count-1 do MakeBlock(16+Block*Size,Block);
 Move(Encoded,EncSaved,SizeOf(Encoded));EncPtr:=@Encoded[16];DecPtr:=@Dest[16];
 if NullMode and 1<>0 then EncPtr:=nil;if NullMode and 2<>0 then DecPtr:=nil;
 Reference;InvokeCodec;ABI;Check(CompareMem(@Dest,@Expected,SizeOf(Dest)));Check(CompareMem(@Encoded,@EncSaved,SizeOf(Encoded)));
end;
begin
Edited:=ParamStr(2)='1';LoadOwnedImage;GetMem(ImageSaved,ImageSize);Move(Image^,ImageSaved^,ImageSize);
Test565;
for J:=0 to 2 do begin case J of 0:Kind:=1;1:Kind:=3;else Kind:=5;end;
 for Seed:=0 to 15 do for Mode:=0 to 7 do for NullMode:=0 to 3 do begin
  case Mode of 0:begin W:=4;H:=4;end;1:begin W:=8;H:=8;end;2:begin W:=8;H:=4;end;
  3:begin W:=5;H:=5;end;4:begin W:=0;H:=4;end;5:begin W:=4;H:=0;end;
  6:begin W:=-4;H:=4;end;else begin W:=4;H:=-4;end;end;
  OneCodecCase;
 end;Check(CompareMem(Image,ImageSaved,ImageSize));
end;
Check(Calls=65536+1536);Check(VirtualFree(Image,0,MEM_RELEASE));FreeMem(ImageSaved);Raw.Free;
WriteLn('{"checks":',Checks,',"calls":',Calls,',"word_witness":',Witness,',"model_patches":0,"entry_executed":false}');end.
'''
def program():
 old=build.load('_assets88_image_loader',build.D/'experiments/scene-profiles-62/mapped_fixture.py').PROGRAM
 words=old[old.index('function U16'):old.index('procedure PatchEntry')]
 loader=old[old.index('procedure RelocateImage'):old.index(' ReaderAddress:=')]
 loader+=' Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));\nend;\n'
 return HEADER+words+loader+TAIL
def run(project,cfg,images):
 # Every call from these four routines remains inside the selected closed graph.
 report=build.read('api.json');selected={q['va']for q in report if q['symbol'].startswith('DXTC88.')}
 assert len(selected)==4
 original=build.base.p.inputs()[0]
 for q in report:
  if q['va']not in selected:continue
  sizes={0x88d9ec:40,0x88da14:691,0x88dcc8:720,0x88df98:1120}
  for ins in build.decode(build.image_bytes(original,q['va'],sizes[q['va']]),q['va']):
   if ins.mnemonic=='call':assert ins.operands[0].type==X86_OP_IMM and ins.operands[0].imm in selected
 out=Path(tempfile.mkdtemp(prefix='c3-assets88-fixture-'));success=False
 try:
  directory=out/build.UNIT
  build.stage_sources(project,out,cfg)
  (directory/'Assets88DXTOwned.dpr').write_bytes(program().encode())
  settings=copy.deepcopy(cfg);settings.update(entry_point='Assets88DXTOwned.dpr',output_image='Assets88DXTOwned.exe')
  build.base.carrier_compile.compile_carrier(out,settings);results=[]
  for path,flag in images:
   value=subprocess.run([str(directory/'build/Assets88DXTOwned.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=60)
   assert value.returncode==0,(value.stdout,value.stderr)
   result=json.loads(value.stdout);assert result['calls']==67072 and result['model_patches']==0;results.append(result)
  success=True
  return dict(results=results,installed_function_patches=0,native_boundary_models=0,
   scope='Actual whole-image DXT functions; exhaustive565 input words, BC1/2/3 palette and alpha variants, dimensions/nil guards, input/output guards, SP/FS/nonvolatile registers/DF and unchanged entire mapped image. No PE entry, file loader, owner lifetime, game or renderer.')
 finally:
  if success:build.cleanup(out)
  else:
   folder=build.ROOT/'.local/assets88';folder.mkdir(exist_ok=True)
   (folder/'last-failed-fixture.json').write_bytes(build.ENC(dict(directory=str(out))))
