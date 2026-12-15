library Wave4Part5;

uses
  Wave4Base in 'declarations\Wave4Base.pas',
  XSelectionBrush in 'declarations\XSelectionBrush.pas',
  XRenderPool in 'declarations\XRenderPool.pas',
  XRace in 'declarations\XRace.pas',
  XViewer in 'declarations\XViewer.pas',
  XArrowBrush in 'declarations\XArrowBrush.pas',
  XEnvironment in 'declarations\XEnvironment.pas',
  XCursor in 'declarations\XCursor.pas',
  XGroup in 'declarations\XGroup.pas',
  XScenario in 'declarations\XScenario.pas',
  XPlayer in 'declarations\XPlayer.pas',
  XAIRegion in 'declarations\XAIRegion.pas',
  XAIRegionViewer in 'declarations\XAIRegionViewer.pas',
  XArmiesViewer in 'declarations\XArmiesViewer.pas',
  XGroupDataViewer in 'declarations\XGroupDataViewer.pas',
  XRenderer in 'declarations\XRenderer.pas',
  XDScriptDebug in 'declarations\XDScriptDebug.pas',
  XProject in 'declarations\XProject.pas',
  XEditorBrushes in 'declarations\XEditorBrushes.pas',
  XStretchBrush in 'declarations\XStretchBrush.pas';

var
  Refs: array[0..34] of TClass;

procedure Keep;
begin
  Refs[0] := XSelectionBrush.TXSelectionBrush;
  Refs[1] := XRenderPool.TXRenderPoolItem;
  Refs[2] := XRace.TXRace;
  Refs[3] := XRace.TXRaces;
  Refs[4] := XViewer.TXViewer;
  Refs[5] := XArrowBrush.TXArrowBrush;
  Refs[6] := XEnvironment.TXEnvironment;
  Refs[7] := XCursor.TXCursorLayer;
  Refs[8] := XAIRegionViewer.TXAIRegionViewer;
  Refs[9] := XGroupDataViewer.TXGroupDataViewerItem;
  Refs[10] := XGroupDataViewer.TXGroupZoneItem;
  Refs[11] := XGroupDataViewer.TXGroupSelectionViewer;
  Refs[12] := XGroupDataViewer.TXGroupZonesCollection;
  Refs[13] := XGroupDataViewer.TXGroupDataViewer;
  Refs[14] := XGroupDataViewer.TXPlayerZoneItem;
  Refs[15] := XRenderer.TXRender;
  Refs[16] := XRenderer.TXRenderTree;
  Refs[17] := XDScriptDebug.TXDebugLines;
  Refs[18] := XDScriptDebug.TXDebugLinesManager;
  Refs[19] := XProject.TXProject;
  Refs[20] := XEditorBrushes.TXBrushSceneObject;
  Refs[21] := XEditorBrushes.TXEditorBrush;
  Refs[22] := XArmiesViewer.TXArmiesViewer;
  Refs[23] := XAIRegion.TXAIRegion;
  Refs[24] := XAIRegion.TXAIRegions;
  Refs[25] := XAIRegion.TXAIRegionManager;
  Refs[26] := XPlayer.TXArmy;
  Refs[27] := XPlayer.TXPlayers;
  Refs[28] := XPlayer.TXPlayer;
  Refs[29] := XPlayer.TXProgressPlayers;
  Refs[30] := XStretchBrush.TXStretchGroupInfo;
  Refs[31] := XScenario.TXActionGroup;
  Refs[32] := XScenario.TXScenario;
  Refs[33] := XScenario.TXScenarioList;
  Refs[34] := XGroup.TXGroups;
end;

exports
  Keep;

begin
end.
