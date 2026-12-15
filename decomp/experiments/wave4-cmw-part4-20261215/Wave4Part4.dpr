library Wave4Part4;

uses
  Wave4Part4Base in 'declarations\Wave4Part4Base.pas',
  XCover in 'declarations\XCover.pas',
  XSkyDome in 'declarations\XSkyDome.pas',
  XClouds in 'declarations\XClouds.pas',
  XMapGenerator in 'declarations\XMapGenerator.pas',
  XMapCover in 'declarations\XMapCover.pas',
  XMiniMap in 'declarations\XMiniMap.pas',
  XWorldViewer in 'declarations\XWorldViewer.pas',
  XHorizonRender in 'declarations\XHorizonRender.pas',
  XTopology in 'declarations\XTopology.pas',
  XDecal in 'declarations\XDecal.pas',
  XTerrain in 'declarations\XTerrain.pas',
  XHeightField in 'declarations\XHeightField.pas',
  XSpacePartition in 'declarations\XSpacePartition.pas',
  XCliff in 'declarations\XCliff.pas';

var
  Refs: array[0..18] of TClass;

procedure Keep;
begin
  Refs[0] := XCover.TXCoverMesh;
  Refs[1] := XSkyDome.TXSkyDome;
  Refs[2] := XClouds.TXCloudsBlock;
  Refs[3] := XMapGenerator.TXMapGenerator;
  Refs[4] := XMapCover.TXClimaticZoneItem;
  Refs[5] := XMiniMap.TXMiniMap;
  Refs[6] := XWorldViewer.TXWorldViewer;
  Refs[7] := XHorizonRender.TXHorizonRender;
  Refs[8] := XTopology.TXTopZone;
  Refs[9] := XDecal.TXDecal;
  Refs[10] := XDecal.TXDecalItem;
  Refs[11] := XDecal.TXDecalCollection;
  Refs[12] := XTerrain.TXTerrain;
  Refs[13] := XHeightField.TXHeightFieldCacheInfo;
  Refs[14] := XHeightField.TXHeightField;
  Refs[15] := XSpacePartition.TXSpaceSector;
  Refs[16] := XSpacePartition.TXSpacePartition;
  Refs[17] := XCliff.TXCliffProxy;
  Refs[18] := XCliff.TXWaterProxy;
end;

exports
  Keep;

begin
end.
