program OC3Tests;
{ fpcunit test program of the port (win32 only: x87 / Extended like the game). Build and run:
    python tools/port/build.py --tests
  Tests that need the game's own files read the game folder from the OC3_GAME_DIR environment variable and are
  skipped when it is not set. }

{$I oc3.inc}
{$apptype console}

uses
  Interfaces, // LCL widgetset: the game units pull in LCL
  Classes, SysUtils, consoletestrunner,
  TestScriptConstants, TestDiag, TestScene, TestGuiFade, TestMessages, TestCursor, TestWheel, TestActivation, TestVectorFormats, TestScriptFunctions, TestWorldMapData, TestFormations, TestSpacePartition, TestCoverPlacement, TestCallAudit, TestDelphiCompat, TestExecutable, TestPublishedProps, TestWarningsFixes, TestScriptProjectStubs, TestChecksFixes, TestOwnDC, TestPathAndConsts, TestPathStraighten, TestMapHeights, TestNetPackets, TestStrToNumber, TestWorldEdgeBlocks, TestPastTheEnd, TestPastTheEnd2, TestPastTheEnd3, TestEditorGLFailure, TestGLResources, TestPastTheEnd4, TestStaleReferences, TestStaleReferences2, TestPastTheEnd5, TestWithBlocks, TestGameplayReview, TestDiffFindings, TestGameplayReview3, TestDiffFindings2, TestHang, TestFrameMarker, TestOwnDCPaint, TestScriptThreadDebugger, TestGraphicsGuards, TestZLib, TestMaskedFPU, TestSaves, TestNaN,
  TestHandles, TestScriptMem, TestListItems, TestRegistrations, TestScriptTraceHooks, TestInstructionList, TestPatternFiles, TestSyncGuard, TestLostOrder, TestProgressThreads;

var
  App: TTestRunner;
begin
  DefaultFormat := fPlain;
  DefaultRunAllTests := True;
  App := TTestRunner.Create(nil);
  App.Initialize;
  App.Title := 'OC3 port tests';
  App.Run;
  App.Free;
end.
