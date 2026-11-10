"""Owned CPU fixture for nine installed tile-library bodies; explicit list/material models."""
from pathlib import Path
import json,copy,subprocess,importlib.util
HEADER=r'''program Assets83OwnedChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}
uses Windows,Classes,SysUtils,AssetLibraries83;
type PCard=^Cardinal;
 TSelect=procedure(Self:TTerrainTilesView;Index:Integer);
 TTile=function(Self:TTerrainTilesView;Index:Integer):TAssetTileView;
 TSetTile=procedure(Self:TTerrainTilesView;Index:Integer;Value:TAssetTileView);
 TSetMaterial=procedure(Self:TTerrainTilesView;Index:Integer;Value:TAssetMaterialView);
 TCurrent=function(Self:TTerrainTilesView):TAssetTileView;
 TValidate=procedure(Self:TTerrainTilesView);
 TFind=function(Self:TTerrainTilesView;const Name:AnsiString):Integer;
 TAdd=function(Self:TTerrainTilesView;Tile:TAssetTileView;Material:TAssetMaterialView):Integer;
 TLibrary=procedure(Self:TTerrainTilesView;Value:Pointer);
 TBuffer=record Pre:array[0..15]of Byte;Data:array[0..63]of Byte;Post:array[0..15]of Byte;end;
var Raw:TMemoryStream;Image:Pointer;ImageSize:Cardinal;Checks,Calls,ModelCalls,I,J,K:Integer;
 Buffers:array[0..8]of TBuffer;V:TTerrainTilesView;L,M:TAssetListView;A,B,F:TAssetTileView;MA,MB:TAssetMaterialView;
 Items,Mats:array[0..7]of Pointer;Saved:array[0..439]of Byte;
 Edited:Boolean;Select:TSelect;GetTile:TTile;SetTile:TSetTile;SetMaterial:TSetMaterial;
 Current:TCurrent;Validate:TValidate;Find:TFind;Add:TAdd;SetLibrary:TLibrary;
 TileAddress:Pointer;PendingIndex:Integer;Returned:Pointer;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Assets83 assertion ',Checks);Halt(1);end;end;
function OnGet(List:TAssetListView;Index:Integer):Pointer;
begin Inc(ModelCalls);Check(List=L);Check((Index>=0)and(Index<List.Count));Result:=Items[Index];end;
procedure OnPut(List:TAssetListView;Index:Integer;Value:Pointer);
begin Inc(ModelCalls);Check((List=L)or(List=M));Check((Index>=0)and(Index<List.Count));if List=L then Items[Index]:=Value else Mats[Index]:=Value;end;
function OnAdd(List:TAssetListView;Value:Pointer):Integer;
begin Inc(ModelCalls);Check((List=L)or(List=M));Check((List.Count>=0)and(List.Count<8));Result:=List.Count;if List=L then Items[Result]:=Value else Mats[Result]:=Value;Inc(List.Count);end;
function OnIndex(List:TAssetListView;Value:Pointer):Integer;
var N:Integer;begin Inc(ModelCalls);Check(List=L);Result:=-1;for N:=0 to L.Count-1 do if Items[N]=Value then begin Result:=N;Exit end;end;
function OnMaterial(Self:TTerrainTilesView;Index:Integer):TAssetMaterialView;
begin Inc(ModelCalls);Check(Self=V);Check((Index>=0)and(Index<M.Count));Result:=TAssetMaterialView(Mats[Index]);end;
procedure OnLibrary(Self:TAssetMaterialView;Value:Pointer);
begin Inc(ModelCalls);Check((Self=MA)or(Self=MB));Check(Value=Pointer($12345678));PCard(Cardinal(Self)+4)^:=Cardinal(Value);end;
procedure InvokeTile;assembler;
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
 mov edx,PendingIndex
 mov eax,V
 call dword ptr [TileAddress]
 mov Returned,eax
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
TAIL=r'''
procedure Test;
var N,At:Integer;Name:AnsiString;
begin
 FillChar(Buffers,SizeOf(Buffers),$A5);for N:=0 to 8 do FillChar(Buffers[N].Data,SizeOf(Buffers[N].Data),0);
 V:=TTerrainTilesView(@Buffers[0].Data);L:=TAssetListView(@Buffers[1].Data);M:=TAssetListView(@Buffers[2].Data);
 A:=TAssetTileView(@Buffers[3].Data);B:=TAssetTileView(@Buffers[4].Data);F:=TAssetTileView(@Buffers[5].Data);
 MA:=TAssetMaterialView(@Buffers[6].Data);MB:=TAssetMaterialView(@Buffers[7].Data);
 L.Items:=PAssetItems(@Items);M.Items:=PAssetItems(@Mats);V.Tiles:=L;V.Materials:=M;V.FallbackTile:=F;V.FallbackMaterial:=MA;
 A.Name:='grass';B.Name:='stone';F.Name:='fallback';
 try
 for I:=0 to 63 do begin
  L.Count:=3;M.Count:=3;Items[0]:=A;Items[1]:=B;Items[2]:=A;Mats[0]:=MA;Mats[1]:=nil;Mats[2]:=MB;
  for J:=-2 to 4 do begin
   V.SelectedIndex:=J;Validate(V);Inc(Calls);if(J>=0)and(J<3)then Check(V.SelectedIndex=J)else if Edited then Check(V.SelectedIndex=-2)else Check(V.SelectedIndex=-1);
   V.SelectedIndex:=1;Select(V,J);Inc(Calls);if(J>=0)and(J<3)then Check(V.SelectedIndex=J)else Check(V.SelectedIndex=1);
   PendingIndex:=J;InvokeTile;Inc(Calls);if(J>=0)and(J<3)then Check(Returned=Items[J])else Check(Returned=F);
   Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
   V.SelectedIndex:=J;if(J>=0)and(J<3)then Check(Current(V)=Items[J])else Check(Current(V)=F);Inc(Calls);
   SetTile(V,J,B);Inc(Calls);if(J>=0)and(J<3)then Check(Items[J]=B);
   SetTile(V,J,nil);Inc(Calls);if(J>=0)and(J<3)then Check(Items[J]=B);
   SetMaterial(V,J,MB);Inc(Calls);if(J>=0)and(J<3)then Check(Mats[J]=MB);
   SetMaterial(V,J,nil);Inc(Calls);if(J>=0)and(J<3)then Check(Mats[J]=nil);
  end;
  Items[0]:=A;Items[1]:=B;Items[2]:=A;Items[1]:=nil;Check(GetTile(V,1)=F);Inc(Calls);Items[1]:=B;
  Check(Find(V,'grass')=0);Inc(Calls);Name:='st'+'one';Check(Find(V,Name)=1);Inc(Calls);Check(Find(V,'')=-1);Inc(Calls);Check(Find(V,'missing')=-1);Inc(Calls);
  Mats[0]:=MA;Mats[1]:=nil;Mats[2]:=MB;SetLibrary(V,Pointer($12345678));Inc(Calls);Check(V.MaterialIndex=$12345678);Check(PCard(Cardinal(MA)+4)^=$12345678);Check(PCard(Cardinal(MB)+4)^=$12345678);
  Check(Add(V,nil,MA)=-1);Inc(Calls);Check(L.Count=3);Check(M.Count=3);Check(Add(V,B,MB)=1);Inc(Calls);Check(L.Count=4);Check(M.Count=4);Check(Items[3]=B);Check(Mats[3]=MB);
  for J:=0 to 8 do for K:=0 to 15 do begin Check(Buffers[J].Pre[K]=$A5);Check(Buffers[J].Post[K]=$A5);end;
 end;
 finally A.Name:='';B.Name:='';F.Name:='';end;
 At:=0;
 {BODY_CHECKS}
 Check(At=SizeOf(Saved));
