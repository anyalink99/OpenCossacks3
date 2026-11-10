"""Owned installed catalog/profile/pattern methods; explicit XML and lifetime models."""
from pathlib import Path
import copy,importlib.util,json,subprocess
HEADER=r'''program Assets83CatalogChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}
uses Windows,Classes,SysUtils,AssetRead83,AssetLibraries83,TerrainPatterns83,TerrainDistribution83,AssetLocomotion83,CliffBlocks83,CliffPatterns83,CliffLibraries83;
type PCard=^Cardinal;PInt=^Integer;PFloat=^Single;PText=^AnsiString;
 TBuffer=record Pre:array[0..15]of Byte;Data:array[0..1151]of Byte;Post:array[0..15]of Byte;end;
 TSetPointer=procedure(Self:TTerrainPatternLibraryView;Value:Pointer);
 TSelect=procedure(Self:TTerrainPatternLibraryView;Index:Integer);
 TFind=function(Self:TTerrainPatternLibraryView;const Name:AnsiString):Integer;
 TWithin=function(const Cell:TTileCornerHeights):Boolean;
 TCount=function(const Cell:TTileCornerHeights;Offset:ShortInt):Byte;
 TInit=procedure(var Cell:TTileCellDescriptor);
 TName=procedure(Self:Pointer;const Value:AnsiString);
 TLimit=procedure(Self:TCliffLibraryView;Value:Single);
 TIndex=procedure(Self:TCliffLibraryView;Value:Integer);
 TPlain=procedure(Self:TCliffLibraryView);
 TLoad=procedure(Self:TTerrainDistributionProfileView;Node:Pointer);
 TReset=procedure(var Pattern:TCliffPattern);
 TDigit=function(var Value:Byte):Byte;
 TDecode=procedure(Code:Byte;var Pattern:TCliffPattern);
 TSmallItems=array[0..7]of TCliffBlockView;PSmallItems=^TSmallItems;
 TCliffList=record VMT,Items:Pointer;Count:Integer;end;
var Raw:TMemoryStream;Image:Pointer;ImageSize:Cardinal;Checks,Calls,Models,I,J,K,N,Mode,Ensures,Freed,Removed,Deactivated:Integer;
 Buffers:array[0..15]of TBuffer;Sizes:array[0..15]of Integer;
 PatternLibrary:TTerrainPatternLibraryView;P0,P1:TTerrainPatternView;Patterns:array[0..2]of TTerrainPatternView;
 Profile:TTerrainDistributionProfileView;Locomotion:TLocomotionProfileView;LibraryView:TCliffLibraryView;
 Block,Extra:TCliffBlockView;ExtraList:TCliffList;BaseItems,ExtraItems:TSmallItems;
 Lists:array[0..2]of record Count:Integer;Integers:array[0..7]of Integer;Floats:array[0..7]of Single;end;
 NodeTokens:array[0..31]of Integer;OwnerVMT:array[0..32]of Pointer;
 SetTileLibrary,SetMaterialLibrary:TSetPointer;Select:TSelect;Find:TFind;Within:TWithin;CountAt:TCount;Init:TInit;
 Names:array[0..7]of TName;SetLibraryName:TName;Limits:array[0..2]of TLimit;SetIndex:TIndex;ClearLibrary,DeactivateLibrary:TPlain;LoadProfile:TLoad;
 Reset:TReset;Digit:TDigit;Decode:TDecode;Cell:TTileCornerHeights;Descriptor:TTileCellDescriptor;CliffPattern:TCliffPattern;
 Text,Stage:AnsiString;Value:Byte;MinCorner,MaxCorner,ExpectedCount,Previous,Axis:Integer;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Catalog83 assertion ',Checks,' stage ',Stage);Halt(1);end;end;
procedure Guards;var A,B:Integer;begin for A:=0 to 15 do begin for B:=0 to 15 do begin Check(Buffers[A].Pre[B]=$A5);Check(Buffers[A].Post[B]=$A5);end;for B:=Sizes[A]to 1151 do Check(Buffers[A].Data[B]=$A5);end;end;
procedure OnAssignText(var Dest:AnsiString;const Source:AnsiString);begin Inc(Models);Dest:=Source;end;
procedure OnEnsure(Self:TTerrainPatternLibraryView);begin Inc(Models);Check(Self=PatternLibrary);Inc(Ensures);end;
function OnListItem(Self:Pointer;Index:Integer):TCliffBlockView;
begin Inc(Models);Check(Self=@ExtraList);Check((Index>=0)and(Index<ExtraList.Count));Result:=PSmallItems(ExtraList.Items)^[Index];end;
procedure OnDelete(Self:Pointer;Index:Integer);
begin Inc(Models);Check(Self=@ExtraList);Check((Index>=0)and(Index<ExtraList.Count));Check(Index=ExtraList.Count-1);Dec(ExtraList.Count);end;
procedure OnFree(Self:Pointer);begin Inc(Models);Check((Self=Block)or(Self=Extra)or(Self=@ExtraList));Inc(Freed);end;
procedure OnRemove(Self,Child:Pointer;Release:Boolean);begin Inc(Models);Check(Self=LibraryView.ModelContainer);Check((Child=Block)or(Child=Extra));Check(not Release);Inc(Removed);end;
procedure OnDeactivate(Self:TCliffBlockView);begin Inc(Models);Check(Self=Block);Inc(Deactivated);Self.Active:=False;end;
function ListId(Self:Pointer):Integer;
begin if Self=Profile.MeshIndices then Result:=0 else if Self=Profile.MeshWeights then Result:=1 else begin Check(Self=Profile.MaterialIndices);Result:=2;end;end;
procedure OnListClear(Self:Pointer);begin Inc(Models);Lists[ListId(Self)].Count:=0;end;
function OnIntegerAdd(Self:Pointer;Value:Integer):Integer;
var A:Integer;begin Inc(Models);A:=ListId(Self);Check(A<>1);Result:=Lists[A].Count;Check(Result<8);Lists[A].Integers[Result]:=Value;Inc(Lists[A].Count);end;
function OnSingleAdd(Self:Pointer;Value:Single):Integer;
begin Inc(Models);Check(ListId(Self)=1);Result:=Lists[1].Count;Check(Result<8);Lists[1].Floats[Result]:=Value;Inc(Lists[1].Count);end;
function OnReadSingle(Self:Pointer;const Name:AnsiString;Default:Single):Single;
begin Inc(Models);Check(Self=@NodeTokens[0]);
 if Name='MaxFreq'then begin Check(Default=0);Result:=9;end
 else if Name='AverageFreq'then begin Check(Default=0);Result:=4;end
 else if Name='MinFreq'then begin Check(Default=0);Result:=1;end
 else if Name='LerpPower'then begin Check(Default=1);Result:=3;end
 else if Name='Depth'then begin Check(Default=0);Result:=5;end
 else if Name='AverageDist'then begin Check(Default=0);Result:=6;end
 else begin Check(Name='Rand');Check(Default=1);Result:=0.5;end;end;
function OnReadInteger(Self:Pointer;const Name:AnsiString;Default:Integer):Integer;
begin Inc(Models);Check(Self=@NodeTokens[0]);if Name='NumCells'then begin Check(Default=1);Result:=12;end else begin Check(Name='Season');Check(Default=0);Result:=2;end;end;
function OnFindNode(Self:Pointer;const Name:AnsiString):Pointer;
var A:Integer;begin Inc(Models);Check(Self=@NodeTokens[0]);if Name='meshindices'then A:=1 else if Name='meshfreqs'then A:=2 else begin Check(Name='materialindices');A:=3;end;if(Mode and(1 shl(A-1)))<>0 then Result:=@NodeTokens[A]else Result:=nil;end;
function OnNodeCount(Self:Pointer):Integer;begin Inc(Models);Check((Self=@NodeTokens[1])or(Self=@NodeTokens[2])or(Self=@NodeTokens[3]));Result:=3;end;
function OnNodeItem(Self:Pointer;Index:Integer):Pointer;
var A:Integer;begin Inc(Models);Check((Index>=0)and(Index<3));if Self=@NodeTokens[1]then A:=4 else if Self=@NodeTokens[2]then A:=8 else begin Check(Self=@NodeTokens[3]);A:=12;end;Result:=@NodeTokens[A+Index];end;
function OnAsInteger(Self:Pointer):Integer;
begin Inc(Models);if Self=@NodeTokens[4]then Result:=-4 else if Self=@NodeTokens[5]then Result:=7 else if Self=@NodeTokens[6]then Result:=11 else if Self=@NodeTokens[12]then Result:=2 else if Self=@NodeTokens[13]then Result:=5 else begin Check(Self=@NodeTokens[14]);Result:=9;end;end;
function OnAsSingle(Self:Pointer):Single;
begin Inc(Models);if Self=@NodeTokens[8]then Result:=0.25 else if Self=@NodeTokens[9]then Result:=0.75 else begin Check(Self=@NodeTokens[10]);Result:=0;end;end;
'''
TAIL=r'''
procedure Test;
var A,B,C,D,Q:Integer;
begin
 FillChar(Buffers,SizeOf(Buffers),$A5);FillChar(Sizes,SizeOf(Sizes),0);
 Sizes[0]:=TTerrainPatternLibraryView.InstanceSize;Sizes[1]:=8;Sizes[2]:=8;Sizes[3]:=TTerrainDistributionProfileView.InstanceSize;Sizes[4]:=TLocomotionProfileView.InstanceSize;
 Sizes[5]:=TCliffLibraryView.InstanceSize;Sizes[6]:=TCliffBlockView.InstanceSize;Sizes[7]:=TCliffBlockView.InstanceSize;Sizes[8]:=TCliffSceneObjectView.InstanceSize;
 for A:=0 to 15 do if Sizes[A]>0 then FillChar(Buffers[A].Data,Sizes[A],0);
 PatternLibrary:=TTerrainPatternLibraryView(@Buffers[0].Data);P0:=TTerrainPatternView(@Buffers[1].Data);P1:=TTerrainPatternView(@Buffers[2].Data);Profile:=TTerrainDistributionProfileView(@Buffers[3].Data);Locomotion:=TLocomotionProfileView(@Buffers[4].Data);
 LibraryView:=TCliffLibraryView(@Buffers[5].Data);Block:=TCliffBlockView(@Buffers[6].Data);Extra:=TCliffBlockView(@Buffers[7].Data);LibraryView.ModelContainer:=TCliffSceneObjectView(@Buffers[8].Data);
 OwnerVMT[32]:=@OnRemove;PCard(LibraryView.ModelContainer)^:=Cardinal(@OwnerVMT[0]);
 try
 Stage:='pattern library';P0.Name:='clay';P1.Name:='stone';Patterns[0]:=P0;Patterns[1]:=P1;Patterns[2]:=P0;PatternLibrary.Items:=@Patterns;PatternLibrary.Count:=3;
 SetTileLibrary(PatternLibrary,Pointer($1234));Inc(Calls);Check(PatternLibrary.TileLibrary=Pointer($1234));Check(Ensures=1);
 SetMaterialLibrary(PatternLibrary,Pointer($5678));Inc(Calls);Check(PatternLibrary.MaterialLibrary=Pointer($5678));Check(Ensures=2);
 for A:=-3 to 5 do begin Select(PatternLibrary,A);Inc(Calls);if(A>=0)and(A<3)then Check(PatternLibrary.SelectedIndex=A)else Check(PatternLibrary.SelectedIndex=-1);end;
 Check(Find(PatternLibrary,'clay')=0);Inc(Calls);Check(Find(PatternLibrary,'stone')=1);Inc(Calls);Check(Find(PatternLibrary,'missing')=-1);Inc(Calls);
 Stage:='corners';for A:=-3 to 3 do for B:=-3 to 3 do for C:=-3 to 3 do for D:=-3 to 3 do begin
 FillChar(Cell,SizeOf(Cell),$59);Cell.Corners[0]:=A;Cell.Corners[1]:=B;Cell.Corners[2]:=C;Cell.Corners[3]:=D;MinCorner:=A;MaxCorner:=A;
 for Q:=1 to 3 do begin if Cell.Corners[Q]<MinCorner then MinCorner:=Cell.Corners[Q];if Cell.Corners[Q]>MaxCorner then MaxCorner:=Cell.Corners[Q];end;
 Check(Within(Cell)=(MaxCorner-MinCorner<=2));Inc(Calls);
 for Q:=0 to 3 do begin ExpectedCount:=0;for Axis:=0 to 3 do if Cell.Corners[Axis]=MinCorner+Q then Inc(ExpectedCount);Check(CountAt(Cell,Q)=ExpectedCount);Inc(Calls);end;
 end;
 Stage:='descriptors';FillChar(Descriptor,SizeOf(Descriptor),$A5);Init(Descriptor);Inc(Calls);Check(Descriptor.First=$FFFF);Check(Descriptor.Second=$FFFF);Check(Descriptor.Third=$FFFF);Check(Descriptor.Kind=2);Check(Descriptor.Flags=0);Check(Descriptor.Reserved=0);Check(Descriptor.Season=0);Check(Descriptor.Rotation=0);
 for A:=0 to 255 do begin Value:=A;Check(Digit(Value)=A mod 3);Inc(Calls);Check(Value=A div 3);FillChar(CliffPattern,SizeOf(CliffPattern),$A5);Reset(CliffPattern);Inc(Calls);for Q:=0 to 9 do Check(PByte(Cardinal(@CliffPattern)+Q)^=0);Check(CliffPattern.BlockIndex=-1);Check(CliffPattern.Mode=0);FillChar(CliffPattern,SizeOf(CliffPattern),$A5);Decode(A,CliffPattern);Inc(Calls);for Q:=0 to 9 do Check(PByte(Cardinal(@CliffPattern)+Q)^=0);Check(CliffPattern.BlockIndex=-1);Check(CliffPattern.Mode=0);end;
 for A:=0 to 7 do for B:=0 to 2 do begin if B=0 then Text:=''else if B=1 then Text:='walk_'+IntToStr(A)else Text:=PText(Cardinal(Locomotion)+$28+A*8)^;PInt(Cardinal(Locomotion)+$2C+A*8)^:=123;Names[A](Locomotion,Text);Inc(Calls);Check(PText(Cardinal(Locomotion)+$28+A*8)^=Text);Check(PInt(Cardinal(Locomotion)+$2C+A*8)^=-1);end;
 Stage:='distribution';Profile.MeshIndices:=TAssetIntegerListView(@NodeTokens[24]);Profile.MeshWeights:=TAssetSingleListView(@NodeTokens[25]);Profile.MaterialIndices:=TAssetIntegerListView(@NodeTokens[26]);
 PFloat(Cardinal(Image)+$4F6180)^:=2;
 for Mode:=0 to 7 do begin LoadProfile(Profile,@NodeTokens[0]);Inc(Calls);Check(Profile.MaximumFrequency=9);Check(Profile.AverageFrequency=4);Check(Profile.MinimumFrequency=1);Check(Profile.LerpPower=3);Check(Profile.Depth=10);Check(Profile.AverageDistance=12);Check(Profile.Randomness=0.5);Check(Profile.NumCells=12);Check(Profile.Season=2);Check(Profile.TotalWeight=1);
 for Q:=0 to 2 do if(Mode and(1 shl Q))<>0 then Check(Lists[Q].Count=3)else Check(Lists[Q].Count=0);
 if Lists[0].Count>0 then begin Check(Lists[0].Integers[0]=-4);Check(Lists[0].Integers[1]=7);Check(Lists[0].Integers[2]=11);end;
 if Lists[1].Count>0 then begin Check(Lists[1].Floats[0]=0.25);Check(Lists[1].Floats[1]=0.75);Check(Lists[1].Floats[2]=0);end;
 if Lists[2].Count>0 then begin Check(Lists[2].Integers[0]=2);Check(Lists[2].Integers[1]=5);Check(Lists[2].Integers[2]=9);end;end;
 Stage:='cliff library';SetLibraryName(LibraryView,'granite');Inc(Calls);Check(LibraryView.Name='granite');
 for A:=0 to 2 do for B:=-4 to 4 do begin Previous:=19;PFloat(Cardinal(LibraryView)+$3C0+A*4)^:=Previous;Limits[A](LibraryView,B);Inc(Calls);if B>=0 then Check(PFloat(Cardinal(LibraryView)+$3C0+A*4)^=B)else Check(PFloat(Cardinal(LibraryView)+$3C0+A*4)^=Previous);end;
 BaseItems[0]:=Block;BaseItems[1]:=nil;ExtraItems[0]:=Extra;ExtraItems[1]:=Extra;ExtraList.Items:=@ExtraItems;ExtraList.Count:=2;
 for A:=0 to 112 do begin LibraryView.Counts[A]:=1;LibraryView.Blocks[A]:=@BaseItems;PCard(Cardinal(@ExtraList)+0)^:=0;LibraryView.ExtraBlocks[A]:=@NodeTokens[28];NodeTokens[28]:=Integer(@ExtraList);end;
 SetIndex(LibraryView,31);Inc(Calls);Check(LibraryView.MaterialIndex=31);Check(Block.MaterialIndex=31);Check(Extra.MaterialIndex=31);
 for A:=0 to 112 do LibraryView.Counts[A]:=0;
 LibraryView.Counts[112]:=1;ExtraList.Count:=2;Freed:=0;Removed:=0;ClearLibrary(LibraryView);Inc(Calls);Check(Freed=4);Check(Removed=3);Check(ExtraList.Count=0);
 ExtraList.Count:=2;LibraryView.Active:=True;Block.Active:=True;Freed:=0;Removed:=0;Deactivated:=0;DeactivateLibrary(LibraryView);Inc(Calls);Check(not LibraryView.Active);Check(not Block.Active);Check(Deactivated=1);Check(Freed=2);Check(Removed=2);Check(ExtraList.Count=0);
 DeactivateLibrary(LibraryView);Inc(Calls);Check(Deactivated=1);Check(Freed=2);
 Stage:='guards';Guards;
 finally P0.Name:='';P1.Name:='';LibraryView.Name:='';for A:=0 to 7 do PText(Cardinal(Locomotion)+$28+A*8)^:='';Text:='';end;
end;
begin
 LoadOwnedImage;
 SetTileLibrary:=TSetPointer(Pointer(Cardinal(Image)+$42E5DC));SetMaterialLibrary:=TSetPointer(Pointer(Cardinal(Image)+$42E5E8));Select:=TSelect(Pointer(Cardinal(Image)+$42E570));Find:=TFind(Pointer(Cardinal(Image)+$42E698));Within:=TWithin(Pointer(Cardinal(Image)+$42E14C));CountAt:=TCount(Pointer(Cardinal(Image)+$42E170));Init:=TInit(Pointer(Cardinal(Image)+$42DFA0));
 Names[0]:=TName(Pointer(Cardinal(Image)+$47280C));Names[1]:=TName(Pointer(Cardinal(Image)+$472828));Names[2]:=TName(Pointer(Cardinal(Image)+$4727D4));Names[3]:=TName(Pointer(Cardinal(Image)+$4727F0));Names[4]:=TName(Pointer(Cardinal(Image)+$472844));Names[5]:=TName(Pointer(Cardinal(Image)+$472860));Names[6]:=TName(Pointer(Cardinal(Image)+$47287C));Names[7]:=TName(Pointer(Cardinal(Image)+$472898));
 Reset:=TReset(Pointer(Cardinal(Image)+$44F1C0));Digit:=TDigit(Pointer(Cardinal(Image)+$44F1F0));Decode:=TDecode(Pointer(Cardinal(Image)+$44F218));SetLibraryName:=TName(Pointer(Cardinal(Image)+$45066C));Limits[0]:=TLimit(Pointer(Cardinal(Image)+$4502D4));Limits[1]:=TLimit(Pointer(Cardinal(Image)+$4502F8));Limits[2]:=TLimit(Pointer(Cardinal(Image)+$45031C));SetIndex:=TIndex(Pointer(Cardinal(Image)+$45070C));ClearLibrary:=TPlain(Pointer(Cardinal(Image)+$450060));DeactivateLibrary:=TPlain(Pointer(Cardinal(Image)+$4501F0));LoadProfile:=TLoad(Pointer(Cardinal(Image)+$175D94));
 PatchEntry($5454,@OnAssignText);PatchEntry($42E5A0,@OnEnsure);PatchEntry($24D50,@OnListItem);PatchEntry($24BF0,@OnDelete);PatchEntry($4574,@OnFree);PatchEntry($44F5F8,@OnDeactivate);
 PatchEntry($A96C4,@OnListClear);PatchEntry($AA56C,@OnIntegerAdd);PatchEntry($AA7AC,@OnSingleAdd);PatchEntry($496B1C,@OnReadSingle);PatchEntry($496A8C,@OnReadInteger);PatchEntry($4959F8,@OnFindNode);PatchEntry($4959B0,@OnNodeCount);PatchEntry($495D5C,@OnNodeItem);PatchEntry($495594,@OnAsInteger);PatchEntry($4955A0,@OnAsSingle);
 {SAVE}
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));Test;
 {CHECK}
 Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"installed_invocations":',Calls,',"modeled_calls":',Models,',"entry_executed":false}');end.
'''

