"""Execute real pure contact queries from owned full images, without entry patches."""
import ast,copy,json,subprocess
from pathlib import Path
import fixture
EXP=Path(__file__).resolve().parent;UNIT='pascal-group-contacts-73'
def program():
    tree=ast.parse((EXP.parent/'scene-profiles-62/mapped_fixture.py').read_text())
    old=next(ast.literal_eval(q.value)for q in tree.body if isinstance(q,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='PROGRAM'for t in q.targets))
    def part(a,b):return old[old.index(a):old.index(b)]
    helpers=part('function U16','function OnReadInteger');relocate=part('procedure RelocateImage(','procedure LoadOwnedImage;');loader=part('procedure LoadOwnedImage;','procedure Test;')
    loader=loader.replace('PatchEntry($496A8C,@OnReadInteger);','').replace('Move(ReaderAddress^,Selected,SizeOf(Selected));','')
    targets=json.loads((EXP/'targets.json').read_bytes())
    bindings='\n'.join(f'{a}[{i}]:={k}(Pointer(Cardinal(Image)+${targets[v]-0x400000:X}));'for a,i,v,k in fixture.BINDINGS)
    text=fixture.program(bindings).replace('program ContactChecks;','program MappedContactChecks;\n{$IMAGEBASE $10000000}').replace('uses SysUtils,','uses Windows,Classes,SysUtils,')
    text=text.replace('type TContact=', 'type PCard=^Cardinal;TContact=')
    text=text.replace(' Checks,I,J,K,L,N,Q,',' Raw:TMemoryStream;Image,ReaderAddress:Pointer;ImageSize:Cardinal;\n ArgAddress:Pointer;ArgOwner:TGroupView;ArgSector:Integer;ArgLimit:Single;ArgResult:Integer;\n BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;\n Checks,I,J,K,L,N,Q,')
    for array in ['CountByQuarterFns','NearestByQuarterFns']:
        text=text.replace(array+'[S](G,Q,MaxDistance)','RunQuery(Pointer('+array+'[S]),G,Q,MaxDistance)')
    text=text.replace('NearestFns[S](G,MaxDistance)','RunQuery(Pointer(NearestFns[S]),G,0,MaxDistance)')
    text=text.replace('ExistsFns[S](G,MaxDistance)','RunBoolQuery(Pointer(ExistsFns[S]),G,0,MaxDistance)')
    text=text.replace('ExistsByQuarterFns[S](G,Q,MaxDistance)','RunBoolQuery(Pointer(ExistsByQuarterFns[S]),G,Q,MaxDistance)')
    for array in ['CountByQuarterFns','NearestByQuarterFns','NearestFns','ExistsFns','ExistsByQuarterFns']:
        text=text.replace('Pointer('+array+'[S])',array+'Addresses[S]')
        text=text.replace(' Raw:TMemoryStream;', ' '+array+'Addresses:array[0..1]of Pointer;\n Raw:TMemoryStream;')
        for a,i,v,k in fixture.BINDINGS:
            if a==array:
                assignment=f'{a}[{i}]:={k}(Pointer(Cardinal(Image)+${targets[v]-0x400000:X}));'
                text=text.replace(assignment,assignment+f'{a}Addresses[{i}]:=Pointer(Cardinal(Image)+${targets[v]-0x400000:X});')
    invoke='''
procedure InvokeQuery;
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
 push dword ptr ArgLimit
 mov eax,ArgOwner
 mov edx,ArgSector
 or edx,$A5A50000
 call dword ptr [ArgAddress]
 mov ArgResult,eax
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
function RunQuery(Address:Pointer;Owner:TGroupView;Sector:Byte;Limit:Single):Integer;
begin ArgAddress:=Address;ArgOwner:=Owner;ArgSector:=Sector;ArgLimit:=Limit;InvokeQuery;
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);Result:=ArgResult;end;
'''
    invoke+='\nfunction RunBoolQuery(Address:Pointer;Owner:TGroupView;Sector:Byte;Limit:Single):Boolean;\nbegin Result:=Byte(RunQuery(Address,Owner,Sector,Limit))<>0;end;\n'
    text=text.replace('\nbegin\n Edited:=False;\n','\n'+helpers+relocate+loader+invoke+"\nbegin\n Edited:=ParamStr(2)='1';LoadOwnedImage;\n",1)
    text=text.replace(" WriteLn('{\"checks\":'", " Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;\n WriteLn('{\"checks\":'")
    return text
def run(project,cfg,compiler,baseline,edited):
    folder=project/UNIT;(folder/'MappedContactChecks.dpr').write_bytes(program().encode());settings=copy.deepcopy(cfg);settings.update(entry_point='MappedContactChecks.dpr',output_image='MappedContactChecks.exe');compiler(project,settings);rows=[]
    for path,flag in [(baseline,'0'),(edited,'1')]:
        value=subprocess.run([str(folder/'build/MappedContactChecks.exe'),str(path),flag],cwd=folder,capture_output=True,text=True,timeout=30);assert value.returncode==0,(value.stdout,value.stderr);rows.append(json.loads(value.stdout))
    return dict(baseline=rows[0],edited=rows[1],native_entry_patches=0,boundary_models=0,scope='All 23 new installed pure functions and one zero-credit reused helper from each owned relocated full image over guarded contact buffers; finite oracle, out-of-range edited default, four nonvolatile registers and stack/FS around all ten selectors. No function/native entry patch or service model. PE entry, game, native table production/ownership, invalid pointers/negative indices and non-finite floating inputs excluded.')