end;
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;
 Select:=TSelect(Pointer(Cardinal(Image)+$42E2C8));GetTile:=TTile(Pointer(Cardinal(Image)+$42E2F4));TileAddress:=Pointer(Cardinal(Image)+$42E2F4);
 SetTile:=TSetTile(Pointer(Cardinal(Image)+$42E32C));SetMaterial:=TSetMaterial(Pointer(Cardinal(Image)+$42E3AC));
 Current:=TCurrent(Pointer(Cardinal(Image)+$42E3E4));Validate:=TValidate(Pointer(Cardinal(Image)+$42E414));
 Find:=TFind(Pointer(Cardinal(Image)+$42E438));Add:=TAdd(Pointer(Cardinal(Image)+$42E480));SetLibrary:=TLibrary(Pointer(Cardinal(Image)+$42E284));
 PatchEntry($49DF30,@OnGet);PatchEntry($49E030,@OnPut);PatchEntry($49DD90,@OnAdd);PatchEntry($49DF38,@OnIndex);PatchEntry($42E360,@OnMaterial);PatchEntry($45070C,@OnLibrary);
 {BODY_SAVE}
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));Test;Check(Calls=4096);Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"fixture_invocations":',Calls,',"modeled_calls":',ModelCalls,',"entry_executed":false}');
end.
'''
def program(root,rows):
 sp=importlib.util.spec_from_file_location('_assets83_existing_loader',root/'decomp/experiments/scene-profiles-62/mapped_fixture.py');m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);src=m.PROGRAM
 helpers=src[src.index('function U16'):src.index('function OnReadInteger')];reloc=src[src.index('procedure RelocateImage'):src.index('procedure LoadOwnedImage')];image=src[src.index('procedure LoadOwnedImage'):src.index(' ReaderAddress:=')]+'\nend;\n'
 save=[];checks=[];offset=0
 for q in rows:
  rva=q['va']-0x400000;size=q['size'];save.append(f'Move(PByte(Cardinal(Image)+${rva:X})^,Saved[{offset}],{size});');checks.append(f'for N:=0 to {size-1} do begin Check(PByte(Cardinal(Image)+${rva:X}+Cardinal(N))^=Saved[At]);Inc(At);end;');offset+=size
 assert offset==440
 spec=importlib.util.spec_from_file_location('_assets83_tile_patch_contract',Path(__file__).with_name('fixture_contracts.py'));guard=importlib.util.module_from_spec(spec);spec.loader.exec_module(guard)
 return guard.protect(HEADER+helpers+reloc+image+TAIL.replace('{BODY_SAVE}','\n'.join(save)).replace('{BODY_CHECKS}','\n'.join(checks)),root,rows,modeled=[0x85070c])
def run(root,project,cfg,compiler,baseline,edited,rows):
 directory=project/'pascal-asset-libraries-83';(directory/'Assets83OwnedChecks.dpr').write_bytes(program(root,rows).encode());settings=copy.deepcopy(cfg);settings.update(entry_point='Assets83OwnedChecks.dpr',output_image='Assets83OwnedChecks.exe');compiler(project,settings);results=[]
 for path,flag in [(baseline,'0'),(edited,'1')]:
  value=subprocess.run([str(directory/'build/Assets83OwnedChecks.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=30);assert value.returncode==0,(value.stdout,value.stderr);results.append(json.loads(value.stdout))
 return dict(baseline=results[0],edited=results[1],boundary_entry_patches=6,selected_function_patches=0,other_installed_body_models=[0x85070c],retained_pure_helpers=['Count','IndexInRange','System.@LStrCmp'],scope='Nine selected installed tile-library bodies from complete EXEs; explicit list/material models, names/fallbacks/invalid/nil paths, actual invalid-selection Pascal edit, owned buffer guards, stack/FS/nonvolatile registers and unchanged selected bytes. The material-index propagation body 85070C is modeled here and executed directly in the separate catalog fixture. No owning native allocation/lifetime, XML/assets, game or renderer execution.')
