"""Real Delphi field layouts and native body/ABI observations, without new CFG rules."""
import copy,json,subprocess
import build
from address_link import decode,image_bytes,sha

LAYOUT=r'''program Assets83Layouts;{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}
uses AssetLibraries83,TerrainPatterns83,TerrainDistribution83,AssetLocomotion83,CliffBlocks83,CliffPatterns83,CliffLibraries83;
var N:Integer;
procedure Check(B:Boolean);begin Inc(N);if not B then Halt(N);end;
begin
Check(SizeOf(Pointer)=4);Check(SizeOf(AnsiString)=4);Check(SizeOf(Single)=4);
Check(SizeOf(TCliffVector)=16);Check(SizeOf(TCliffVector3)=12);Check(SizeOf(TCliffPattern)=12);
Check(SizeOf(TTileCornerHeights)=24);Check(SizeOf(TTileCellDescriptor)=11);
Check(SizeOf(TCliffObjectFlags)=1);
Check(TTerrainTilesView.InstanceSize=$20);
Check(Cardinal(@TTerrainTilesView(Pointer($10000)).MaterialIndex)-$10000=$C);
Check(Cardinal(@TTerrainTilesView(Pointer($10000)).Tiles)-$10000=$10);
Check(Cardinal(@TTerrainTilesView(Pointer($10000)).Materials)-$10000=$14);
Check(Cardinal(@TTerrainTilesView(Pointer($10000)).FallbackTile)-$10000=$18);
Check(Cardinal(@TAssetListView(Pointer($10000)).Items)-$10000=8);
Check(Cardinal(@TAssetListView(Pointer($10000)).Count)-$10000=$C);
Check(Cardinal(@TAssetTileView(Pointer($10000)).Name)-$10000=$18);
Check(Cardinal(@TTerrainPatternLibraryView(Pointer($10000)).Items)-$10000=8);
Check(Cardinal(@TTerrainPatternLibraryView(Pointer($10000)).TileLibrary)-$10000=$1C);
Check(Cardinal(@TTerrainPatternLibraryView(Pointer($10000)).MaterialLibrary)-$10000=$20);
Check(Cardinal(@TTerrainPatternLibraryView(Pointer($10000)).SelectedIndex)-$10000=$24);
Check(Cardinal(@TTerrainPatternLibraryView(Pointer($10000)).Fallback)-$10000=$28);
Check(Cardinal(@TTerrainDistributionProfileView(Pointer($10000)).MeshIndices)-$10000=4);
Check(Cardinal(@TTerrainDistributionProfileView(Pointer($10000)).MeshWeights)-$10000=8);
Check(Cardinal(@TTerrainDistributionProfileView(Pointer($10000)).MaterialIndices)-$10000=$C);
Check(Cardinal(@TTerrainDistributionProfileView(Pointer($10000)).MaximumFrequency)-$10000=$10);
Check(Cardinal(@TTerrainDistributionProfileView(Pointer($10000)).Randomness)-$10000=$28);
Check(Cardinal(@TTerrainDistributionProfileView(Pointer($10000)).Season)-$10000=$2C);
Check(Cardinal(@TTerrainDistributionProfileView(Pointer($10000)).TotalWeight)-$10000=$34);
Check(Cardinal(@TLocomotionProfileView(Pointer($10000)).AnimIdleTurnLeft)-$10000=$28);
Check(Cardinal(@TLocomotionProfileView(Pointer($10000)).AnimRight)-$10000=$60);
Check(Cardinal(@TLocomotionProfileView(Pointer($10000)).RightIndex)-$10000=$64);
Check(TCliffBlockView.InstanceSize=$10C);Check(TCliffParentView.InstanceSize=$A0);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).ObjectFlags)-$10000=$3C);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).Direction)-$10000=$48);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).Active)-$10000=$A0);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).Model)-$10000=$A4);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).Scale)-$10000=$A8);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).Position)-$10000=$B8);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).CornerHeights)-$10000=$C8);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).HeightDelta)-$10000=$D8);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).MaterialName)-$10000=$E8);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).MaterialIndex)-$10000=$EC);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).ResourceFile)-$10000=$F0);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).Name)-$10000=$F8);
Check(Cardinal(@TCliffBlockView(Pointer($10000)).Native108)-$10000=$108);
Check(Cardinal(@TCliffSceneObjectView(Pointer($10000)).Position)-$10000=$44);
Check(Cardinal(@TCliffSceneObjectView(Pointer($10000)).Scale)-$10000=$50);
Check(Cardinal(@TCliffSceneObjectView(Pointer($10000)).Material)-$10000=$A0);
Check(Cardinal(@TCliffCoordinatesView(Pointer($10000)).ScaleAxis20)-$10000=$20);
Check(Cardinal(@TCliffMeshView(Pointer($10000)).Vertices)-$10000=$C);
Check(Cardinal(@TCliffMeshListView(Pointer($10000)).Count)-$10000=$C);
Check(Cardinal(@TCliffVerticesView(Pointer($10000)).Count)-$10000=8);
Check(Cardinal(@TCliffLibraryView(Pointer($10000)).Blocks)-$10000=8);
Check(Cardinal(@TCliffLibraryView(Pointer($10000)).ExtraBlocks)-$10000=$1CC);
Check(Cardinal(@TCliffLibraryView(Pointer($10000)).Name)-$10000=$390);
Check(Cardinal(@TCliffLibraryView(Pointer($10000)).MaterialIndex)-$10000=$3A8);
Check(Cardinal(@TCliffLibraryView(Pointer($10000)).ModelContainer)-$10000=$3B0);
Check(Cardinal(@TCliffLibraryView(Pointer($10000)).Active)-$10000=$3B4);
Check(Cardinal(@TCliffLibraryView(Pointer($10000)).FirstLimit)-$10000=$3C0);
Check(Cardinal(@TCliffLibraryView(Pointer($10000)).Counts)-$10000=$3CC);
Check(SizeOf(TCliffLibraryView(nil).Counts)=113);Check(TCliffLibraryView.InstanceSize=$440);
WriteLn('{"checks":',N,',"owning_native_allocations":false}');end.
'''

def layouts(out,cfg):
    directory=out/build.UNIT;(directory/'Assets83Layouts.dpr').write_bytes(LAYOUT.encode())
    settings=copy.deepcopy(cfg);settings.update(entry_point='Assets83Layouts.dpr',output_image='Assets83Layouts.exe')
    build.base.carrier_compile.compile_carrier(out,settings)
    run=subprocess.run([str(directory/'build/Assets83Layouts.exe')],capture_output=True,text=True,timeout=30)
    assert run.returncode==0,(run.returncode,run.stdout,run.stderr)
    return json.loads(run.stdout)

def abi(n,index,rows):
    # Unlike a Script API registrar, these internal methods have no public native
    # declaration table. Source field/record widths are checked by real Delphi;
    # the strict complete-body proof preserves every register, stack argument,
    # virtual-slot displacement, return cleanup and hidden record-result use.
    result=[]
    for row in rows:
        raw=bytes.fromhex(row['native']);ins=decode(raw,row['va'])
        result.append(dict(va=row['va'],symbol=row['symbol'],size=len(raw),native_sha256=sha(raw),
                           returns=[i.op_str for i in ins if i.mnemonic=='ret'],
                           source_data_installed=False,complete_machine_ABI_preserved=True))
    return dict(methods=result,source_layout_fixture='Assets83Layouts',
                ownership='Borrowed native views only; factories, VMTs, init/finalization and managed lifetime remain native.',
                record_results='12-byte vector and 16-byte plane results use genuine Pascal function results; no output-pointer substitution.')
