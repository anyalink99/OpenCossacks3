program perf_regression;
{$mode delphi}
{$apptype console}

uses Interfaces, Forms, SysUtils, OSWGeometry, XCollisionMask, XWorld,
  XGPUInstancer, XScriptPerfTelemetry, XScriptJIT64, XPortSettings;

procedure Check(Ok: Boolean; const Test: string);
begin
  if not Ok then
  begin
    WriteLn('FAIL ', Test);
    Halt(1);
  end;
  WriteLn('PASS ', Test);
end;

procedure CheckTrace;
var
  W: TXWorld;
  A, B: TAffineVector;
  Trace: TMoveTrace;
  X, Y, Reused, Rejected: Integer;
begin
  W := TXWorld.Create(64, 64);
  try
    { Keep the root occupied as in a live map. On an empty map the first
      obstacle invalidates every trace which used the empty root. }
    W.SetCellTag(0, 0, 100);
    W.AddQuadTree(90, ctpoGreater);
    W.FTrackPriorityChanges := True;
    A := NullVector;
    A[0] := 0.1;
    A[2] := 0.1;
    B := A;
    B[0] := 3.1;
    B[2] := 1.1;
    Trace.Count := 0;
    Check(TraceLineQuadTreeThreadSafe(W, W.FPriorityProbe, 0, A, B, @Trace), 'clear line');
    Check(MoveTraceStillClear(W, 0, Trace), 'unmodified trace');
    Reused := 0;
    Rejected := 0;
    for Y := 0 to 63 do
      for X := 0 to 63 do
      begin
        if (X = 0) and (Y = 0) then Continue;
        W.SetCellTag(Y, X, 100);
        if MoveTraceStillClear(W, 0, Trace) then
        begin
          Inc(Reused);
          if not TraceLineQuadTreeThreadSafe(W, W.FPriorityProbe, 0, A, B) then
            Check(False, 'unsafe trace reuse');
        end
        else Inc(Rejected);
        W.SetCellTag(Y, X, 0);
      end;
    WriteLn('Cells reused=', Reused, ' rejected=', Rejected);
    Check((Reused > 0) and (Rejected > 0), 'local validation');
    Trace.Count := -1;
    Check(not MoveTraceStillClear(W, 0, Trace), 'overflow fallback');
  finally
    W.Free;
  end;
end;

var Results: AnsiString;
begin
  Check(RunGpuInstancerSelfTest, 'GPU packing and LOD');
  Check(RunScriptPerfTelemetrySelfTest, 'telemetry');
  Check(RunScriptJIT64SelfTest(Results), 'JIT64');
  CheckTrace;
  BlockLocalSimulationShortcuts;
  Check(gSimDecoupleBlocked, 'synchronous simulation guard');
end.
