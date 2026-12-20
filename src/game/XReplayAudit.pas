unit XReplayAudit;

{ Instrumented builds only. Replay package index is the comparison clock.
  Only the test fixture fixes the start clock and RTL random seed. }
interface

uses XProject, XRecordManager;

procedure ReplayAuditProgress(Project: TXProject);
procedure ReplayAuditTick(Manager: TXRecordManager);

implementation

uses SysUtils, XTypes, XLan, XAnimation, XGameObject, XTrackPoint, XDesyncInspector;

var
  Started: Boolean;
  WaitFrames, LastPackage, Limit: Integer;
  Units, Orders, StaticFacing: TStateHasher;
  Trace, Detail: TextFile;
  DumpDetails: Boolean;
  InitialFacing: array of record
    Present: Boolean;
    X, Y, Z: Cardinal;
  end;

procedure ReplayAuditProgress(Project: TXProject);
var
  Replay: string;
begin
  if (Project.FRecordManager = nil) or (Project.FRecordManager.FMode <> lmNone) then Exit;
  if Started then
  begin
    if (Units <> nil) and ((LastPackage >= Limit) or
       ((LastPackage > 0) and (LastPackage >= Project.FRecordManager.FRecordPackages.Count))) then
    begin
      Project.FCloseQuery := True;
      Exit;
    end;
    Exit;
  end;
  Inc(WaitFrames);
  if WaitFrames < 15 then Exit;
  Started := True;
  Replay := GetEnvironmentVariable('OC3_AUDIT_REPLAY');
  if (Replay = '') or (ExtractFileName(Replay) <> Replay) or
     (not SameText(ExtractFileExt(Replay), '.rep')) or
     (not FileExists('.sandbox_win64_manifest.json')) then Exit;
  Replay := 'profiles\Cossack\replays\' + Replay;
  if not FileExists(Replay) then Exit;
  Limit := StrToIntDef(GetEnvironmentVariable('OC3_AUDIT_PACKAGES'), 300);
  if Limit < 1 then Limit := 300;
  AssignFile(Trace, 'replay-audit.csv');
  Rewrite(Trace);
  WriteLn(Trace, 'package,objects,seed,units,orders,static_facing');
  Flush(Trace);
  DumpDetails := GetEnvironmentVariable('OC3_AUDIT_DETAIL') = '1';
  if DumpDetails then
  begin
    AssignFile(Detail, 'replay-detail.csv');
    Rewrite(Detail);
    WriteLn(Detail, 'package,slot,id,active,tag,x,y,z,upx,upy,upz,state,mode,index,scale,targetx,targetz');
  end;
  Units := TStateHasher.Create;
  Orders := TStateHasher.Create;
  StaticFacing := TStateHasher.Create;
  { Start from the same clock regardless of startup/menu latency. }
  Project.FCadencer.FPS := 30;
  Project.FCadencer.FProgressTime.NewTime := 1;
  Project.FCadencer.FLastTime := 1;
  System.RandSeed := 12345;
  Project.FPendingMapFile := Replay;
  Project.FLoadMapNeeded := True;
end;

procedure ReplayAuditTick(Manager: TXRecordManager);
var
  I, J, ObjectCount, State: Integer;
  Dump: Boolean;
  Obj: TXGameObject;
  Path: TXTrackPoint;
  Point: TXTrackPointPointInfo;
