"""Owned scalar fixtures: real source and unpatched entries from full EXEs."""
import copy,json,math,struct,subprocess
import build

def bits(value):return struct.unpack('<I',struct.pack('<f',value))[0]
def single(value):return struct.unpack('<f',struct.pack('<f',value))[0]

def cases():
    rows=[]
    values=[-math.inf,-2.,-1.,-0.,0.,.125,.5,1.,1.5,2.,math.inf,math.nan]
    for horizontal in (0,1):
        for width in (-7,0,1,7,257,1000001):
            for height in (-7,0,1,7,257,1000001):
                for value in values:
                    expected=[]
                    for edited in (False,True):
                        extent=width if bool(horizontal)!=edited else height
                        product=single(extent*value)
                        # D7's x87 unordered comparison takes the lower-clamp path.
                        position=0. if math.isnan(product) or product<0 else single(extent) if product>extent else product
                        raw_get=single(value/extent) if extent>0 else 0.
                        after_get=single(position/extent) if extent>0 else 0.
                        expected.extend((bits(position),bits(raw_get),bits(after_get)))
                    rows.append((horizontal,width,height,bits(value),*expected))
    return rows

HEADER=r'''program ScrollPositionChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}
uses Windows,Classes,SysUtils,ScrollPosition;
type PCard=^Cardinal;
 TCase=record Horizontal,Width,Height:Integer;Input:Cardinal;Expected:array[0..5]of Cardinal;end;
var Raw:TMemoryStream;Image,ImageSaved,Entry:Pointer;ImageSize:Cardinal;
 Buffer,Saved:array[0..691]of Byte;View:TScrollBarView;Value,Got:Single;
 I,J,Checks,Calls,Offset,Witness,Mode:Integer;Mapped,Edited:Boolean;
 SeenBX,SeenSI,SeenDI,SeenBP,BeforeSP,AfterSP,BeforeFS,AfterFS:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Scroll assertion ',Checks,' case ',I,' mode ',Mode);Halt(1);end;end;
procedure InvokeGet;assembler;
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
 mov eax,View
 call dword ptr [Entry]
 fstp Got
 mov AfterSP,esp
 mov eax,fs:[0]
 mov AfterFS,eax
 mov SeenBX,ebx
 mov SeenSI,esi
 mov SeenDI,edi
 mov SeenBP,ebp
 pop ebp
 pop edi
 pop esi
 pop ebx
end;
procedure InvokeSet;assembler;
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
 push Value
 mov eax,View
 call dword ptr [Entry]
 mov AfterSP,esp
 mov eax,fs:[0]
 mov AfterFS,eax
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
begin
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);
 Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
end;
'''
TAIL=r'''
procedure GetAndCheck(Expected:Cardinal);
begin
 Move(Buffer,Saved,SizeOf(Buffer));
 if Mapped then begin Entry:=Pointer(Cardinal(Image)+$1A8C14);InvokeGet;ABI;end
 else Got:=View.GetPosition;
 Inc(Calls);Check(PCard(@Got)^=Expected);Check(CompareMem(@Buffer,@Saved,SizeOf(Buffer)));
end;
begin
 Set8087CW($133F);Mapped:=ParamStr(1)<>'source';Edited:=ParamStr(2)='1';Mode:=Ord(Edited)*3;
 Check(SizeOf(Pointer)=4);Check(SizeOf(Single)=4);Check(SizeOf(Integer)=4);Check(SizeOf(Boolean)=1);
 Check(TScrollBarView.InstanceSize=$294);
 Check(Cardinal(@TScrollBarView(Pointer($10000)).Width)-$10000=$A8);
 Check(Cardinal(@TScrollBarView(Pointer($10000)).Height)-$10000=$AC);
 Check(Cardinal(@TScrollBarView(Pointer($10000)).Position)-$10000=$274);
 Check(Cardinal(@TScrollBarView(Pointer($10000)).Horizontal)-$10000=$290);
 if Mapped then begin LoadOwnedImage;Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));
 GetMem(ImageSaved,ImageSize);Move(Image^,ImageSaved^,ImageSize);end;
 for I:=0 to High(Cases)do begin
 FillChar(Buffer,SizeOf(Buffer),$A5);View:=TScrollBarView(@Buffer[16]);
 View.Width:=Cases[I].Width;View.Height:=Cases[I].Height;View.Horizontal:=Cases[I].Horizontal<>0;
 PCard(@Value)^:=Cases[I].Input;View.Position:=Value;
 GetAndCheck(Cases[I].Expected[Mode+1]);Move(Buffer,Saved,SizeOf(Buffer));
 if Mapped then begin Entry:=Pointer(Cardinal(Image)+$1A8C70);InvokeSet;ABI;end
 else View.SetPosition(Value);
 Inc(Calls);Check(PCard(@View.Position)^=Cases[I].Expected[Mode]);
 for J:=0 to High(Buffer)do if(J<16+$274)or(J>=16+$278)then Check(Buffer[J]=Saved[J]);
 GetAndCheck(Cases[I].Expected[Mode+2]);
 if Cases[I].Expected[0]<>Cases[I].Expected[3]then Inc(Witness);
 end;
 Check(Witness>0);Check(Calls=Length(Cases)*3);
 if Mapped then begin Check(CompareMem(Image,ImageSaved,ImageSize));FreeMem(ImageSaved);
 Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;end;
 WriteLn('{"checks":',Checks,',"cases":',Length(Cases),',"invocations":',Calls,',"edit_distinguishing_cases":',Witness,',"entry_executed":false}');
end.
'''

def program():
    m=build.load('_scroll_loader',build.D/'experiments/scene-profiles-62/mapped_fixture.py')
    src=m.PROGRAM
    helpers=src[src.index('function U16'):src.index('procedure PatchEntry')]
    reloc=src[src.index('procedure RelocateImage'):src.index('procedure LoadOwnedImage')]
    loader=src[src.index('procedure LoadOwnedImage'):src.index(' ReaderAddress:=')]+'\nend;\n'
    rows=cases()
    data='const Cases:array[0..%d]of TCase=(\n'%(len(rows)-1)
    data+=',\n'.join('(Horizontal:%d;Width:%d;Height:%d;Input:$%08X;Expected:(%s))'%(*r[:4],','.join('$%08X'%v for v in r[4:])) for r in rows)+'\n);\n'
    result=HEADER+helpers+reloc+loader+data+TAIL
    assert 'PatchEntry'not in result and 'OnReadInteger'not in result
    return result

def run(project,cfg,images):
    directory=project/build.UNIT
    (directory/'ScrollPositionChecks.dpr').write_bytes(program().encode())
    settings=copy.deepcopy(cfg);settings.update(entry_point='ScrollPositionChecks.dpr',output_image='ScrollPositionChecks.exe')
    build.base.carrier_compile.compile_carrier(project,settings)
    rows=[]
    for path,flag in images:
        value=subprocess.run([str(directory/'build/ScrollPositionChecks.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=30)
        assert value.returncode==0,(value.stdout,value.stderr)
        rows.append(json.loads(value.stdout))
    return dict(results=rows,functions_patched=0,callbacks_modeled=0,entry_executed=False,game_executed=False,
        scope='Real scalar source or unpatched mapped full-EXE entries; 864 independently generated cases per image, both orientations, unequal/negative/zero dimensions, clamping, signed zero, infinities and quiet NaN under masked x87 exceptions, complete borrowed-buffer preservation except Position, nonvolatile registers/SP/FS and unchanged mapped image. No native GUI construction, events, input, rendering or game entry.')