def program(root,rows):
    spec=importlib.util.spec_from_file_location('_assets83_catalog_loader',root/'decomp/experiments/scene-profiles-62/mapped_fixture.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);src=m.PROGRAM
    helpers=src[src.index('function U16'):src.index('function OnReadInteger')];reloc=src[src.index('procedure RelocateImage'):src.index('procedure LoadOwnedImage')];image=src[src.index('procedure LoadOwnedImage'):src.index(' ReaderAddress:=')]+'\nend;\n'
    save=[];checks=[];offset=0
    for q in rows:
        rva=q['va']-0x400000;size=q['size'];save.append(f'Move(PByte(Cardinal(Image)+${rva:X})^,Saved[{offset}],{size});');checks.append(f'for N:=0 to {size-1} do Check(PByte(Cardinal(Image)+${rva:X}+Cardinal(N))^=Saved[{offset}+N]);');offset+=size
    assert len(rows)==26 and offset==1882
    header=HEADER.replace('procedure Check(B:Boolean);',f'var Saved:array[0..{offset-1}]of Byte;\nprocedure Check(B:Boolean);')
    spec=importlib.util.spec_from_file_location('_assets83_catalog_patch_contract',Path(__file__).with_name('fixture_contracts.py'));guard=importlib.util.module_from_spec(spec);spec.loader.exec_module(guard)
    return guard.protect(header+helpers+reloc+image+TAIL.replace('{SAVE}','\n'.join(save)).replace('{CHECK}','\n'.join(checks)),root,rows)

def run(root,project,cfg,compiler,images,rows):
    directory=project/cfg['source_directory'];(directory/'Assets83CatalogChecks.dpr').write_bytes(program(root,rows).encode());settings=copy.deepcopy(cfg);settings.update(entry_point='Assets83CatalogChecks.dpr',output_image='Assets83CatalogChecks.exe');compiler(project,settings);results=[]
    for path in images:
        run=subprocess.run([str(directory/'build/Assets83CatalogChecks.exe'),str(path)],cwd=directory,capture_output=True,text=True,timeout=30);assert run.returncode==0,(run.stdout,run.stderr);results.append(json.loads(run.stdout))
    return dict(results=results,entry_executed=False,scope='Installed profile, pattern, name and library methods with explicit XML/list/native-owner lifetime models; borrowed buffers, exhaustive ternary/range inputs, complete byte-preservation snapshots. Native factory, renderer and natural asset-loading lifetime are not executed.')
