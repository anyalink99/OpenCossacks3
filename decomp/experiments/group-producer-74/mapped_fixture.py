"""Owned full-image producer execution with explicitly enumerated native models."""
import ast,copy,json,subprocess
from pathlib import Path
import fixture
EXP=Path(__file__).resolve().parent;UNIT='pascal-group-producer-74'
PATCHES={'TBufferView.Add':0x89dd90,'TGroupListView.Count':0x425ddc,'TGroupListView.GetGroup':0x7c00f0,'TPlayerView.EnemyPlayerCount':0x78ebd0,'TPlayerView.EnemyPlayer':0x78e3a8,'TGroupView.Player':0x7b049c,'TGroupView.UnitCount':0x7b1f4c,'TGroupView.DistanceTo':0x7beb40,'TGroupView.QuarterTo':0x7bf904,'TPlayerView.FriendPlayerCount':0x78eb70,'TPlayerView.FriendPlayer':0x78e380}
def program():
    tree=ast.parse((EXP.parent/'scene-profiles-62/mapped_fixture.py').read_text())
    old=next(ast.literal_eval(q.value)for q in tree.body if isinstance(q,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='PROGRAM'for t in q.targets))
    def part(a,b):return old[old.index(a):old.index(b)]
    helpers=part('function U16','function OnReadInteger');relocate=part('procedure RelocateImage(','procedure LoadOwnedImage;');loader=part('procedure LoadOwnedImage;','procedure Test;')
    loader=loader.replace('PatchEntry($496A8C,@OnReadInteger);','').replace('Move(ReaderAddress^,Selected,SizeOf(Selected));','')
    text=fixture.program().replace('program ProducerChecks;','program MappedProducerChecks;\n{$IMAGEBASE $10000000}').replace('uses SysUtils,','uses Windows,Classes,SysUtils,').replace('type TLanes=','type PCard=^Cardinal;TLanes=')
    text=text.replace('var Owner:', 'var Raw:TMemoryStream;Image,ReaderAddress:Pointer;ImageSize:Cardinal;\n ArgAddress:Pointer;ProducerAddresses:array[0..1]of Pointer;ArgOwner:TGroupView;ArgLimit:Single;\n BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;\n Owner:')
    invoke='''
procedure InvokeProducer;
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
 mov edx,$A5A5A5A5
 mov ecx,$5A5A5A5A
 call dword ptr [ArgAddress]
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
procedure CallProducer(Mode:Integer;Value:TGroupView;MaxDistance:Single);
begin ArgAddress:=ProducerAddresses[Mode];ArgOwner:=Value;ArgLimit:=MaxDistance;InvokeProducer;
 Context:='ABI stack';Check(BeforeSP=AfterSP);Context:='ABI FS';Check(BeforeFS=AfterFS);Context:='ABI EBX';Check(SeenBX=$11223344);Context:='ABI ESI';Check(SeenSI=$22334455);Context:='ABI EDI';Check(SeenDI=$33445566);Context:='ABI EBP';Check(SeenBP=$44556677);end;
'''
    setup="Edited:=ParamStr(2)='1';Context:='loader';LoadOwnedImage;ProducerAddresses[0]:=Pointer(Cardinal(Image)+$3B2100);ProducerAddresses[1]:=Pointer(Cardinal(Image)+$3B24BC);\n"
    setup+='\n'.join(f"Context:='{symbol}';PatchEntry(${va-0x400000:X},@{symbol});"for symbol,va in PATCHES.items())
    setup+="\nContext:='clock redirect';PPointer(Cardinal(Image)+$4FC414)^:=@ClockPointer;Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));Context:='layouts';\n"
    marker='\nbegin\n Edited:=False;ProducerFns[0]:=TProducer(@TGroupView.RebuildEnemies);ProducerFns[1]:=TProducer(@TGroupView.RebuildFriends);\n'
    assert text.count(marker)==1;text=text.replace(marker,'\n'+helpers+relocate+loader+invoke+'\nbegin\n'+setup)
    text=text.replace('ProducerFns[Mode](G,Limit)','CallProducer(Mode,G,Limit)').replace('ProducerFns[Mode](G,Limit+100)','CallProducer(Mode,G,Limit+100)')
    text=text.replace(" WriteLn('{\"checks\":'", " Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;\n WriteLn('{\"checks\":'")
    return text
def run(project,cfg,compiler,baseline,edited):
    folder=project/UNIT;(folder/'MappedProducerChecks.dpr').write_bytes(program().encode());settings=copy.deepcopy(cfg);settings.update(entry_point='MappedProducerChecks.dpr',output_image='MappedProducerChecks.exe');compiler(project,settings);rows=[]
    for path,flag in [(baseline,'0'),(edited,'1')]:
        r=subprocess.run([str(folder/'build/MappedProducerChecks.exe'),str(path),flag],cwd=folder,capture_output=True,text=True,timeout=30);assert r.returncode==0,(r.stdout,r.stderr);rows.append(json.loads(r.stdout))
    return dict(baseline=rows[0],edited=rows[1],installed_source_entry_patches=0,native_service_entry_patches=11,owned_virtual_callbacks=1,boundary_models=12,owned_clock_cell_redirects=1,scope='All three installed producer bodies and two existing count helpers execute from both owned full images. Eleven native service entries and the receiver Clear callback use explicit fixture models; one clock cell points to owned data. Stack/FS/four nonvolatile registers checked on every call. Native geometry, discovery, allocation/lifetime, PE entry and game excluded.')