begin
  if (Units = nil) or (Manager.FMode <> lmNone) or
     (Manager.FRecordPackagesCursor <= LastPackage) or (LastPackage >= Limit) then Exit;
  LastPackage := Manager.FRecordPackagesCursor;
  Dump := DumpDetails and ((LastPackage = 1) or (LastPackage = Limit) or (LastPackage = 130));
  Units.Reset;
  Orders.Reset;
  StaticFacing.Reset;
  ObjectCount := 0;
  if LastPackage = 1 then
    SetLength(InitialFacing, TXProject(Manager.FProject).GetSpacePartition.FUniqueObjects.Count);
  with TXProject(Manager.FProject).GetSpacePartition.FUniqueObjects do
    for I := 0 to Count - 1 do
    begin
      Obj := TXGameObject(List^[I]);
      if Obj = nil then Continue;
      Inc(ObjectCount);
      Units.AddInteger(I);
      Units.AddInteger(Obj.FUniqueID);
      Units.AddBoolean(Obj.FActive);
      Units.AddInteger(Obj.FStatesTagDirect);
      Units.AddVec3F(Obj.FPosition.FCoords[0], Obj.FPosition.FCoords[1], Obj.FPosition.FCoords[2]);
      State := -1;
      if (Obj.FObjectData <> nil) and (Obj.GetStateMachine <> nil) then
      begin
        State := Obj.GetStateMachine.FCurrentStateIndex;
        Units.AddInteger(State);
      end;
      Path := Obj.FMoveData;
      { Report initial headings separately only for stationary, untagged
        objects without a state machine. Any later rotation also enters
        the main digest, even if the object is still stationary. }
      if (I < Length(InitialFacing)) and (Obj.FStatesTagDirect = 0) and
         ((Obj.FObjectData = nil) or (Obj.GetStateMachine = nil)) and
         ((Path = nil) or (Path.FMode = mmNone)) then
      begin
        StaticFacing.AddInteger(I);
        StaticFacing.AddVec3F(Obj.FUp.FCoords[0], Obj.FUp.FCoords[1], Obj.FUp.FCoords[2]);
        with InitialFacing[I] do
        begin
          if LastPackage = 1 then
          begin
            Present := True;
            X := PCardinal(@Obj.FUp.FCoords[0])^;
            Y := PCardinal(@Obj.FUp.FCoords[1])^;
            Z := PCardinal(@Obj.FUp.FCoords[2])^;
          end;
          if not Present or (X <> PCardinal(@Obj.FUp.FCoords[0])^) or
             (Y <> PCardinal(@Obj.FUp.FCoords[1])^) or
             (Z <> PCardinal(@Obj.FUp.FCoords[2])^) then
            Units.AddVec3F(Obj.FUp.FCoords[0], Obj.FUp.FCoords[1], Obj.FUp.FCoords[2]);
        end;
      end
      else
        Units.AddVec3F(Obj.FUp.FCoords[0], Obj.FUp.FCoords[1], Obj.FUp.FCoords[2]);
      if Dump then
      begin
        Write(Detail, LastPackage, ',', I, ',', Obj.FUniqueID, ',', Ord(Obj.FActive), ',', Obj.FStatesTagDirect);
        for J := 0 to 2 do Write(Detail, ',', PCardinal(@Obj.FPosition.FCoords[J])^);
        for J := 0 to 2 do Write(Detail, ',', PCardinal(@Obj.FUp.FCoords[J])^);
        Write(Detail, ',', State);
        if Path <> nil then
          Write(Detail, ',', Ord(Path.FMode), ',', Path.FCurrentIndex, ',', PCardinal(@Path.FSpeedScale)^,
            ',', PCardinal(@Path.FTargetPosition[0])^, ',', PCardinal(@Path.FTargetPosition[2])^);
        WriteLn(Detail);
      end;
      if Path = nil then Continue;
      Orders.AddInteger(I);
      Orders.AddInteger(Ord(Path.FMode));
      Orders.AddCardinal(Path.FCurrentIndex);
      Orders.AddSingle(Path.FSpeedScale);
      Orders.AddVec2F(Path.FTargetPosition[0], Path.FTargetPosition[2]);
      if Path.FPoints = nil then Continue;
      Orders.AddInteger(Path.FPoints.Count);
      for J := 0 to Path.FPoints.Count - 1 do
      begin
        Point := TXTrackPointPointInfo(Path.FPoints.List^[J]);
        Orders.AddVec2F(Point.Position[0], Point.Position[2]);
        Orders.AddByte(Point.Flag);
      end;
    end;
  if Dump then Flush(Detail);
  WriteLn(Trace, LastPackage, ',', ObjectCount, ',', AnimationRandomKey, ',',
    Hash64ToHex(Units.GetFNV64), ',', Hash64ToHex(Orders.GetFNV64), ',', Hash64ToHex(StaticFacing.GetFNV64));
  Flush(Trace);
end;

finalization
  if DumpDetails then CloseFile(Detail);
  if Units <> nil then CloseFile(Trace);
  Units.Free;
  Orders.Free;
  StaticFacing.Free;
end.
