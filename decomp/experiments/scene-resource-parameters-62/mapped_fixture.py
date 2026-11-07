"""Actual resource-reader bytes from owned complete EXEs; explicit boundaries."""
import ast,copy,json,shutil,subprocess,tempfile
from pathlib import Path
import resource_fixture
EXP=Path(__file__).resolve().parent


def program():
    old=(EXP.parent/'render-settings-62/mapped_fixture.py').read_text(encoding='utf8')
    assignment=next(q for q in ast.parse(old).body if isinstance(q,ast.Assign)and q.targets[0].id=='PROGRAM')
    previous=ast.literal_eval(assignment.value)
    relocate=previous[previous.index('procedure RelocateImage(Opt:Cardinal);'):previous.index('procedure LoadOwnedImage;')]
    loader=previous[previous.index('procedure LoadOwnedImage;'):previous.index('procedure Prepare;')]
    loader=loader[:loader.index(' ToneAddress:=')]+''' ReaderAddress:=Pointer(Cardinal(Image)+$350C70);
 ExpectedDocClass:=Pointer(PCard(Cardinal(Image)+$494E68)^);
'''
    wrappers='''function U16(O:Cardinal):Word;begin Check(O+2<=Cardinal(Raw.Size));Result:=PWord(Cardinal(Raw.Memory)+O)^;end;
function U32(O:Cardinal):Cardinal;begin Check(O+4<=Cardinal(Raw.Size));Result:=PCard(Cardinal(Raw.Memory)+O)^;end;
procedure PatchEntry(RVA:Cardinal;Target:Pointer);begin Check(RVA+5<ImageSize);PByte(Cardinal(Image)+RVA)^:=$E9;PCard(Cardinal(Image)+RVA+1)^:=Cardinal(Target)-(Cardinal(Image)+RVA+5);end;
procedure PatchGlobal(RVA,Expected:Cardinal;Target:Pointer);
begin Check(RVA+4<=ImageSize);Check(PCard(Cardinal(Image)+RVA)^=Cardinal(Image)+Expected);PCard(Cardinal(Image)+RVA)^:=Cardinal(Target);end;
function NewDocument(ClassRef:Pointer;Allocate:Boolean):Pointer;
begin Check(ClassRef=ExpectedDocClass);Check(Allocate);Result:=TNativeResourceDocument.Create;end;
function LoadDocument(Owner:TNativeResourceDocument;Value:TStream):Boolean;
begin Result:=Owner.LoadStream(Value);end;
function DocumentItem(Owner:TNativeResourceDocument;Index:Integer):TOpaqueValueMap;
begin Result:=Owner.Item(Index);end;
procedure FreeDocumentOrStream(Owner:Pointer);
begin Check((Owner=Pointer(Stream))or(TObject(Owner)is TNativeResourceDocument));TObject(Owner).Free;end;
procedure OnAssign(var Target:AnsiString;const Value:AnsiString);
begin Target:=Value;end;
procedure OnConcat(var Target:AnsiString;const Left,Right:AnsiString);
begin Target:=Left+Right;end;
procedure OnClear(Value:Pointer);begin PStr(Value)^:='';end;
procedure OnClearArray(Value:Pointer;Count:Integer);
var I:Integer;begin Check((Count=100)or(Count=49));Check((Cardinal(Value)<BeforeSP)and(Cardinal(Value)+Cardinal(Count)*4<=BeforeSP)and(Cardinal(Value)>BeforeSP-2048));
 Inc(ArrayClears);Inc(ClearSlots,Count);for I:=0 to Count-1 do PStr(Cardinal(Value)+Cardinal(I)*4)^:='';end;
function OnTrim(const Value:AnsiString):AnsiString;
begin Result:=SysUtils.Trim(Value);end;
'''
    runtime={'ResourceNative.TNativeResourceDocument.Create':'NewDocument','ResourceNative.TNativeResourceDocument.LoadStream':'LoadDocument','ResourceNative.TNativeResourceDocument.Item':'DocumentItem','System.TObject.Free':'FreeDocumentOrStream','System.@LStrAsg':'OnAssign','System.@LStrCat3':'OnConcat','System.@LStrClr':'OnClear','System.@LStrArrayClr':'OnClearArray','SysUtils.Trim':'OnTrim'}
    build_source=(EXP/'build.py').read_text(encoding='utf8');assignment=next(q for q in ast.parse(build_source).body if isinstance(q,ast.Assign)and q.targets[0].id=='RTL');rtl=ast.literal_eval(assignment.value)
    patches={}
    for symbol,native in rtl.items():
        if symbol.startswith('ResourceNative.')and'.TNativeResourceDocument.'not in symbol:target=symbol
        elif symbol in runtime:target=runtime[symbol]
        else:continue
        assert not 0x750c70<=native<0x7524cb
        assert native not in patches or patches[native]==target
        patches[native]=target
    for native,target in sorted(patches.items()):loader+=f' PatchEntry(${native-0x400000:X},@{target});\n'
    cells=[q for q in json.loads((EXP/'global-abi.json').read_bytes())if q['symbol'].startswith('ResourceNative.')]
    assert len(cells)==4
    for row in cells:loader+=f" PatchGlobal(${row['native_cell']-0x400000:X},${row['native_variable']-0x400000:X},@{row['symbol']});\n"
    loader+=' Move(ReaderAddress^,Selected,SizeOf(Selected));Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));\nend;\n'
    invoke='''procedure InvokeReader;assembler;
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
 xor ecx,ecx
 mov cl,OwnStream
 mov edx,Stream
 mov eax,V
 call dword ptr [ReaderAddress]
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
'''
    return resource_fixture.program(True,wrappers+relocate+loader,invoke),len(patches)


def run(project,cfg,compiler,baseline,edited):
    # Models live in a separate owned compiler directory after both full EXEs exist.
    out=Path(tempfile.mkdtemp(prefix='c3-mapped-resource62-'));unit='pascal-scene-resource-parameters';directory=out/unit
    shutil.copytree(project/unit,directory,ignore=shutil.ignore_patterns('build','__pycache__'))
    for name,value in resource_fixture.models(directory).items():(directory/name).write_bytes(value.encode())
    source,count=program();(directory/'MappedResourceChecks.dpr').write_bytes(source.encode())
    settings=copy.deepcopy(cfg)
    for key in ['compiler','library_directory']:settings[key]=str((project/settings[key]).resolve())
    for key in ['libraries','compiler_support']:
        for row in settings.get(key,[]):row['path']=str((project/row['path']).resolve())
    settings.update(entry_point='MappedResourceChecks.dpr',output_image='MappedResourceChecks.exe');compiler(out,settings)
    results=[]
    for path,flag in [(baseline,'0'),(edited,'1')]:
        value=subprocess.run([str(directory/'build/MappedResourceChecks.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=45)
        assert value.returncode==0,(value.stdout,value.stderr)
        results.append(json.loads(value.stdout))
    return dict(baseline=results[0],edited=results[1],boundary_entry_patches=count,retained_global_cell_redirections=4,selected_function_patches=0,
                scope='Actual6235-byte resource reader from each complete EXE; HIGHLOW relocation,36 owned graph/stream/parser cases, exact filenames/receivers, script-node visibility, font virtual callbacks,149 string temporaries and normal-path SEH/stack/four nonvolatile registers. Only explicit external service/RTL entries and four retained global reference cells are redirected. Selected resource function bytes stay unchanged. No PE entry, real VFS/scripts/engine/GPU, native owning lifetime, exception unwinding or game.')
