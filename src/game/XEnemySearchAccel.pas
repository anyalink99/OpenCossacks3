unit XEnemySearchAccel;

{===============================================================================
  Native Pascal Accelerator for Vanilla Enemy Search, TagStates & Hot Helpers (Win64)
  File: src/game/XEnemySearchAccel.pas

  Design:
    - Hooks into XScriptJIT64 via gJITNativeAccelResolver.
    - Accelerates 20 hottest vanilla DWS functions/procedures in Nothing & Combat:
        1. _unit_SearchEnemyScanCells          (scanmode = 0, 1, 2, 3)
        2. _unit_SearchEnemyInCell             (scanmode = 0, 1, 2, 3)
        3. _unit_SearchEnemyScanCellsLongRange (scanmode = 0, 1, 2, 3; shotCount = 0)
        4. _unit_GetRegion
        5. _unit_GetTObj
        6. _unit_GetMaxAttackRadius
        7. _unit_SetTagStates                  (unit.aix fast path, exact settagstates.inc parity)
        8. _misc_GetObjectArgData
        9. _unit_GetObjProp
       10. _unit_GetObjBase
       11. _misc_GetRegionByPos
       12. _unit_IdleGridProgress
       13. _unit_TopologyProgress              (fast path when zone unchanged)
       14. _unit_ScanGridProgress              (fast path when scan cell unchanged)
       15. _unit_TestCapture
       16. _unit_SearchProtectors
       17. _unit_IsWaterUnit
       18. _unit_IsBuilding
       19. _unit_IsArtillery
       20. _unit_GetUsage
    - ZERO hardcoded struct offsets, array strides, or constants: every global
      address, array bound/stride, constant, and field offset is queried
      dynamically from DMScript (TDSManager / TDSTypeClass / TDSTypeArray).
    - 100% mod-safe: automatically disables itself and falls back cleanly to
      JIT64 if any enabled mod overrides unit.script, misc.script,
      classes.script (or units\unit.inc\settagstates.inc for SetTagStates),
      if any symbol/size check fails, if bDbgLogPointerNil is enabled, or for
      rare cold/error branches.
    - 100% deterministic Win32 multiplayer lockstep parity: exact same loop
      order, exact same DScriptRandom call sequence, exact same scan-grid cache
      updates, and exact same floating-point comparisons.
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$INLINE ON}
  {$POINTERMATH ON}
{$ENDIF}
{$H+}
{$R-}
{$Q-}

interface

{$IFDEF CPUX86_64}
{$IFDEF FPC}

procedure RegisterEnemySearchAccel;
procedure InvalidateEnemySearchAccel;
function TryUpdateIdleTickScale(Hnd: Integer): Boolean;

{$ENDIF}
{$ENDIF}

implementation

{$IFDEF CPUX86_64}
{$IFDEF FPC}

uses
  Windows, SysUtils, OSWGeometry, OSWScene, OSWApplicationFileIO, OSWMod,
  dsBase, dsTypeArray, dsTypeClass,
  XProject, XDMScript, XProperty, XGameObject, XStateMachine, XWorld, XTopology,
  XDateTimeManager, XRecordManager, XDScriptMisc,
  XScriptHandleTable, XScriptJIT64, XScriptPerfTelemetry, XPortSettings;

const
  ACCEL_ID_SEARCH_SCAN      = 0;
  ACCEL_ID_SEARCH_CELL      = 1;
  ACCEL_ID_SEARCH_LONGRANGE = 2;
  ACCEL_ID_GET_REGION       = 3;
  ACCEL_ID_GET_TOBJ         = 4;
  ACCEL_ID_GET_MAX_RAD      = 5;
  ACCEL_ID_SET_TAGSTATES    = 6;
  ACCEL_ID_GET_ARGDATA      = 7;
  ACCEL_ID_GET_OBJPROP      = 8;
  ACCEL_ID_GET_OBJBASE      = 9;
  ACCEL_ID_GET_REG_POS      = 10;
  ACCEL_ID_IDLE_GRID        = 11;
  ACCEL_ID_TOPO_PROG        = 12;
  ACCEL_ID_SCAN_GRID        = 13;
  ACCEL_ID_TEST_CAPTURE     = 14;
  ACCEL_ID_SEARCH_PROT      = 15;
  ACCEL_ID_IS_WATER         = 16;
  ACCEL_ID_IS_BUILDING      = 17;
  ACCEL_ID_IS_ARTILLERY     = 18;
  ACCEL_ID_GET_USAGE        = 19;
  ACCEL_ID_COUNT            = 20;

  cAccelNames: array[0..ACCEL_ID_COUNT - 1] of AnsiString = (
    '_unit_SearchEnemyScanCells',
    '_unit_SearchEnemyInCell',
    '_unit_SearchEnemyScanCellsLR',
    '_unit_GetRegion',
    '_unit_GetTObj',
    '_unit_GetMaxAttackRadius',
    '_unit_SetTagStates',
    '_misc_GetObjectArgData',
    '_unit_GetObjProp',
    '_unit_GetObjBase',
    '_misc_GetRegionByPos',
    '_unit_IdleGridProgress',
    '_unit_TopologyProgress',
    '_unit_ScanGridProgress',
    '_unit_TestCapture',
    '_unit_SearchProtectors',
    '_unit_IsWaterUnit',
    '_unit_IsBuilding',
    '_unit_IsArtillery',
    '_unit_GetUsage'
  );

type
  PInt32 = ^LongInt;
  PBoolByte = ^Boolean;
  PSingleVal = ^Single;
  PPtrVal = ^Pointer;

  TAccelStatEntry = record
    Hits: Int64;
    Fallbacks: Int64;
    TotalTicks: Int64;
  end;

  TEnemySearchLayout = record
    Resolved: Boolean;
    Valid: Boolean;
    SetTagStatesModBlocked: Boolean;
    FailStep: Integer;
    { Global base pointers }
    pScanGrid: PByte;
    pScanGridUnits: PByte;
    pIdleGrid: PByte;
    pPlayer: PByte;
    pObjProp: PByte;
    pCustomObjPoints: PByte;
    pPeaceMode: PBoolByte;
    pGridCacheTime: PSingleVal;
    pProfileDbgNil: PBoolByte;
    pUnitTagState: PInt32;
    pRecordWasCleared: PBoolByte;
    { Array strides & bounds }
    ScanGridCountX: Integer;
    ScanGridCountY: Integer;
    ScanGridStrideX: PtrInt;
    ScanGridStrideY: PtrInt;
    ScanUnitsStridePl: PtrInt;
    ScanUnitsStrideX: PtrInt;
    ScanUnitsStrideY: PtrInt;
    IdleGridCountX: Integer;
    IdleGridCountY: Integer;
    IdleGridStrideX: PtrInt;
    IdleGridStrideY: PtrInt;
    MaxPlayerCount: Integer;
    PlayerStride: PtrInt;
    ObjPropCountCid: Integer;
    ObjPropCountId: Integer;
    ObjPropStrideCid: PtrInt;
    ObjPropStrideId: PtrInt;
    ObjBaseCountCid: Integer;
    ObjBaseCountId: Integer;
    ObjBaseStrideCid: PtrInt;
    ObjBaseStrideId: PtrInt;
    CustomPtsCountCid: Integer;
    CustomPtsCountId: Integer;
    CustomPtsStrideCid: PtrInt;
    CustomPtsStrideId: PtrInt;
    MaxWeapon: Integer;
    WeaponStaticStride: PtrInt;
    WeaponStride: PtrInt;
    { TGridList field offsets }
    OffGridCount: PtrInt;
    OffGridBaseList: PtrInt;
    OffGridOwner: PtrInt;
    OffGridPlMask: PtrInt;
    OffGridMask: PtrInt;
    OffGridPlCount: PtrInt;
    OffGridSELastTime: PtrInt;
    OffGridSELastMask: PtrInt;
    OffGridSELastPlMask: PtrInt;
    OffGridSELastRes: PtrInt;
    { TIntegerList field offsets }
    OffListCount: PtrInt;
    OffListBaseList: PtrInt;
    { TPlayer field offsets }
    OffPlEnemyMask: PtrInt;
    OffPlMyMask: PtrInt;
    OffPlObjBase: PtrInt;
    { TObjProp field offsets }
    OffPropKMask: PtrInt;
    OffPropMMask: PtrInt;
    OffPropMaterial: PtrInt;
    OffPropMinAttRad: PtrInt;
    OffPropWeapon: PtrInt;
    OffPropMedia: PtrInt;
    OffPropUsage: PtrInt;
    OffPropBBuilding: PtrInt;
    OffPropBShotDir: PtrInt;
    OffPropBCapture: PtrInt;
    OffPropBWall: PtrInt;
    OffPropBProtector: PtrInt;
    OffPropBArtillery: PtrInt;
    { TCustomObjPoints field offsets }
    OffCustomShotCount: PtrInt;
    { TObjBase / TObjWeapon / TObjWeaponStatic field offsets }
    OffBaseWeapon: PtrInt;
    OffBaseMaxHp: PtrInt;
    OffWeaponStaticEnabled: PtrInt;
    OffWeaponRadiusMax: PtrInt;
    { TObj / TBaseObj field offsets }
    OffObjBaseId: PtrInt;
    OffObjPl: PtrInt;
    OffObjCid: PtrInt;
    OffObjId: PtrInt;
    OffObjHp: PtrInt;
    OffObjScanGridX: PtrInt;
    OffObjScanGridY: PtrInt;
    OffObjIdleGridX: PtrInt;
    OffObjIdleGridY: PtrInt;
    OffObjTopZone: PtrInt;
    OffObjUniqRnd: PtrInt;
    OffObjStandTime: PtrInt;
    IdleLayoutValid: Boolean;
    OffInBattle, OffAttackDelay, OffExitDelay, OffOrderType: PtrInt;
    OrderNone, OrderGuard, OrderMove: LongInt;
    OffObjResAmount: PtrInt;
    OffObjResType: PtrInt;
    OffObjBDead: PtrInt;
    { Script constants }
    cMeleeAttackRadius: Single;
    cMaxAttackRadiusDisp: Single;
    cScanGridSize: Single;
    cIdleGridSize: Single;
    cOkDist: Single;
    cMaxIntFloat: Single;
    cMatBody: LongInt;
    cMatIron: LongInt;
    cMatBuilding: LongInt;
    cMatWood: LongInt;
    cMediaWater: LongInt;
    cUsageNone: LongInt;
    cUsageMortar: LongInt;
    cUsageSuperMortar: LongInt;
    cUsageCannon: LongInt;
    cArgUnitObj: LongInt;
    cArgUnitStoList: LongInt;
    cBaseIdObj: LongInt;
    cLanModeClient: LongInt;
    cResFood: LongInt;
    cResWood: LongInt;
    cResStone: LongInt;
    { StateTag constants }
    cSTResource: LongInt;
    cSTResourceNone: LongInt;
    cSTResourceFood: LongInt;
    cSTResourceWood: LongInt;
    cSTResourceStone: LongInt;
    cSTExecute: LongInt;
    cSTExecuteNone: LongInt;
    cSTExecuteMove: LongInt;
    cSTMove: LongInt;
    cSTMoveIdle: LongInt;
    cSTMoveWalk: LongInt;
    cSTMoveTurn: LongInt;
    cSTWeapon: LongInt;
    cSTAction: LongInt;
    cSTActionNone: LongInt;
    cSTActionAttack: LongInt;
    cSTEssential: LongInt;
    cSTEssentialNone: LongInt;
    cSTEssentialBirth: LongInt;
    cSTEssentialDeath: LongInt;
    cSTVisual: LongInt;
    cSTVisualNone: LongInt;
    cSTVisualStage0: LongInt;
    cSTVisualHide: LongInt;
    cSTSyncStp: LongInt;
    cSTSyncEndpoint: LongInt;
  end;

var
  gLayout: TEnemySearchLayout;
  gAccelStats: array[0..ACCEL_ID_COUNT - 1] of TAccelStatEntry;

procedure ResetAccelTelemetry;
begin
  FillChar(gAccelStats, SizeOf(gAccelStats), 0);
end;

function FormatAccelTelemetryReport: AnsiString;
var
  I: Integer;
  Freq: Int64;
  TotalHits, TotalFallbacks: Int64;
  FreqF, TicksF, HitsF, Ms, AvgUs: Double;
  Lines: AnsiString;
  StatusStr: AnsiString;
begin
  Result := '';
  TotalHits := 0;
  TotalFallbacks := 0;
  for I := 0 to ACCEL_ID_COUNT - 1 do
  begin
    Inc(TotalHits, gAccelStats[I].Hits);
    Inc(TotalFallbacks, gAccelStats[I].Fallbacks);
  end;
  if (TotalHits = 0) and (TotalFallbacks = 0) and (not gLayout.Resolved) then
    Exit;

  QueryPerformanceFrequency(Freq);
  if Freq <= 0 then Freq := 1;
  FreqF := Freq;

  if gLayout.Valid then
    StatusStr := 'ACTIVE'
  else if gLayout.Resolved then
    StatusStr := 'DISABLED (FailStep=' + AnsiString(IntToStr(gLayout.FailStep)) + ')'
  else
    StatusStr := 'NOT RESOLVED';

  Lines := '--- NATIVE ACCELERATOR STATS (XEnemySearchAccel: ' + StatusStr + ') ---' + #13#10 +
           'Function                          Hits  Fallbacks  Total ms   Avg us' + #13#10 +
           '---------------------------- --------- ---------- --------- --------';
  for I := 0 to ACCEL_ID_COUNT - 1 do
  begin
    if (gAccelStats[I].Hits = 0) and (gAccelStats[I].Fallbacks = 0) then
      Continue;
    TicksF := gAccelStats[I].TotalTicks;
    Ms := (TicksF * 1000.0) / FreqF;
    if gAccelStats[I].Hits > 0 then
    begin
      HitsF := gAccelStats[I].Hits;
      AvgUs := (Ms * 1000.0) / HitsF;
    end
    else
      AvgUs := 0.0;
    Lines := Lines + #13#10 + AnsiString(Format('%-28s %9d %10d %9.2f %8.2f', [
      string(cAccelNames[I]), gAccelStats[I].Hits, gAccelStats[I].Fallbacks, Ms, AvgUs]));
  end;
  Result := Lines;
end;

procedure RecordAccelHit(Id: Integer; T0: Int64); inline;
var
  T1: Int64;
begin
  if T0 <> 0 then
  begin
    T1 := ScriptPerfNowTicks;
    Inc(gAccelStats[Id].Hits);
    Inc(gAccelStats[Id].TotalTicks, T1 - T0);
  end;
end;

procedure RecordAccelFallback(Id: Integer; T0: Int64); inline;
begin
  if T0 <> 0 then
    Inc(gAccelStats[Id].Fallbacks);
end;

function AnyModOverridesCoreSearchScripts: Boolean;
var
  I: Integer;
  ModObj: TOSWModLib;
begin
  Result := False;
  if not ApplicationFileIOStored then
    Exit;
  if (ApplicationFileIO = nil) or (ApplicationFileIO.FMods = nil) then
    Exit;
  for I := 0 to ApplicationFileIO.FMods.GetCount - 1 do
  begin
    ModObj := ApplicationFileIO.FMods.GetMod(I);
    if (ModObj <> nil) and (not ModObj.FDisabled) then
    begin
      if ModObj.FileExist(ApplicationFileIO.FMods.Normalize('data\scripts\lib\unit.script')) or
         ModObj.FileExist(ApplicationFileIO.FMods.Normalize('data\scripts\lib\misc.script')) or
         ModObj.FileExist(ApplicationFileIO.FMods.Normalize('data\scripts\lib\classes.script')) then
      begin
        Result := True;
        Exit;
      end;
    end;
  end;
end;

function AnyModOverridesSetTagStates: Boolean;
var
  I: Integer;
  ModObj: TOSWModLib;
begin
  Result := False;
  if not ApplicationFileIOStored then
    Exit;
  if (ApplicationFileIO = nil) or (ApplicationFileIO.FMods = nil) then
    Exit;
  for I := 0 to ApplicationFileIO.FMods.GetCount - 1 do
  begin
    ModObj := ApplicationFileIO.FMods.GetMod(I);
    if (ModObj <> nil) and (not ModObj.FDisabled) then
    begin
      if ModObj.FileExist(ApplicationFileIO.FMods.Normalize('data\scripts\units\unit.inc\settagstates.inc')) or
         ModObj.FileExist(ApplicationFileIO.FMods.Normalize('data\scripts\units\unit.aix')) or
         ModObj.FileExist(ApplicationFileIO.FMods.Normalize('data\scripts\lib\net.script')) then
      begin
        Result := True;
        Exit;
      end;
    end;
  end;
end;

function GetFieldOffsetChecked(Cls: TDSTypeClass; const FieldName: AnsiString;
  ExpectedSize: Integer; out Offset: PtrInt): Boolean;
var
  V: TDSVariable;
begin
  Result := False;
  Offset := 0;
  if Cls = nil then Exit;
  V := Cls.GetVarByName(FieldName);
  if V = nil then Exit;
  if (ExpectedSize > 0) and (V.GetSize <> ExpectedSize) then Exit;
  Offset := PtrInt(V.Address);
  Result := True;
end;

function GetConstIntChecked(const Name: AnsiString; out Val: LongInt): Boolean;
var
  C: TDSConstant;
begin
  Result := False;
  Val := 0;
  if DMScript = nil then Exit;
  C := DMScript.GetConstByName(Name);
  if C = nil then Exit;
  Val := C.IntegerValue;
  Result := True;
end;

function GetConstFloatChecked(const Name: AnsiString; out Val: Single): Boolean;
var
  C: TDSConstant;
begin
  Result := False;
  Val := 0;
  if DMScript = nil then Exit;
  C := DMScript.GetConstByName(Name);
  if C = nil then Exit;
  if (C.ValueType <> nil) and (C.ValueType.TypeKind = dstcInteger) then
    Val := C.IntegerValue
  else
    Val := C.FloatValue;
  Result := True;
end;

function ResolveIdleLayout(ObjType: TDSTypeClass): Boolean;
var
  Orders: TDSVariable;
  Arr: TDSTypeArray;
  FieldOffset: PtrInt;
begin
  Result := False;
  Orders := ObjType.GetVarByName('orders');
  if (Orders = nil) or not (Orders.ValueType is TDSTypeArray) then Exit;
  Arr := TDSTypeArray(Orders.ValueType);
  if (Arr.LowerBound <> 0) or (Arr.UpperBound < 0) or
     not (Arr.ElementType is TDSTypeClass) then Exit;
  if not GetFieldOffsetChecked(TDSTypeClass(Arr.ElementType), 'itype', 4, FieldOffset) then Exit;
  gLayout.OffOrderType := PtrInt(Orders.Address) + FieldOffset;
  Result := GetFieldOffsetChecked(ObjType, 'inbattle', 1, gLayout.OffInBattle) and
    GetFieldOffsetChecked(ObjType, 'attackdelay', 4, gLayout.OffAttackDelay) and
    GetFieldOffsetChecked(ObjType, 'exitdelay', 4, gLayout.OffExitDelay) and
    GetConstIntChecked('gc_obj_order_type_none', gLayout.OrderNone) and
    GetConstIntChecked('gc_obj_order_type_guard', gLayout.OrderGuard) and
    GetConstIntChecked('gc_obj_order_type_move', gLayout.OrderMove);
end;

function ResolveLayoutNow: Boolean;
var
  VScanGrid, VScanUnits, VIdleGrid, VPlayer, VObjProp, VCustomPts: TDSVariable;
  VPeace, VCacheTime, VProfile, VUnitTagState, VRecCleared: TDSVariable;
  VObjBase, VPlCount, VPropWep, VBaseWep, VDbgNil: TDSVariable;
  A1, A2, A3: TDSTypeArray;
  TGrid, TList, TPl, TObjP, TObjB, TWepS, TWep, TObjC, TBaseC, TProfC, TCustC: TDSTypeClass;
  TmpInt: PtrInt;
begin
  Result := False;
  FillChar(gLayout, SizeOf(gLayout), 0);
  gLayout.Resolved := True;
  gLayout.FailStep := 1;

  if (DMScript = nil) or AnyModOverridesCoreSearchScripts then
    Exit;
  gLayout.SetTagStatesModBlocked := AnyModOverridesSetTagStates;

  { 1. Globals }
  gLayout.FailStep := 2;
  VScanGrid := DMScript.GetVarByName('gScanGrid');
  VScanUnits := DMScript.GetVarByName('gScanGridUnits');
  VIdleGrid := DMScript.GetVarByName('gIdleGrid');
  VPlayer := DMScript.GetVarByName('gPlayer');
  VObjProp := DMScript.GetVarByName('gObjProp');
  VCustomPts := DMScript.GetVarByName('gCustomObjPoints');
  VPeace := DMScript.GetVarByName('gbool_peacemode');
  VCacheTime := DMScript.GetVarByName('gfloat_searchenemygridcachetime');
  VProfile := DMScript.GetVarByName('gProfile');
  VUnitTagState := DMScript.GetVarByName('gint_unit_tagstate');
  VRecCleared := DMScript.GetVarByName('gbool_recordwascleared');
  if (VScanGrid = nil) or (VScanUnits = nil) or (VIdleGrid = nil) or (VPlayer = nil) or
     (VObjProp = nil) or (VCustomPts = nil) or (VPeace = nil) or (VCacheTime = nil) or
     (VProfile = nil) or (VUnitTagState = nil) or (VRecCleared = nil) then
    Exit;
  gLayout.FailStep := 3;
  if (VScanGrid.Address = nil) or (VScanUnits.Address = nil) or (VIdleGrid.Address = nil) or
     (VPlayer.Address = nil) or (VObjProp.Address = nil) or (VCustomPts.Address = nil) or
     (VPeace.Address = nil) or (VCacheTime.Address = nil) or (VProfile.Address = nil) or
     (VUnitTagState.Address = nil) or (VRecCleared.Address = nil) then
    Exit;
  gLayout.FailStep := 4;
  if (VPeace.GetSize <> 1) or (VCacheTime.GetSize <> 4) or
     (VUnitTagState.GetSize <> 4) or (VRecCleared.GetSize <> 1) then
    Exit;

  gLayout.pScanGrid := PByte(VScanGrid.Address);
  gLayout.pScanGridUnits := PByte(VScanUnits.Address);
  gLayout.pIdleGrid := PByte(VIdleGrid.Address);
  gLayout.pPlayer := PByte(VPlayer.Address);
  gLayout.pObjProp := PByte(VObjProp.Address);
  gLayout.pCustomObjPoints := PByte(VCustomPts.Address);
  gLayout.pPeaceMode := PBoolByte(VPeace.Address);
  gLayout.pGridCacheTime := PSingleVal(VCacheTime.Address);
  gLayout.pUnitTagState := PInt32(VUnitTagState.Address);
  gLayout.pRecordWasCleared := PBoolByte(VRecCleared.Address);

  { 2. Array bounds & strides }
  gLayout.FailStep := 5;
  if not (VScanGrid.ValueType is TDSTypeArray) then Exit;
  A1 := TDSTypeArray(VScanGrid.ValueType);
  if (A1.LowerBound <> 0) or (not (A1.ElementType is TDSTypeArray)) then Exit;
  A2 := TDSTypeArray(A1.ElementType);
  if (A2.LowerBound <> 0) or (not (A2.ElementType is TDSTypeClass)) then Exit;
  gLayout.ScanGridCountX := A1.UpperBound - A1.LowerBound + 1;
  gLayout.ScanGridCountY := A2.UpperBound - A2.LowerBound + 1;
  gLayout.ScanGridStrideX := A1.ElementType.GetSize;
  gLayout.ScanGridStrideY := A2.ElementType.GetSize;
  TGrid := TDSTypeClass(A2.ElementType);

  gLayout.FailStep := 6;
  if not (VScanUnits.ValueType is TDSTypeArray) then Exit;
  A1 := TDSTypeArray(VScanUnits.ValueType);
  if (A1.LowerBound <> 0) or (not (A1.ElementType is TDSTypeArray)) then Exit;
  A2 := TDSTypeArray(A1.ElementType);
  if (A2.LowerBound <> 0) or (not (A2.ElementType is TDSTypeArray)) then Exit;
  A3 := TDSTypeArray(A2.ElementType);
  if (A3.LowerBound <> 0) or (not (A3.ElementType is TDSTypeClass)) then Exit;
  gLayout.MaxPlayerCount := A1.UpperBound - A1.LowerBound + 1;
  if (A2.UpperBound - A2.LowerBound + 1 <> gLayout.ScanGridCountX) or
     (A3.UpperBound - A3.LowerBound + 1 <> gLayout.ScanGridCountY) then Exit;
  gLayout.ScanUnitsStridePl := A1.ElementType.GetSize;
  gLayout.ScanUnitsStrideX := A2.ElementType.GetSize;
  gLayout.ScanUnitsStrideY := A3.ElementType.GetSize;
  TList := TDSTypeClass(A3.ElementType);

  gLayout.FailStep := 7;
  if not (VIdleGrid.ValueType is TDSTypeArray) then Exit;
  A1 := TDSTypeArray(VIdleGrid.ValueType);
  if (A1.LowerBound <> 0) or (not (A1.ElementType is TDSTypeArray)) then Exit;
  A2 := TDSTypeArray(A1.ElementType);
  if (A2.LowerBound <> 0) or (A2.ElementType.GetSize <> 4) then Exit;
  gLayout.IdleGridCountX := A1.UpperBound - A1.LowerBound + 1;
  gLayout.IdleGridCountY := A2.UpperBound - A2.LowerBound + 1;
  gLayout.IdleGridStrideX := A1.ElementType.GetSize;
  gLayout.IdleGridStrideY := A2.ElementType.GetSize;

  gLayout.FailStep := 8;
  if not (VPlayer.ValueType is TDSTypeArray) then Exit;
  A1 := TDSTypeArray(VPlayer.ValueType);
  if (A1.LowerBound <> 0) or (A1.UpperBound - A1.LowerBound + 1 <> gLayout.MaxPlayerCount) or
     (not (A1.ElementType is TDSTypeClass)) then Exit;
  gLayout.PlayerStride := A1.ElementType.GetSize;
  TPl := TDSTypeClass(A1.ElementType);

  gLayout.FailStep := 9;
  if not (VObjProp.ValueType is TDSTypeArray) then Exit;
  A1 := TDSTypeArray(VObjProp.ValueType);
  if (A1.LowerBound <> 0) or (not (A1.ElementType is TDSTypeArray)) then Exit;
  A2 := TDSTypeArray(A1.ElementType);
  if (A2.LowerBound <> 0) or (not (A2.ElementType is TDSTypeClass)) then Exit;
  gLayout.ObjPropCountCid := A1.UpperBound - A1.LowerBound + 1;
  gLayout.ObjPropCountId := A2.UpperBound - A2.LowerBound + 1;
  gLayout.ObjPropStrideCid := A1.ElementType.GetSize;
  gLayout.ObjPropStrideId := A2.ElementType.GetSize;
  TObjP := TDSTypeClass(A2.ElementType);

  gLayout.FailStep := 91;
  if not (VCustomPts.ValueType is TDSTypeArray) then Exit;
  A1 := TDSTypeArray(VCustomPts.ValueType);
  if (A1.LowerBound <> 0) or (not (A1.ElementType is TDSTypeArray)) then Exit;
  A2 := TDSTypeArray(A1.ElementType);
  if (A2.LowerBound <> 0) or (not (A2.ElementType is TDSTypeClass)) then Exit;
  gLayout.CustomPtsCountCid := A1.UpperBound - A1.LowerBound + 1;
  gLayout.CustomPtsCountId := A2.UpperBound - A2.LowerBound + 1;
  gLayout.CustomPtsStrideCid := A1.ElementType.GetSize;
  gLayout.CustomPtsStrideId := A2.ElementType.GetSize;
  TCustC := TDSTypeClass(A2.ElementType);
  if not GetFieldOffsetChecked(TCustC, 'shotCount', 4, gLayout.OffCustomShotCount) then Exit;

  { TProfile.bDbgLogPointerNil }
  gLayout.FailStep := 10;
  if not (VProfile.ValueType is TDSTypeClass) then Exit;
  TProfC := TDSTypeClass(VProfile.ValueType);
  VDbgNil := TProfC.GetVarByName('bDbgLogPointerNil');
  if (VDbgNil = nil) or (VDbgNil.GetSize <> 1) then Exit;
  gLayout.pProfileDbgNil := PBoolByte(PByte(VProfile.Address) + PtrInt(VDbgNil.Address));

  { TPlayer.objbase }
  gLayout.FailStep := 11;
  VObjBase := TPl.GetVarByName('objbase');
  if (VObjBase = nil) or (not (VObjBase.ValueType is TDSTypeArray)) then Exit;
  gLayout.OffPlObjBase := PtrInt(VObjBase.Address);
  A1 := TDSTypeArray(VObjBase.ValueType);
  if (A1.LowerBound <> 0) or (not (A1.ElementType is TDSTypeArray)) then Exit;
  A2 := TDSTypeArray(A1.ElementType);
  if (A2.LowerBound <> 0) or (not (A2.ElementType is TDSTypeClass)) then Exit;
  gLayout.ObjBaseCountCid := A1.UpperBound - A1.LowerBound + 1;
  gLayout.ObjBaseCountId := A2.UpperBound - A2.LowerBound + 1;
  gLayout.ObjBaseStrideCid := A1.ElementType.GetSize;
  gLayout.ObjBaseStrideId := A2.ElementType.GetSize;
  TObjB := TDSTypeClass(A2.ElementType);

  { TGridList fields }
  gLayout.FailStep := 12;
  if not GetFieldOffsetChecked(TGrid, 'fCount', 4, gLayout.OffGridCount) then Exit;
  if not GetFieldOffsetChecked(TGrid, 'fBaseList', SizeOf(Pointer), gLayout.OffGridBaseList) then Exit;
  if not GetFieldOffsetChecked(TGrid, 'owner', 4, gLayout.OffGridOwner) then Exit;
  if not GetFieldOffsetChecked(TGrid, 'fPlMask', 4, gLayout.OffGridPlMask) then Exit;
  if not GetFieldOffsetChecked(TGrid, 'fMask', 4, gLayout.OffGridMask) then Exit;
  if not GetFieldOffsetChecked(TGrid, 'fSELastCheckTime', 4, gLayout.OffGridSELastTime) then Exit;
  if not GetFieldOffsetChecked(TGrid, 'fSELastCheckMask', 4, gLayout.OffGridSELastMask) then Exit;
  if not GetFieldOffsetChecked(TGrid, 'fSELastCheckPlMask', 4, gLayout.OffGridSELastPlMask) then Exit;
  if not GetFieldOffsetChecked(TGrid, 'fSELastCheckResult', 1, gLayout.OffGridSELastRes) then Exit;
  VPlCount := TGrid.GetVarByName('fPlCount');
  if (VPlCount = nil) or (not (VPlCount.ValueType is TDSTypeArray)) then Exit;
  A1 := TDSTypeArray(VPlCount.ValueType);
  if (A1.LowerBound <> 0) or (A1.ElementType.GetSize <> 4) or
     (A1.UpperBound - A1.LowerBound + 1 < gLayout.MaxPlayerCount) then Exit;
  gLayout.OffGridPlCount := PtrInt(VPlCount.Address);

  { TIntegerList fields }
  gLayout.FailStep := 13;
  if not GetFieldOffsetChecked(TList, 'fCount', 4, gLayout.OffListCount) then Exit;
  if not GetFieldOffsetChecked(TList, 'fBaseList', SizeOf(Pointer), gLayout.OffListBaseList) then Exit;

  { TPlayer fields }
  gLayout.FailStep := 14;
  if not GetFieldOffsetChecked(TPl, 'enemyplmask', 4, gLayout.OffPlEnemyMask) then Exit;
  if not GetFieldOffsetChecked(TPl, 'myplmask', 4, gLayout.OffPlMyMask) then Exit;

  { TObjProp & weapon static fields }
  gLayout.FailStep := 15;
  if not GetFieldOffsetChecked(TObjP, 'kmask', 4, gLayout.OffPropKMask) then Exit;
  if not GetFieldOffsetChecked(TObjP, 'mmask', 4, gLayout.OffPropMMask) then Exit;
  if not GetFieldOffsetChecked(TObjP, 'material', 4, gLayout.OffPropMaterial) then Exit;
  if not GetFieldOffsetChecked(TObjP, 'minattackradius', 4, gLayout.OffPropMinAttRad) then Exit;
  if not GetFieldOffsetChecked(TObjP, 'media', 4, gLayout.OffPropMedia) then Exit;
  if not GetFieldOffsetChecked(TObjP, 'usage', 4, gLayout.OffPropUsage) then Exit;
  if not GetFieldOffsetChecked(TObjP, 'bbuilding', 1, gLayout.OffPropBBuilding) then Exit;
  if not GetFieldOffsetChecked(TObjP, 'bshotdirection', 1, gLayout.OffPropBShotDir) then Exit;
  if not GetFieldOffsetChecked(TObjP, 'bcapture', 1, gLayout.OffPropBCapture) then Exit;
  if not GetFieldOffsetChecked(TObjP, 'bwall', 1, gLayout.OffPropBWall) then Exit;
  if not GetFieldOffsetChecked(TObjP, 'bprotector', 1, gLayout.OffPropBProtector) then Exit;
  if not GetFieldOffsetChecked(TObjP, 'bartillery', 1, gLayout.OffPropBArtillery) then Exit;
  VPropWep := TObjP.GetVarByName('weapon');
  if (VPropWep = nil) or (not (VPropWep.ValueType is TDSTypeArray)) then Exit;
  gLayout.OffPropWeapon := PtrInt(VPropWep.Address);
  A1 := TDSTypeArray(VPropWep.ValueType);
  if (A1.LowerBound <> 0) or (not (A1.ElementType is TDSTypeClass)) then Exit;
  gLayout.MaxWeapon := A1.UpperBound - A1.LowerBound + 1;
  gLayout.WeaponStaticStride := A1.ElementType.GetSize;
  TWepS := TDSTypeClass(A1.ElementType);
  if not GetFieldOffsetChecked(TWepS, 'enabled', 1, gLayout.OffWeaponStaticEnabled) then Exit;

  { TObjBase & weapon fields }
  gLayout.FailStep := 16;
  if not GetFieldOffsetChecked(TObjB, 'maxhp', 4, gLayout.OffBaseMaxHp) then Exit;
  VBaseWep := TObjB.GetVarByName('weapon');
  if (VBaseWep = nil) or (not (VBaseWep.ValueType is TDSTypeArray)) then Exit;
  gLayout.OffBaseWeapon := PtrInt(VBaseWep.Address);
  A1 := TDSTypeArray(VBaseWep.ValueType);
  if (A1.LowerBound <> 0) or (A1.UpperBound - A1.LowerBound + 1 <> gLayout.MaxWeapon) or
     (not (A1.ElementType is TDSTypeClass)) then Exit;
  gLayout.WeaponStride := A1.ElementType.GetSize;
  TWep := TDSTypeClass(A1.ElementType);
  if not GetFieldOffsetChecked(TWep, 'radiusmax', 4, gLayout.OffWeaponRadiusMax) then Exit;

  { TObj / TBaseObj fields }
  gLayout.FailStep := 17;
  if not (DMScript.GetTypeByName('TObj') is TDSTypeClass) then Exit;
  TObjC := TDSTypeClass(DMScript.GetTypeByName('TObj'));
  if not GetFieldOffsetChecked(TObjC, 'baseid', 4, gLayout.OffObjBaseId) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'pl', 4, gLayout.OffObjPl) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'cid', 4, gLayout.OffObjCid) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'id', 4, gLayout.OffObjId) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'hp', 4, gLayout.OffObjHp) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'scanGridX', 4, gLayout.OffObjScanGridX) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'scanGridY', 4, gLayout.OffObjScanGridY) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'idleGridX', 4, gLayout.OffObjIdleGridX) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'idleGridY', 4, gLayout.OffObjIdleGridY) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'topzone', 4, gLayout.OffObjTopZone) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'uniqrnd', 4, gLayout.OffObjUniqRnd) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'standtime', 4, gLayout.OffObjStandTime) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'resamount', 4, gLayout.OffObjResAmount) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'restype', 4, gLayout.OffObjResType) then Exit;
  if not GetFieldOffsetChecked(TObjC, 'bdead', 1, gLayout.OffObjBDead) then Exit;
  if DMScript.GetTypeByName('TBaseObj') is TDSTypeClass then
  begin
    TBaseC := TDSTypeClass(DMScript.GetTypeByName('TBaseObj'));
    if not GetFieldOffsetChecked(TBaseC, 'baseid', 4, TmpInt) then Exit;
    if TmpInt <> gLayout.OffObjBaseId then Exit;
  end;

  { 3. Script constants }
  gLayout.FailStep := 18;
  if not GetConstFloatChecked('gc_unit_meleeattackradius', gLayout.cMeleeAttackRadius) then Exit;
  if not GetConstFloatChecked('gc_obj_maxattackradiusdisp', gLayout.cMaxAttackRadiusDisp) then Exit;
  if not GetConstFloatChecked('gc_scangrid_size', gLayout.cScanGridSize) then Exit;
  if not GetConstFloatChecked('gc_idlegrid_size', gLayout.cIdleGridSize) then Exit;
  if not GetConstFloatChecked('gc_MaxInt', gLayout.cMaxIntFloat) then Exit;
  if not GetConstIntChecked('gc_obj_material_body', gLayout.cMatBody) then Exit;
  if not GetConstIntChecked('gc_obj_material_iron', gLayout.cMatIron) then Exit;
  if not GetConstIntChecked('gc_obj_material_building', gLayout.cMatBuilding) then Exit;
  if not GetConstIntChecked('gc_obj_material_wood', gLayout.cMatWood) then Exit;
  if not GetConstIntChecked('gc_obj_media_water', gLayout.cMediaWater) then Exit;
  if not GetConstIntChecked('gc_obj_usage_none', gLayout.cUsageNone) then Exit;
  if not GetConstIntChecked('gc_obj_usage_mortar', gLayout.cUsageMortar) then Exit;
  if not GetConstIntChecked('gc_obj_usage_supermortar', gLayout.cUsageSuperMortar) then Exit;
  if not GetConstIntChecked('gc_obj_usage_cannon', gLayout.cUsageCannon) then Exit;
  if not GetConstIntChecked('gc_argunit_obj', gLayout.cArgUnitObj) then Exit;
  if not GetConstIntChecked('gc_argunit_stolist', gLayout.cArgUnitStoList) then Exit;
  if not GetConstIntChecked('gc_baseid_obj', gLayout.cBaseIdObj) then Exit;
  if not GetConstIntChecked('gc_lanmode_client', gLayout.cLanModeClient) then Exit;
  if not GetConstIntChecked('gc_resource_type_food', gLayout.cResFood) then Exit;
  if not GetConstIntChecked('gc_resource_type_wood', gLayout.cResWood) then Exit;
  if not GetConstIntChecked('gc_resource_type_stone', gLayout.cResStone) then Exit;

  gLayout.FailStep := 19;
  if not GetConstIntChecked('gc_statetag_resource', gLayout.cSTResource) then Exit;
  if not GetConstIntChecked('gc_statetag_resource_none', gLayout.cSTResourceNone) then Exit;
  if not GetConstIntChecked('gc_statetag_resource_food', gLayout.cSTResourceFood) then Exit;
  if not GetConstIntChecked('gc_statetag_resource_wood', gLayout.cSTResourceWood) then Exit;
  if not GetConstIntChecked('gc_statetag_resource_stone', gLayout.cSTResourceStone) then Exit;
  if not GetConstIntChecked('gc_statetag_execute', gLayout.cSTExecute) then Exit;
  if not GetConstIntChecked('gc_statetag_execute_none', gLayout.cSTExecuteNone) then Exit;
  if not GetConstIntChecked('gc_statetag_execute_move', gLayout.cSTExecuteMove) then Exit;
  if not GetConstIntChecked('gc_statetag_move', gLayout.cSTMove) then Exit;
  if not GetConstIntChecked('gc_statetag_move_idle', gLayout.cSTMoveIdle) then Exit;
  if not GetConstIntChecked('gc_statetag_move_walk', gLayout.cSTMoveWalk) then Exit;
  if not GetConstIntChecked('gc_statetag_move_turn', gLayout.cSTMoveTurn) then Exit;
  if not GetConstIntChecked('gc_statetag_weapon', gLayout.cSTWeapon) then Exit;
  if not GetConstIntChecked('gc_statetag_action', gLayout.cSTAction) then Exit;
  if not GetConstIntChecked('gc_statetag_action_none', gLayout.cSTActionNone) then Exit;
  if not GetConstIntChecked('gc_statetag_action_attack', gLayout.cSTActionAttack) then Exit;
  if not GetConstIntChecked('gc_statetag_essential', gLayout.cSTEssential) then Exit;
  if not GetConstIntChecked('gc_statetag_essential_none', gLayout.cSTEssentialNone) then Exit;
  if not GetConstIntChecked('gc_statetag_essential_birth', gLayout.cSTEssentialBirth) then Exit;
  if not GetConstIntChecked('gc_statetag_essential_death', gLayout.cSTEssentialDeath) then Exit;
  if not GetConstIntChecked('gc_statetag_visual', gLayout.cSTVisual) then Exit;
  if not GetConstIntChecked('gc_statetag_visual_none', gLayout.cSTVisualNone) then Exit;
  if not GetConstIntChecked('gc_statetag_visual_stage_0', gLayout.cSTVisualStage0) then Exit;
  if not GetConstIntChecked('gc_statetag_visual_hide', gLayout.cSTVisualHide) then Exit;
  if not GetConstIntChecked('gc_statetag_sync_stp', gLayout.cSTSyncStp) then Exit;
  if not GetConstIntChecked('gc_statetag_sync_endpoint', gLayout.cSTSyncEndpoint) then Exit;

  gLayout.IdleLayoutValid := ResolveIdleLayout(TObjC);
  gLayout.cOkDist := (gLayout.cScanGridSize * 0.5) * (gLayout.cScanGridSize * 0.5);
  gLayout.FailStep := 0;
  gLayout.Valid := True;
  Result := True;
end;

function EnsureLayout: Boolean; inline;
begin
  { Compiled entry points survive lobby and replay transitions. Decide
    at invocation, before the native shortcut reads or writes game state. }
  if gSimDecoupleBlocked then Exit(False);
  if gLayout.Resolved then
    Result := gLayout.Valid
  else
    Result := ResolveLayoutNow;
end;

function FastResolveObj(Hnd: LongInt): TXGameObject; inline;
begin
  if Hnd = 0 then
    Result := nil
  else
    Result := TXGameObject(ScriptHandleToObj(Hnd, TXGameObject));
end;

function FastEndsWithUnitAix(const S: AnsiString): Boolean; inline;
const
  cSuffix: array[0..8] of AnsiChar = ('\', 'u', 'n', 'i', 't', '.', 'a', 'i', 'x');
var
  Len, I: Integer;
  C: AnsiChar;
begin
  Len := Length(S);
  if Len < 9 then Exit(False);
  for I := 0 to 8 do
  begin
    C := S[Len - 8 + I];
    if (C >= 'A') and (C <= 'Z') then
      C := AnsiChar(Byte(C) or 32);
    if (I = 0) and (C = '/') then
      C := '\';
    if C <> cSuffix[I] then
      Exit(False);
  end;
  Result := True;
end;

function FastIsStateNothing(const S: AnsiString): Boolean; inline;
begin
  Result := (Length(S) = 7) and
            ((S[1] = 'N') or (S[1] = 'n')) and
            ((S[2] = 'o') or (S[2] = 'O')) and
            ((S[3] = 't') or (S[3] = 'T')) and
            ((S[4] = 'h') or (S[4] = 'H')) and
            ((S[5] = 'i') or (S[5] = 'I')) and
            ((S[6] = 'n') or (S[6] = 'N')) and
            ((S[7] = 'g') or (S[7] = 'G'));
end;

function FastGetTObjFromGameObj(Obj: TXGameObject): PByte; inline;
var
  SMProp: TXStateMachineProperty;
  SM: TXStateMachine;
  P: PByte;
begin
  Result := nil;
  if Obj = nil then Exit;
  SMProp := Obj.FObjectData.FStateMachine;
  if SMProp = nil then Exit;
  SM := SMProp.FStateMachine;
  if (SM = nil) or (SM.FArgs = nil) then Exit;
  P := PByte(SM.FArgs.GetDataByInd(gLayout.cArgUnitObj));
  if (P <> nil) and (PInt32(P + gLayout.OffObjBaseId)^ = gLayout.cBaseIdObj) then
    Result := P;
end;

{ Mirrors the optional Nothing hook after order processing. A missing or
  modified layout returns control to the script without writing any state. }
function TryUpdateIdleTickScale(Hnd: Integer): Boolean;
var
  Obj: TXGameObject;
  SM: TXStateMachine;
  Data: PByte;
  Tag, Order, Load, Scale: Integer;
begin
  Result := False;
  if gSimDecoupleBlocked then Exit(True);
  if Hnd <= 0 then Exit;
  Obj := FastResolveObj(Hnd);
  if (Obj = nil) or (Obj.FObjectData = nil) then Exit;
  Load := gActiveSimUnitLoad;
  Scale := 1;
  if gPortSettings.ModPerfScripts and (Load >= 1000) then
  begin
    if not EnsureLayout or not gLayout.IdleLayoutValid then Exit;
    SM := Obj.GetStateMachine;
    if (SM = nil) or (SM.FTagObjectByStateMachine <> PtrInt(Obj)) or
       not FastEndsWithUnitAix(SM.FFileScript) then Exit;
    Data := FastGetTObjFromGameObj(Obj);
    if Data = nil then Exit;
    Tag := Obj.FStatesTagDirect;
    with gLayout do
    if (Obj.FStateTargetObject = nil) and
       ((Tag and cSTEssentialNone) <> 0) and ((Tag and cSTActionNone) <> 0) and
       ((Tag and cSTExecuteNone) <> 0) and (Data[OffObjBDead] = 0) and
       (Data[OffInBattle] = 0) and (PSingleVal(Data + OffAttackDelay)^ <= 0) and
       (PSingleVal(Data + OffExitDelay)^ <= 0) then
    begin
      Order := PInt32(Data + OffOrderType)^;
      if ((Order = OrderMove) and ((Tag and cSTMoveWalk) <> 0)) or
         (((Order = OrderNone) or (Order = OrderGuard)) and
          ((Tag and cSTMoveIdle) <> 0) and ((Tag and (cSTMoveWalk or cSTMoveTurn)) = 0) and
          (PSingleVal(Data + OffObjStandTime)^ >= 0.25)) then
      begin
        if Load >= 5000 then Scale := 4
        else if Load >= 2500 then Scale := 3
        else Scale := 2;
      end;
    end;
  end;
  Obj.SetStateTickScale(Scale);
  Result := True;
end;

function FastGetObjPropPtr(pObj: PByte): PByte; inline;
var
  Cid, Id: LongInt;
begin
  Result := nil;
  if pObj = nil then Exit;
  Cid := PInt32(pObj + gLayout.OffObjCid)^;
  Id := PInt32(pObj + gLayout.OffObjId)^;
  if (Cardinal(Cid) < Cardinal(gLayout.ObjPropCountCid)) and
     (Cardinal(Id) < Cardinal(gLayout.ObjPropCountId)) then
    Result := gLayout.pObjProp + PtrInt(Cid) * gLayout.ObjPropStrideCid + PtrInt(Id) * gLayout.ObjPropStrideId;
end;

function FastGetShotPointsCount(pObj: PByte): LongInt; inline;
var
  Cid, Id: LongInt;
begin
  Result := 0;
  if pObj = nil then Exit;
  Cid := PInt32(pObj + gLayout.OffObjCid)^;
  Id := PInt32(pObj + gLayout.OffObjId)^;
  if (Cardinal(Cid) < Cardinal(gLayout.CustomPtsCountCid)) and
     (Cardinal(Id) < Cardinal(gLayout.CustomPtsCountId)) then
    Result := PInt32(gLayout.pCustomObjPoints +
                     PtrInt(Cid) * gLayout.CustomPtsStrideCid +
                     PtrInt(Id) * gLayout.CustomPtsStrideId +
                     gLayout.OffCustomShotCount)^;
end;

function FastGetStoListCount(Obj: TXGameObject): LongInt; inline;
var
  SMProp: TXStateMachineProperty;
  SM: TXStateMachine;
  P: PByte;
begin
  Result := 0;
  if Obj = nil then Exit;
  SMProp := Obj.FObjectData.FStateMachine;
  if SMProp = nil then Exit;
  SM := SMProp.FStateMachine;
  if (SM = nil) or (SM.FArgs = nil) then Exit;
  P := PByte(SM.FArgs.GetDataByInd(gLayout.cArgUnitStoList));
  if P <> nil then
    Result := PInt32(P + gLayout.OffListCount)^;
end;

procedure FastGetAbsPos(Obj: TXGameObject; out X, Y, Z: Single); inline;
var
  ParentObj: TOSWBaseSceneObject;
  AbsPos: TVector;
begin
  ParentObj := Obj.FParent;
  if (ParentObj = nil) or (osIdentityMatrix in ParentObj.ObjectStyle) then
  begin
    X := Obj.FPosition.FCoords[0];
    Y := Obj.FPosition.FCoords[1];
    Z := Obj.FPosition.FCoords[2];
  end
  else
  begin
    AbsPos := Obj.GetAbsolutePosition;
    X := AbsPos[0];
    Y := AbsPos[1];
    Z := AbsPos[2];
  end;
end;

function FastGetZoneAtXZ(World: TXWorld; Topology: TXTopology; X, Z: Single): LongInt; inline;
var
  I, J: LongInt;
begin
  Result := -1;
  if (World = nil) or (Topology = nil) then Exit;
  I := OSWGeometry.FastFloor(2.0 * X + (World.Width div 2));
  J := OSWGeometry.FastFloor(2.0 * Z + (World.Height div 2));
  if (Cardinal(I) < Cardinal(Length(Topology.FZoneIndex))) and
     (Cardinal(J) < Cardinal(Length(Topology.FZoneIndex[I]))) then
    Result := Topology.FZoneIndex[I, J];
end;

function FastGetRegionAtXZ(World: TXWorld; Topology: TXTopology; X, Z: Single): LongInt; inline;
var
  ZoneIdx: LongInt;
begin
  Result := -1;
  ZoneIdx := FastGetZoneAtXZ(World, Topology, X, Z);
  if (Cardinal(ZoneIdx) < Cardinal(Length(Topology.FZones))) and (Topology.FZones[ZoneIdx] <> nil) then
    Result := Topology.FZones[ZoneIdx].FRegion;
end;

function FastGetMaxAttackRadiusFor(Pl, Cid, Id: LongInt): Single; inline;
var
  pObjProp, pObjBase, pWepStatic, pWep: PByte;
  W: Integer;
  TmpMax: Single;
begin
  Result := -1.0;
  if (Cardinal(Pl) >= Cardinal(gLayout.MaxPlayerCount)) or
     (Cardinal(Cid) >= Cardinal(gLayout.ObjPropCountCid)) or
     (Cardinal(Id) >= Cardinal(gLayout.ObjPropCountId)) or
     (Cardinal(Cid) >= Cardinal(gLayout.ObjBaseCountCid)) or
     (Cardinal(Id) >= Cardinal(gLayout.ObjBaseCountId)) then
    Exit;
  pObjProp := gLayout.pObjProp + PtrInt(Cid) * gLayout.ObjPropStrideCid + PtrInt(Id) * gLayout.ObjPropStrideId;
  pObjBase := gLayout.pPlayer + PtrInt(Pl) * gLayout.PlayerStride + gLayout.OffPlObjBase +
              PtrInt(Cid) * gLayout.ObjBaseStrideCid + PtrInt(Id) * gLayout.ObjBaseStrideId;
  pWepStatic := pObjProp + gLayout.OffPropWeapon;
  pWep := pObjBase + gLayout.OffBaseWeapon;
  for W := 0 to gLayout.MaxWeapon - 1 do
  begin
    if PBoolByte(pWepStatic + gLayout.OffWeaponStaticEnabled)^ then
    begin
      TmpMax := PSingleVal(pWep + gLayout.OffWeaponRadiusMax)^;
      if TmpMax > Result then
        Result := TmpMax;
    end;
    Inc(pWepStatic, gLayout.WeaponStaticStride);
    Inc(pWep, gLayout.WeaponStride);
  end;
end;

{ Exact parity with _unit_SearchProtectors(x, y, plmask) }
function FastSearchProtectorsCore(CellX, CellY, EnemyPlMask: LongInt): LongInt; inline;
var
  pGrid, pBase, pObj, pProp, pPl: PByte;
  Cnt, I, GoHnd, Pl, Cid, Id: LongInt;
  Obj: TXGameObject;
begin
  Result := 0;
  if (Cardinal(CellX) >= Cardinal(gLayout.ScanGridCountX)) or
     (Cardinal(CellY) >= Cardinal(gLayout.ScanGridCountY)) then
    Exit;
  pGrid := gLayout.pScanGrid + PtrInt(CellX) * gLayout.ScanGridStrideX + PtrInt(CellY) * gLayout.ScanGridStrideY;
  Cnt := PInt32(pGrid + gLayout.OffGridCount)^;
  if Cnt <= 0 then Exit;
  { Preserve exact DScriptRandom call for 100% multiplayer determinism }
  OSWGeometry.FastFloor(DScriptRandom * Cnt);
  pBase := PByte(PPtrVal(pGrid + gLayout.OffGridBaseList)^);
  if pBase = nil then Exit;
  for I := 0 to Cnt - 1 do
  begin
    GoHnd := PInt32(pBase + PtrInt(I) * 4)^;
    Obj := FastResolveObj(GoHnd);
    pObj := FastGetTObjFromGameObj(Obj);
    if pObj = nil then Continue;
    Cid := PInt32(pObj + gLayout.OffObjCid)^;
    Id := PInt32(pObj + gLayout.OffObjId)^;
    Pl := PInt32(pObj + gLayout.OffObjPl)^;
    if (Cardinal(Cid) >= Cardinal(gLayout.ObjPropCountCid)) or
       (Cardinal(Id) >= Cardinal(gLayout.ObjPropCountId)) or
       (Cardinal(Pl) >= Cardinal(gLayout.MaxPlayerCount)) then
      Continue;
    pProp := gLayout.pObjProp + PtrInt(Cid) * gLayout.ObjPropStrideCid + PtrInt(Id) * gLayout.ObjPropStrideId;
    if PBoolByte(pProp + gLayout.OffPropBProtector)^ and
       (not PBoolByte(pProp + gLayout.OffPropBBuilding)^) then
    begin
      pPl := gLayout.pPlayer + PtrInt(Pl) * gLayout.PlayerStride;
      if (PInt32(pPl + gLayout.OffPlMyMask)^ and EnemyPlMask) = 0 then
      begin
        Result := GoHnd;
        Exit;
      end;
    end;
  end;
end;

{ Exact parity with _unit_TestCapture(goHnd) }
function FastTestCaptureCore(pObj, pObjProp: PByte): Boolean; inline;
var
  Pl, Cid, Id, ScanX, ScanY, EnemyPlMask, MyPlMask, MaxHp, Hp: LongInt;
  CellX, CellY, CellXMax, CellYMax, I, J, ProtHnd: LongInt;
  pPl, pBase, pGrid, pProtObj, pProtProp: PByte;
  ProtObj: TXGameObject;
begin
  Result := True;
  if (pObj = nil) or (pObjProp = nil) then Exit;
  Pl := PInt32(pObj + gLayout.OffObjPl)^;
  Cid := PInt32(pObj + gLayout.OffObjCid)^;
  Id := PInt32(pObj + gLayout.OffObjId)^;
  if (Cardinal(Pl) >= Cardinal(gLayout.MaxPlayerCount)) or
     (Cardinal(Cid) >= Cardinal(gLayout.ObjBaseCountCid)) or
     (Cardinal(Id) >= Cardinal(gLayout.ObjBaseCountId)) then
    Exit;

  pPl := gLayout.pPlayer + PtrInt(Pl) * gLayout.PlayerStride;
  EnemyPlMask := PInt32(pPl + gLayout.OffPlEnemyMask)^;
  MyPlMask := PInt32(pPl + gLayout.OffPlMyMask)^;

  if PBoolByte(pObjProp + gLayout.OffPropBWall)^ then
  begin
    pBase := pPl + gLayout.OffPlObjBase + PtrInt(Cid) * gLayout.ObjBaseStrideCid + PtrInt(Id) * gLayout.ObjBaseStrideId;
    MaxHp := PInt32(pBase + gLayout.OffBaseMaxHp)^;
    Hp := PInt32(pObj + gLayout.OffObjHp)^;
    if Hp < (MaxHp / 3.0) then
      Exit; { Result := True }
  end;

  ScanX := PInt32(pObj + gLayout.OffObjScanGridX)^;
  ScanY := PInt32(pObj + gLayout.OffObjScanGridY)^;
  CellX := ScanX - 3;
  CellY := ScanY - 3;
  CellXMax := CellX + 6;
  CellYMax := CellY + 6;
  if CellX < 0 then CellX := 0
  else if CellX >= gLayout.ScanGridCountX then CellX := gLayout.ScanGridCountX - 1;
  if CellXMax < 0 then CellXMax := 0
  else if CellXMax >= gLayout.ScanGridCountX then CellXMax := gLayout.ScanGridCountX - 1;
  if CellY < 0 then CellY := 0
  else if CellY >= gLayout.ScanGridCountY then CellY := gLayout.ScanGridCountY - 1;
  if CellYMax < 0 then CellYMax := 0
  else if CellYMax >= gLayout.ScanGridCountY then CellYMax := gLayout.ScanGridCountY - 1;

  for I := CellX to CellXMax do
  begin
    pGrid := gLayout.pScanGrid + PtrInt(I) * gLayout.ScanGridStrideX + PtrInt(CellY) * gLayout.ScanGridStrideY;
    for J := CellY to CellYMax do
    begin
      if (MyPlMask and PInt32(pGrid + gLayout.OffGridPlMask)^) <> 0 then
      begin
        ProtHnd := FastSearchProtectorsCore(I, J, EnemyPlMask);
        if ProtHnd <> 0 then
        begin
          ProtObj := FastResolveObj(ProtHnd);
          pProtObj := FastGetTObjFromGameObj(ProtObj);
          pProtProp := FastGetObjPropPtr(pProtObj);
          if (pProtProp <> nil) and PBoolByte(pProtProp + gLayout.OffPropBProtector)^ then
          begin
            Result := False;
            Exit;
          end;
        end;
      end;
      Inc(pGrid, gLayout.ScanGridStrideY);
    end;
  end;
end;

{ Exact parity with _misc_GetDirAngleToXVector(dirX, dirZ) }
function FastDirAngleToXVector(DirX, DirZ: Single): Single; inline;
begin
  if (DirX * DirX + DirZ * DirZ) > 0.0 then
  begin
    Result := DScriptVectorAngle(1.0, 0.0, 0.0, DirX, 0.0, DirZ);
    if (-DirZ) < 0.0 then
      Result := -Result;
  end
  else
    Result := 0.0;
end;

{ Exact parity with _unit_NeedTurn(goHnd) }
function FastUnitNeedTurn(Obj: TXGameObject; pObjProp: PByte): Boolean; inline;
var
  VDir: TAffineVector;
  DirX, DirY, DirZ, DirX1, DirZ1, Angle: Single;
  StoObj: TXGameObject;
begin
  StoObj := nil;
  if (Obj.FStateTargetObject <> nil) and (Obj.FStateTargetObject is TXGameObject) then
    StoObj := TXGameObject(Obj.FStateTargetObject);
  VDir := Obj.GetVirtualDirectionTransformed;
  if (StoObj <> nil) and ((pObjProp = nil) or (not PBoolByte(pObjProp + gLayout.OffPropBShotDir)^)) then
  begin
    DirX := VDir[0];
    DirZ := VDir[2];
    DirX1 := StoObj.FPosition.FCoords[0] - Obj.FPosition.FCoords[0];
    DirZ1 := StoObj.FPosition.FCoords[2] - Obj.FPosition.FCoords[2];
  end
  else
  begin
    Angle := Obj.GetStateTargetAngle;
    DirX := 1.0;
    DirY := 0.0;
    DirZ := 0.0;
    DScriptVectorRotateY(DirX, DirY, DirZ, Angle);
    DirX1 := VDir[0];
    DirZ1 := VDir[2];
  end;
  Angle := DScriptVectorAngle(DirX1, 0.0, DirZ1, DirX, 0.0, DirZ);
  Result := Angle > Obj.FMoveData.FDirectionCosine;
end;

{ Shared core for scanmode 0, 1, 2, 3 single-cell enemy/heal/capture search }
function SearchEnemyInCellCore(
  GoHnd, CellX, CellY, ScanMode: LongInt;
  MyObj: TXGameObject; pObj: PByte;
  MyPl, MyCid, MyId, EnemyPlMask, MyPlMask, KillMask, MyMaterial: LongInt;
  World: TXWorld; Topology: TXTopology;
  var HoistedReady: Boolean;
  var MyRegion: LongInt;
  var GoX, GoY, GoZ, MaxRad: Single;
  var bMeleeCell: Boolean): LongInt; inline;
var
  pGrid, pList, pBase, pObj2, pObjProp2, pPl2, pObjBase2: PByte;
  PlMask, ActiveMask, PlInd, Cnt, ListCnt, RndInd, K, NewInd: LongInt;
  CandHnd, StateTag, Pl2, Cid2, Id2, Mat2: LongInt;
  CandObj: TXGameObject;
  TrgX, TrgY, TrgZ, DX, DY, DZ, Limit: Single;
  bFlag, bIsEnemy: Boolean;
begin
  Result := 0;
  pGrid := gLayout.pScanGrid + PtrInt(CellX) * gLayout.ScanGridStrideX + PtrInt(CellY) * gLayout.ScanGridStrideY;
  PlMask := PInt32(pGrid + gLayout.OffGridPlMask)^;
  if ScanMode <> 1 then
    ActiveMask := PlMask and EnemyPlMask
  else
    ActiveMask := PlMask and MyPlMask;
  if ActiveMask = 0 then Exit;

  for PlInd := 0 to gLayout.MaxPlayerCount - 1 do
  begin
    if (ActiveMask and (1 shl PlInd)) = 0 then
      Continue;
    Cnt := PInt32(pGrid + gLayout.OffGridPlCount + PtrInt(PlInd) * 4)^;
    if Cnt <= 0 then
      Continue;

    { Lazily hoist unit invariants ONCE per search instead of recomputing for every cell/player }
    if not HoistedReady then
    begin
      FastGetAbsPos(MyObj, GoX, GoY, GoZ);
      MyRegion := FastGetRegionAtXZ(World, Topology, MyObj.FPosition.FCoords[0], MyObj.FPosition.FCoords[2]);
      MaxRad := FastGetMaxAttackRadiusFor(MyPl, MyCid, MyId);
      bMeleeCell := MaxRad <= gLayout.cMeleeAttackRadius;
      if not bMeleeCell then
        MaxRad := MaxRad - gLayout.cMaxAttackRadiusDisp * PSingleVal(pObj + gLayout.OffObjUniqRnd)^;
      HoistedReady := True;
    end;

    RndInd := OSWGeometry.FastFloor(DScriptRandom * Cnt);
    pList := gLayout.pScanGridUnits +
             PtrInt(PlInd) * gLayout.ScanUnitsStridePl +
             PtrInt(CellX) * gLayout.ScanUnitsStrideX +
             PtrInt(CellY) * gLayout.ScanUnitsStrideY;
    ListCnt := PInt32(pList + gLayout.OffListCount)^;
    pBase := PByte(PPtrVal(pList + gLayout.OffListBaseList)^);

    for K := 0 to Cnt - 1 do
    begin
      NewInd := (RndInd + K) mod Cnt;
      if (pBase <> nil) and (Cardinal(NewInd) < Cardinal(ListCnt)) then
        CandHnd := PInt32(pBase + PtrInt(NewInd) * 4)^
      else
        CandHnd := 0;

      if (CandHnd = 0) or (CandHnd = GoHnd) then
        Continue;
      CandObj := FastResolveObj(CandHnd);
      if CandObj = nil then
        Continue;
      StateTag := CandObj.FStatesTagDirect;
      if ((StateTag and gLayout.cSTVisualHide) <> 0) or
         ((StateTag and gLayout.cSTEssentialNone) = 0) then
        Continue;

      if not bMeleeCell then
      begin
        FastGetAbsPos(CandObj, TrgX, TrgY, TrgZ);
        DX := GoX - TrgX;
        DZ := GoZ - TrgZ;
        DY := (GoY - TrgY) * 2.0;
        if DY < 0.0 then DY := 0.0;
        Limit := MaxRad + DY;
        bFlag := (Limit >= 0.0) and ((DX * DX + DZ * DZ) <= (Limit * Limit));
      end
      else
        bFlag := False;

      if (not bFlag) and
         (FastGetRegionAtXZ(World, Topology, CandObj.FPosition.FCoords[0], CandObj.FPosition.FCoords[2]) <> MyRegion) then
        Continue;

      pObj2 := FastGetTObjFromGameObj(CandObj);
      if pObj2 = nil then
        Continue;

      Cid2 := PInt32(pObj2 + gLayout.OffObjCid)^;
      Id2 := PInt32(pObj2 + gLayout.OffObjId)^;
      if (Cardinal(Cid2) >= Cardinal(gLayout.ObjPropCountCid)) or
         (Cardinal(Id2) >= Cardinal(gLayout.ObjPropCountId)) then
        Continue;
      pObjProp2 := gLayout.pObjProp + PtrInt(Cid2) * gLayout.ObjPropStrideCid + PtrInt(Id2) * gLayout.ObjPropStrideId;

      if ScanMode = 3 then
      begin
        if PBoolByte(pObjProp2 + gLayout.OffPropBCapture)^ and FastTestCaptureCore(pObj2, pObjProp2) then
        begin
          Result := CandHnd;
          Exit;
        end;
        Continue;
      end;

      Pl2 := PInt32(pObj2 + gLayout.OffObjPl)^;
      if Cardinal(Pl2) >= Cardinal(gLayout.MaxPlayerCount) then
        Continue;
      pPl2 := gLayout.pPlayer + PtrInt(Pl2) * gLayout.PlayerStride;
      bIsEnemy := (EnemyPlMask and PInt32(pPl2 + gLayout.OffPlMyMask)^) <> 0;

      if (PInt32(pObjProp2 + gLayout.OffPropMMask)^ and KillMask) <> 0 then
      begin
        if ScanMode = 1 then
        begin
          if not bIsEnemy then
          begin
            if (Cardinal(Cid2) < Cardinal(gLayout.ObjBaseCountCid)) and
               (Cardinal(Id2) < Cardinal(gLayout.ObjBaseCountId)) then
            begin
              pObjBase2 := pPl2 + gLayout.OffPlObjBase +
                           PtrInt(Cid2) * gLayout.ObjBaseStrideCid +
                           PtrInt(Id2) * gLayout.ObjBaseStrideId;
              if PInt32(pObj2 + gLayout.OffObjHp)^ < PInt32(pObjBase2 + gLayout.OffBaseMaxHp)^ then
                Result := CandHnd;
            end;
            Exit; { Exact parity with break(MAIN) on line 4932/4935 }
          end;
        end
        else
        begin
          if bIsEnemy then
          begin
            Mat2 := PInt32(pObjProp2 + gLayout.OffPropMaterial)^;
            if (Mat2 = gLayout.cMatBody) or (Mat2 = gLayout.cMatIron) or
               ((MyMaterial = gLayout.cMatBuilding) and (Mat2 = gLayout.cMatWood)) then
            begin
              Result := CandHnd;
              Exit;
            end;
          end;
        end;
      end;

      if (ScanMode = 2) and bIsEnemy and
         PBoolByte(pObjProp2 + gLayout.OffPropBCapture)^ and
         FastTestCaptureCore(pObj2, pObjProp2) then
      begin
        Result := CandHnd;
        Exit;
      end;
    end;
  end;
end;

{-------------------------------------------------------------------------------
  1..3: Enemy Search Accelerators (ScanCells, InCell, ScanCellsLongRange)
-------------------------------------------------------------------------------}

function NativeAccel_SearchEnemyInCell(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd, CellX, CellY, ScanMode: LongInt;
  MyObj: TXGameObject;
  pObj, pMyProp, pMyPl: PByte;
  MyPl, MyCid, MyId, EnemyPlMask, MyPlMask, KillMask, MyMaterial, MyRegion: LongInt;
  World: TXWorld;
  Topology: TXTopology;
  HoistedReady, bMeleeCell: Boolean;
  GoX, GoY, GoZ, MaxRad: Single;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_SEARCH_CELL, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_SEARCH_CELL, T0); Exit(0); end;
  ScanMode := LongInt(Locals[3]);
  if (ScanMode < 0) or (ScanMode > 3) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_CELL, T0);
    Exit(0);
  end;

  if (DMScript = nil) or (DMScript.FProject = nil) or (DMScript.FProject.FMap = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_CELL, T0);
    Exit(0);
  end;
  World := DMScript.FProject.FMap.FWorld;
  if (World = nil) or (World.FTopology = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_CELL, T0);
    Exit(0);
  end;
  Topology := World.FTopology;

  GoHnd := LongInt(Locals[0]);
  CellX := LongInt(Locals[1]);
  CellY := LongInt(Locals[2]);
  if (Cardinal(CellX) >= Cardinal(gLayout.ScanGridCountX)) or
     (Cardinal(CellY) >= Cardinal(gLayout.ScanGridCountY)) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_CELL, T0);
    Exit(0);
  end;

  MyObj := FastResolveObj(GoHnd);
  pObj := FastGetTObjFromGameObj(MyObj);
  if pObj = nil then
  begin
    if (MyObj <> nil) and (MyObj.FObjectData.FStateMachine <> nil) and
       (MyObj.FObjectData.FStateMachine.FStateMachine <> nil) and
       (MyObj.FObjectData.FStateMachine.FStateMachine.FArgs <> nil) and
       (MyObj.FObjectData.FStateMachine.FStateMachine.FArgs.GetDataByInd(gLayout.cArgUnitObj) <> nil) then
    begin
      RecordAccelFallback(ACCEL_ID_SEARCH_CELL, T0);
      Exit(0);
    end;
    OutResult := 0;
    RecordAccelHit(ACCEL_ID_SEARCH_CELL, T0);
    Exit(1);
  end;

  MyPl := PInt32(pObj + gLayout.OffObjPl)^;
  MyCid := PInt32(pObj + gLayout.OffObjCid)^;
  MyId := PInt32(pObj + gLayout.OffObjId)^;
  if (Cardinal(MyPl) >= Cardinal(gLayout.MaxPlayerCount)) or
     (Cardinal(MyCid) >= Cardinal(gLayout.ObjPropCountCid)) or
     (Cardinal(MyId) >= Cardinal(gLayout.ObjPropCountId)) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_CELL, T0);
    Exit(0);
  end;

  pMyPl := gLayout.pPlayer + PtrInt(MyPl) * gLayout.PlayerStride;
  EnemyPlMask := PInt32(pMyPl + gLayout.OffPlEnemyMask)^;
  MyPlMask := PInt32(pMyPl + gLayout.OffPlMyMask)^;
  pMyProp := gLayout.pObjProp + PtrInt(MyCid) * gLayout.ObjPropStrideCid + PtrInt(MyId) * gLayout.ObjPropStrideId;
  KillMask := PInt32(pMyProp + gLayout.OffPropKMask)^;
  MyMaterial := PInt32(pMyProp + gLayout.OffPropMaterial)^;

  HoistedReady := False;
  MyRegion := -1;
  GoX := 0; GoY := 0; GoZ := 0; MaxRad := -1;
  bMeleeCell := False;

  OutResult := SearchEnemyInCellCore(
    GoHnd, CellX, CellY, ScanMode, MyObj, pObj,
    MyPl, MyCid, MyId, EnemyPlMask, MyPlMask, KillMask, MyMaterial,
    World, Topology, HoistedReady, MyRegion, GoX, GoY, GoZ, MaxRad, bMeleeCell);
  RecordAccelHit(ACCEL_ID_SEARCH_CELL, T0);
  Result := 1;
end;

function NativeAccel_SearchEnemyScanCells(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd, X1, Y1, RX1, ScanMode: LongInt;
  pX, pZ, MinSearchDist, MaxSearchDist: Single;
  MyObj, TrgObj: TXGameObject;
  pObj, pMyProp, pMyPl, pGrid: PByte;
  MyPl, MyCid, MyId, MyScanX, MyScanY: LongInt;
  EnemyPlMask, MyPlMask, KillMask, MyMaterial: LongInt;
  PeaceMode, bMeleeScan, NeedCheck, HoistedReady, bMeleeCell: Boolean;
  CurGameTime, CacheTime, MinDistSqr, MaxDistSqr, DistSqr, RelDist, MinDist, MinRelDist: Single;
  GoX, GoY, GoZ, MaxRad, DX, DZ: Single;
  CellX, CellY, CellXMax, CellYMax, RX2, I, J, GridOwner: LongInt;
  TrgHnd, MinRelTrgHnd, MyRegion, StoCnt: LongInt;
  World: TXWorld;
  Topology: TXTopology;
  pGridBase: PByte;
  StrideX, StrideY: PtrInt;
  OffOwner, OffPlMask, OffMask, OffSELastTime, OffSELastMask, OffSELastPlMask, OffSELastRes: PtrInt;
  CellPlMask: LongInt;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_SEARCH_SCAN, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_SEARCH_SCAN, T0); Exit(0); end;

  ScanMode := LongInt(Locals[8]);
  if (ScanMode < 0) or (ScanMode > 3) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_SCAN, T0);
    Exit(0);
  end;

  if (DMScript = nil) or (DMScript.FProject = nil) or
     (DMScript.FProject.FMap = nil) or (ActiveManager = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_SCAN, T0);
    Exit(0);
  end;
  World := DMScript.FProject.FMap.FWorld;
  if (World = nil) or (World.FTopology = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_SCAN, T0);
    Exit(0);
  end;
  Topology := World.FTopology;

  GoHnd := LongInt(Locals[0]);
  pX := PSingleVal(@Locals[1])^;
  pZ := PSingleVal(@Locals[2])^;
  MinSearchDist := PSingleVal(@Locals[3])^;
  MaxSearchDist := PSingleVal(@Locals[4])^;
  X1 := LongInt(Locals[5]);
  Y1 := LongInt(Locals[6]);
  RX1 := LongInt(Locals[7]);

  MyObj := FastResolveObj(GoHnd);
  pObj := FastGetTObjFromGameObj(MyObj);
  if pObj = nil then begin RecordAccelFallback(ACCEL_ID_SEARCH_SCAN, T0); Exit(0); end;

  MyPl := PInt32(pObj + gLayout.OffObjPl)^;
  MyCid := PInt32(pObj + gLayout.OffObjCid)^;
  MyId := PInt32(pObj + gLayout.OffObjId)^;
  MyScanX := PInt32(pObj + gLayout.OffObjScanGridX)^;
  MyScanY := PInt32(pObj + gLayout.OffObjScanGridY)^;

  if (Cardinal(MyPl) >= Cardinal(gLayout.MaxPlayerCount)) or
     (Cardinal(MyCid) >= Cardinal(gLayout.ObjPropCountCid)) or
     (Cardinal(MyId) >= Cardinal(gLayout.ObjPropCountId)) or
     (Cardinal(MyScanX) >= Cardinal(gLayout.ScanGridCountX)) or
     (Cardinal(MyScanY) >= Cardinal(gLayout.ScanGridCountY)) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_SCAN, T0);
    Exit(0);
  end;

  PeaceMode := gLayout.pPeaceMode^;
  if PeaceMode then
  begin
    pGrid := gLayout.pScanGrid + PtrInt(MyScanX) * gLayout.ScanGridStrideX + PtrInt(MyScanY) * gLayout.ScanGridStrideY;
    GridOwner := PInt32(pGrid + gLayout.OffGridOwner)^;
    if (GridOwner >= 0) and (GridOwner <> MyPl) then
    begin
      OutResult := 0;
      RecordAccelHit(ACCEL_ID_SEARCH_SCAN, T0);
      Exit(1);
    end;
  end;

  pMyProp := gLayout.pObjProp + PtrInt(MyCid) * gLayout.ObjPropStrideCid + PtrInt(MyId) * gLayout.ObjPropStrideId;
  pMyPl := gLayout.pPlayer + PtrInt(MyPl) * gLayout.PlayerStride;

  bMeleeScan := PSingleVal(pMyProp + gLayout.OffPropMinAttRad)^ < gLayout.cMeleeAttackRadius;
  MinDistSqr := MinSearchDist * MinSearchDist;
  if bMeleeScan or (PSingleVal(pObj + gLayout.OffObjStandTime)^ > 0.25) then
    MaxDistSqr := MaxSearchDist * MaxSearchDist
  else
  begin
    DX := MaxSearchDist - gLayout.cMaxAttackRadiusDisp * PSingleVal(pObj + gLayout.OffObjUniqRnd)^;
    MaxDistSqr := DX * DX;
  end;

  MinDist := gLayout.cMaxIntFloat;
  MinRelDist := gLayout.cMaxIntFloat;
  MinRelTrgHnd := 0;

  EnemyPlMask := PInt32(pMyPl + gLayout.OffPlEnemyMask)^;
  MyPlMask := PInt32(pMyPl + gLayout.OffPlMyMask)^;
  KillMask := PInt32(pMyProp + gLayout.OffPropKMask)^;
  MyMaterial := PInt32(pMyProp + gLayout.OffPropMaterial)^;

  CellX := X1 - RX1;
  CellY := Y1 - RX1;
  RX2 := RX1 + RX1;
  CellXMax := CellX + RX2;
  CellYMax := CellY + RX2;
  if CellX < 0 then CellX := 0
  else if CellX >= gLayout.ScanGridCountX then CellX := gLayout.ScanGridCountX - 1;
  if CellXMax < 0 then CellXMax := 0
  else if CellXMax >= gLayout.ScanGridCountX then CellXMax := gLayout.ScanGridCountX - 1;
  if CellY < 0 then CellY := 0
  else if CellY >= gLayout.ScanGridCountY then CellY := gLayout.ScanGridCountY - 1;
  if CellYMax < 0 then CellYMax := 0
  else if CellYMax >= gLayout.ScanGridCountY then CellYMax := gLayout.ScanGridCountY - 1;

  CurGameTime := DMScript.FProject.FRecordManager.FRecordedTime / ActiveManager.GetNormalSpeedFactor;
  CacheTime := gLayout.pGridCacheTime^;

  HoistedReady := False;
  MyRegion := -1;
  GoX := 0; GoY := 0; GoZ := 0; MaxRad := -1;
  bMeleeCell := False;

  pGridBase := gLayout.pScanGrid;
  StrideX := gLayout.ScanGridStrideX;
  StrideY := gLayout.ScanGridStrideY;
  OffOwner := gLayout.OffGridOwner;
  OffPlMask := gLayout.OffGridPlMask;
  OffMask := gLayout.OffGridMask;
  OffSELastTime := gLayout.OffGridSELastTime;
  OffSELastMask := gLayout.OffGridSELastMask;
  OffSELastPlMask := gLayout.OffGridSELastPlMask;
  OffSELastRes := gLayout.OffGridSELastRes;

  for I := CellX to CellXMax do
  begin
    pGrid := pGridBase + PtrInt(I) * StrideX + PtrInt(CellY) * StrideY;
    for J := CellY to CellYMax do
    begin
      CellPlMask := PInt32(pGrid + OffPlMask)^;
      if (ScanMode = 1) then
        NeedCheck := CellPlMask <> 0
      else
        NeedCheck := ((CellPlMask and EnemyPlMask) <> 0) and
                     ((PInt32(pGrid + OffMask)^ and KillMask) <> 0);

      if NeedCheck and
         ((not PeaceMode) or
          (PInt32(pGrid + OffOwner)^ < 0) or
          (PInt32(pGrid + OffOwner)^ = MyPl)) then
      begin
        if ScanMode <> 1 then
        begin
          if ((CurGameTime - PSingleVal(pGrid + OffSELastTime)^) > CacheTime) or
             (PInt32(pGrid + OffSELastMask)^ <> KillMask) or
             (PInt32(pGrid + OffSELastPlMask)^ <> EnemyPlMask) then
          begin
            PInt32(pGrid + OffSELastMask)^ := KillMask;
            PInt32(pGrid + OffSELastPlMask)^ := EnemyPlMask;
            NeedCheck := True;
          end
          else
            NeedCheck := PBoolByte(pGrid + OffSELastRes)^;
        end;

        if NeedCheck then
        begin
          TrgHnd := SearchEnemyInCellCore(
            GoHnd, I, J, ScanMode, MyObj, pObj,
            MyPl, MyCid, MyId, EnemyPlMask, MyPlMask, KillMask, MyMaterial,
            World, Topology, HoistedReady, MyRegion, GoX, GoY, GoZ, MaxRad, bMeleeCell);

          PSingleVal(pGrid + OffSELastTime)^ := CurGameTime;
          PBoolByte(pGrid + OffSELastRes)^ := (TrgHnd <> 0);

          if TrgHnd <> 0 then
          begin
            TrgObj := FastResolveObj(TrgHnd);
            if TrgObj <> nil then
            begin
              DX := pX - TrgObj.FPosition.FCoords[0];
              DZ := pZ - TrgObj.FPosition.FCoords[2];
            end
            else
            begin
              DX := pX;
              DZ := pZ;
            end;
            DistSqr := DX * DX + DZ * DZ;
            if (DistSqr > MinDistSqr) and (DistSqr < MaxDistSqr) then
            begin
              if DistSqr < MinDist then
                MinDist := DistSqr;
              if bMeleeScan then
              begin
                StoCnt := FastGetStoListCount(TrgObj);
                RelDist := DistSqr * (1.0 + StoCnt * 0.125);
              end
              else
                RelDist := DistSqr;
              if RelDist < MinRelDist then
              begin
                MinRelDist := RelDist;
                MinRelTrgHnd := TrgHnd;
                if bMeleeScan and (MinDist < gLayout.cOkDist) then
                begin
                  OutResult := MinRelTrgHnd;
                  RecordAccelHit(ACCEL_ID_SEARCH_SCAN, T0);
                  Exit(1);
                end;
              end;
            end;
          end;
        end;
      end;
      Inc(pGrid, StrideY);
    end;
  end;

  OutResult := MinRelTrgHnd;
  RecordAccelHit(ACCEL_ID_SEARCH_SCAN, T0);
  Result := 1;
end;

{ 3. _unit_SearchEnemyScanCellsLongRange(goHnd, pX, pZ, minsearchdist, x1, y1, rx1, trynum, scanmode) }
function NativeAccel_SearchEnemyScanCellsLongRange(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd, X1, Y1, RX1, TryNum, ScanMode: LongInt;
  pX, pZ, MinSearchDist, MinDistSqr, MinDist, DistSqr, DX, DZ: Single;
  MyObj, TrgObj: TXGameObject;
  pObj, pMyProp, pMyPl, pGrid: PByte;
  MyPl, MyCid, MyId, EnemyPlMask, MyPlMask, KillMask, MyMaterial: LongInt;
  CellX, CellY, CellXMax, CellYMax, RX2, I, CellDX, CellDY, PlMask, GridOwner: LongInt;
  TrgHnd, MinTrgHnd, MyRegion: LongInt;
  PeaceMode, bIsEnemy, OwnerOk, HoistedReady, bMeleeCell: Boolean;
  GoX, GoY, GoZ, MaxRad: Single;
  World: TXWorld;
  Topology: TXTopology;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_SEARCH_LONGRANGE, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_SEARCH_LONGRANGE, T0); Exit(0); end;

  ScanMode := LongInt(Locals[8]);
  if (ScanMode < 0) or (ScanMode > 3) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_LONGRANGE, T0);
    Exit(0);
  end;

  if (DMScript = nil) or (DMScript.FProject = nil) or (DMScript.FProject.FMap = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_LONGRANGE, T0);
    Exit(0);
  end;
  World := DMScript.FProject.FMap.FWorld;
  if (World = nil) or (World.FTopology = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_LONGRANGE, T0);
    Exit(0);
  end;
  Topology := World.FTopology;

  GoHnd := LongInt(Locals[0]);
  MyObj := FastResolveObj(GoHnd);
  pObj := FastGetTObjFromGameObj(MyObj);
  if pObj = nil then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_LONGRANGE, T0);
    Exit(0);
  end;

  { Buildings/towers with shot points fall back to JIT64 for _misc_ShotPointsAllowShoot }
  if FastGetShotPointsCount(pObj) > 0 then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_LONGRANGE, T0);
    Exit(0);
  end;

  MyPl := PInt32(pObj + gLayout.OffObjPl)^;
  MyCid := PInt32(pObj + gLayout.OffObjCid)^;
  MyId := PInt32(pObj + gLayout.OffObjId)^;
  if (Cardinal(MyPl) >= Cardinal(gLayout.MaxPlayerCount)) or
     (Cardinal(MyCid) >= Cardinal(gLayout.ObjPropCountCid)) or
     (Cardinal(MyId) >= Cardinal(gLayout.ObjPropCountId)) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_LONGRANGE, T0);
    Exit(0);
  end;

  pX := PSingleVal(@Locals[1])^;
  pZ := PSingleVal(@Locals[2])^;
  MinSearchDist := PSingleVal(@Locals[3])^;
  X1 := LongInt(Locals[4]);
  Y1 := LongInt(Locals[5]);
  RX1 := LongInt(Locals[6]);
  TryNum := LongInt(Locals[7]);

  CellX := X1 - RX1;
  CellY := Y1 - RX1;
  RX2 := RX1 + RX1;
  CellXMax := CellX + RX2;
  CellYMax := CellY + RX2;
  if CellX < 0 then CellX := 0
  else if CellX >= gLayout.ScanGridCountX then CellX := gLayout.ScanGridCountX - 1;
  if CellXMax < 0 then CellXMax := 0
  else if CellXMax >= gLayout.ScanGridCountX then CellXMax := gLayout.ScanGridCountX - 1;
  if CellY < 0 then CellY := 0
  else if CellY >= gLayout.ScanGridCountY then CellY := gLayout.ScanGridCountY - 1;
  if CellYMax < 0 then CellYMax := 0
  else if CellYMax >= gLayout.ScanGridCountY then CellYMax := gLayout.ScanGridCountY - 1;

  { Guard corner case where cellx = cellxmax = ScanGridCountX - 1 (floor(1+random*0) would OOB) }
  if (CellXMax >= gLayout.ScanGridCountX - 1) and (CellX = CellXMax) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_LONGRANGE, T0);
    Exit(0);
  end;
  if (CellYMax >= gLayout.ScanGridCountY - 1) and (CellY = CellYMax) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_LONGRANGE, T0);
    Exit(0);
  end;

  pMyPl := gLayout.pPlayer + PtrInt(MyPl) * gLayout.PlayerStride;
  EnemyPlMask := PInt32(pMyPl + gLayout.OffPlEnemyMask)^;
  MyPlMask := PInt32(pMyPl + gLayout.OffPlMyMask)^;
  pMyProp := gLayout.pObjProp + PtrInt(MyCid) * gLayout.ObjPropStrideCid + PtrInt(MyId) * gLayout.ObjPropStrideId;
  KillMask := PInt32(pMyProp + gLayout.OffPropKMask)^;
  MyMaterial := PInt32(pMyProp + gLayout.OffPropMaterial)^;

  PeaceMode := gLayout.pPeaceMode^;
  MinDistSqr := MinSearchDist * MinSearchDist;
  MinDist := gLayout.cMaxIntFloat;
  MinTrgHnd := 0;

  HoistedReady := False;
  MyRegion := -1;
  GoX := 0; GoY := 0; GoZ := 0; MaxRad := -1;
  bMeleeCell := False;

  for I := 0 to TryNum - 1 do
  begin
    CellDX := CellX + OSWGeometry.FastFloor(1.0 + DScriptRandom * (CellXMax - CellX));
    CellDY := CellY + OSWGeometry.FastFloor(1.0 + DScriptRandom * (CellYMax - CellY));
    if (Cardinal(CellDX) >= Cardinal(gLayout.ScanGridCountX)) or
       (Cardinal(CellDY) >= Cardinal(gLayout.ScanGridCountY)) then
      Continue;

    pGrid := gLayout.pScanGrid + PtrInt(CellDX) * gLayout.ScanGridStrideX + PtrInt(CellDY) * gLayout.ScanGridStrideY;
    PlMask := PInt32(pGrid + gLayout.OffGridPlMask)^;
    bIsEnemy := (EnemyPlMask and PlMask) <> 0;
    if PeaceMode then
    begin
      GridOwner := PInt32(pGrid + gLayout.OffGridOwner)^;
      OwnerOk := (GridOwner < 0) or (GridOwner = MyPl);
    end
    else
      OwnerOk := True;

    if (OwnerOk and bIsEnemy and (ScanMode <> 1)) or ((ScanMode = 1) and (PlMask <> 0)) then
    begin
      TrgHnd := SearchEnemyInCellCore(
        GoHnd, CellDX, CellDY, ScanMode, MyObj, pObj,
        MyPl, MyCid, MyId, EnemyPlMask, MyPlMask, KillMask, MyMaterial,
        World, Topology, HoistedReady, MyRegion, GoX, GoY, GoZ, MaxRad, bMeleeCell);
      if TrgHnd <> 0 then
      begin
        TrgObj := FastResolveObj(TrgHnd);
        if TrgObj <> nil then
        begin
          DX := pX - TrgObj.FPosition.FCoords[0];
          DZ := pZ - TrgObj.FPosition.FCoords[2];
        end
        else
        begin
          DX := pX;
          DZ := pZ;
        end;
        DistSqr := DX * DX + DZ * DZ;
        if (DistSqr > MinDistSqr) and (DistSqr < MinDist) then
        begin
          MinDist := DistSqr;
          MinTrgHnd := TrgHnd;
        end;
      end;
    end;
  end;

  OutResult := MinTrgHnd;
  RecordAccelHit(ACCEL_ID_SEARCH_LONGRANGE, T0);
  Result := 1;
end;

{-------------------------------------------------------------------------------
  4..6: Core Unit Lookups (GetRegion, GetTObj, GetMaxAttackRadius)
-------------------------------------------------------------------------------}

function NativeAccel_GetTObj(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd: LongInt;
  Obj: TXGameObject;
  SMProp: TXStateMachineProperty;
  SM: TXStateMachine;
  P: PByte;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_GET_TOBJ, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_GET_TOBJ, T0); Exit(0); end;
  GoHnd := LongInt(Locals[0]);
  if GoHnd = 0 then
  begin
    OutResult := 0;
    RecordAccelHit(ACCEL_ID_GET_TOBJ, T0);
    Exit(1);
  end;
  Obj := FastResolveObj(GoHnd);
  if Obj = nil then
  begin
    OutResult := 0;
    RecordAccelHit(ACCEL_ID_GET_TOBJ, T0);
    Exit(1);
  end;
  SMProp := Obj.FObjectData.FStateMachine;
  if SMProp = nil then
  begin
    OutResult := 0;
    RecordAccelHit(ACCEL_ID_GET_TOBJ, T0);
    Exit(1);
  end;
  SM := SMProp.FStateMachine;
  if (SM = nil) or (SM.FArgs = nil) then
  begin
    OutResult := 0;
    RecordAccelHit(ACCEL_ID_GET_TOBJ, T0);
    Exit(1);
  end;
  P := PByte(SM.FArgs.GetDataByInd(gLayout.cArgUnitObj));
  if P = nil then
  begin
    OutResult := 0;
    RecordAccelHit(ACCEL_ID_GET_TOBJ, T0);
    Exit(1);
  end;
  if PInt32(P + gLayout.OffObjBaseId)^ <> gLayout.cBaseIdObj then
  begin
    RecordAccelFallback(ACCEL_ID_GET_TOBJ, T0);
    Exit(0);
  end;
  OutResult := Int64(PtrUInt(P));
  RecordAccelHit(ACCEL_ID_GET_TOBJ, T0);
  Result := 1;
end;

function NativeAccel_GetRegion(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd: LongInt;
  Obj: TXGameObject;
  World: TXWorld;
  Topology: TXTopology;
begin
  if gSimDecoupleBlocked then Exit(0);
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if (DMScript = nil) or (DMScript.FProject = nil) or (DMScript.FProject.FMap = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_GET_REGION, T0);
    Exit(0);
  end;
  World := DMScript.FProject.FMap.FWorld;
  if World = nil then begin RecordAccelFallback(ACCEL_ID_GET_REGION, T0); Exit(0); end;
  Topology := World.FTopology;
  if Topology = nil then begin RecordAccelFallback(ACCEL_ID_GET_REGION, T0); Exit(0); end;
  GoHnd := LongInt(Locals[0]);
  Obj := FastResolveObj(GoHnd);
  if Obj = nil then
    OutResult := FastGetRegionAtXZ(World, Topology, 0.0, 0.0)
  else
    OutResult := FastGetRegionAtXZ(World, Topology, Obj.FPosition.FCoords[0], Obj.FPosition.FCoords[2]);
  RecordAccelHit(ACCEL_ID_GET_REGION, T0);
  Result := 1;
end;

function NativeAccel_GetMaxAttackRadius(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd, Pl, Cid, Id: LongInt;
  Obj: TXGameObject;
  pObj: PByte;
  ResF: Single;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_GET_MAX_RAD, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_GET_MAX_RAD, T0); Exit(0); end;
  GoHnd := LongInt(Locals[0]);
  Obj := FastResolveObj(GoHnd);
  pObj := FastGetTObjFromGameObj(Obj);
  if pObj = nil then
  begin
    ResF := -1.0;
    OutResult := Int64(PLongWord(@ResF)^);
    RecordAccelHit(ACCEL_ID_GET_MAX_RAD, T0);
    Exit(1);
  end;
  Pl := PInt32(pObj + gLayout.OffObjPl)^;
  Cid := PInt32(pObj + gLayout.OffObjCid)^;
  Id := PInt32(pObj + gLayout.OffObjId)^;
  ResF := FastGetMaxAttackRadiusFor(Pl, Cid, Id);
  OutResult := Int64(PLongWord(@ResF)^);
  RecordAccelHit(ACCEL_ID_GET_MAX_RAD, T0);
  Result := 1;
end;

{-------------------------------------------------------------------------------
  7..14: SetTagStates, ArgData, Prop/Base, RegionByPos, Grids
-------------------------------------------------------------------------------}

function NativeAccel_SetTagStates(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd, SwitchState, OldState, NewState: LongInt;
  SwitchRes, SwitchExec, SwitchMove, SwitchWep, SwitchAct, SwitchEss, SwitchVis, SwitchEnd: LongInt;
  iResource, iMove, iEssential, iVisual, ResAmt, ResType: LongInt;
  Obj, StoObj: TXGameObject;
  SMProp: TXStateMachineProperty;
  SM: TXStateMachine;
  pObj, pObjProp: PByte;
  IsWater: Boolean;
  RecMgr: TXRecordManager;
  VDir: TAffineVector;
  Angle, MyX, MyZ: Single;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_SET_TAGSTATES, T0); Exit(0); end;
  if gLayout.SetTagStatesModBlocked or gLayout.pProfileDbgNil^ then
  begin
    RecordAccelFallback(ACCEL_ID_SET_TAGSTATES, T0);
    Exit(0);
  end;

  SwitchState := LongInt(Locals[1]);
  if SwitchState = 0 then
  begin
    RecordAccelHit(ACCEL_ID_SET_TAGSTATES, T0);
    Exit(1);
  end;

  GoHnd := LongInt(Locals[0]);
  Obj := FastResolveObj(GoHnd);
  if Obj = nil then
  begin
    gLayout.pUnitTagState^ := SwitchState;
    RecordAccelHit(ACCEL_ID_SET_TAGSTATES, T0);
    Exit(1);
  end;

  SMProp := Obj.FObjectData.FStateMachine;
  if (SMProp = nil) or (SMProp.FStateMachine = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_SET_TAGSTATES, T0);
    Exit(0);
  end;
  SM := SMProp.FStateMachine;
  if not FastEndsWithUnitAix(SM.FFileScript) then
  begin
    RecordAccelFallback(ACCEL_ID_SET_TAGSTATES, T0);
    Exit(0);
  end;

  pObj := FastGetTObjFromGameObj(Obj);
  if pObj = nil then
  begin
    RecordAccelFallback(ACCEL_ID_SET_TAGSTATES, T0);
    Exit(0);
  end;

  pObjProp := FastGetObjPropPtr(pObj);
  IsWater := (pObjProp <> nil) and (PInt32(pObjProp + gLayout.OffPropMedia)^ = gLayout.cMediaWater);

  gLayout.pUnitTagState^ := SwitchState;

  OldState := Obj.FStatesTagDirect;
  NewState := OldState;

  SwitchRes := SwitchState and gLayout.cSTResource;
  if SwitchRes <> 0 then
    NewState := (NewState and (not gLayout.cSTResource)) or SwitchRes;

  SwitchExec := SwitchState and gLayout.cSTExecute;
  if SwitchExec <> 0 then
    NewState := (NewState and (not gLayout.cSTExecute)) or SwitchExec;

  SwitchMove := SwitchState and gLayout.cSTMove;
  if SwitchMove <> 0 then
    NewState := (NewState and (not gLayout.cSTMove)) or SwitchMove;

  SwitchWep := SwitchState and gLayout.cSTWeapon;
  if SwitchWep <> 0 then
    NewState := (NewState and (not gLayout.cSTWeapon)) or SwitchWep;

  SwitchAct := SwitchState and gLayout.cSTAction;
  if SwitchAct <> 0 then
    NewState := (NewState and (not gLayout.cSTAction)) or SwitchAct;

  SwitchEss := SwitchState and gLayout.cSTEssential;
  if SwitchEss <> 0 then
    NewState := (NewState and (not gLayout.cSTEssential)) or SwitchEss;

  SwitchVis := SwitchState and gLayout.cSTVisual;
  if SwitchVis <> 0 then
    NewState := (NewState and (not gLayout.cSTVisual)) or SwitchVis;

  iResource := NewState and gLayout.cSTResource;
  iMove := NewState and gLayout.cSTMove;
  iEssential := NewState and gLayout.cSTEssential;
  iVisual := NewState and gLayout.cSTVisual;

  SwitchEnd := SwitchState and gLayout.cSTSyncEndpoint;
  if (SwitchEnd <> 0) and (DMScript <> nil) and (DMScript.FProject <> nil) then
  begin
    RecMgr := DMScript.FProject.FRecordManager;
    if (RecMgr <> nil) and
       ((Ord(RecMgr.FMode) > gLayout.cLanModeClient) or
        ((Ord(RecMgr.FGameMode) = 2) and (RecMgr.FRecordEnabled or gLayout.pRecordWasCleared^))) then
      NewState := (NewState and (not gLayout.cSTSyncEndpoint)) or SwitchEnd;
  end;

  if SwitchEss = gLayout.cSTEssentialDeath then
  begin
    if IsWater then
      NewState := (NewState and (not gLayout.cSTVisual)) or gLayout.cSTVisualStage0;
    NewState := (NewState xor gLayout.cSTExecuteMove) or gLayout.cSTExecuteNone;
    NewState := (NewState xor gLayout.cSTMoveWalk) or gLayout.cSTMoveIdle;
    NewState := (NewState xor gLayout.cSTMoveTurn) or gLayout.cSTMoveIdle;
  end
  else
  begin
    if (SwitchExec = gLayout.cSTExecuteMove) or
       ((SwitchAct <> 0) and (SwitchAct <> gLayout.cSTActionNone) and (SwitchAct <> gLayout.cSTActionAttack)) then
      PSingleVal(pObj + gLayout.OffObjStandTime)^ := 0.0;

    if SwitchMove = gLayout.cSTMoveTurn then
    begin
      if not FastUnitNeedTurn(Obj, pObjProp) then
        NewState := (NewState and (not gLayout.cSTMove)) or gLayout.cSTMoveIdle;
    end;

    if (SwitchMove <> 0) and (SwitchMove <> gLayout.cSTMoveWalk) then
    begin
      if iMove = gLayout.cSTMoveIdle then
      begin
        VDir := Obj.GetVirtualDirectionTransformed;
        Angle := FastDirAngleToXVector(VDir[0], VDir[2]);
        if Abs(Angle - Obj.GetStateTargetAngle) > Obj.FMoveData.FDirectionCosine then
          Obj.SetStateTargetAngle(Angle);
      end
      else if iMove = gLayout.cSTMoveTurn then
      begin
        StoObj := nil;
        if (Obj.FStateTargetObject <> nil) and (Obj.FStateTargetObject is TXGameObject) then
          StoObj := TXGameObject(Obj.FStateTargetObject);
        if (StoObj <> nil) and ((pObjProp = nil) or (not PBoolByte(pObjProp + gLayout.OffPropBShotDir)^)) then
        begin
          Angle := FastDirAngleToXVector(
            StoObj.FPosition.FCoords[0] - Obj.FPosition.FCoords[0],
            StoObj.FPosition.FCoords[2] - Obj.FPosition.FCoords[2]);
          if Abs(Angle - Obj.GetStateTargetAngle) > Obj.FMoveData.FDirectionCosine then
            Obj.SetStateTargetAngle(Angle);
        end;
      end;
      MyX := Obj.FPosition.FCoords[0];
      MyZ := Obj.FPosition.FCoords[2];
      if (Obj.FStateTargetPosition[0] <> MyX) or (Obj.FStateTargetPosition[2] <> MyZ) then
        Obj.SetStateTargetPosition(AffineVectorMake(MyX, 0.0, MyZ));
      NewState := NewState or gLayout.cSTSyncStp or gLayout.cSTSyncEndpoint;
    end;

    ResAmt := PInt32(pObj + gLayout.OffObjResAmount)^;
    if ResAmt > 0 then
    begin
      ResType := PInt32(pObj + gLayout.OffObjResType)^;
      if ResType = gLayout.cResFood then SwitchRes := gLayout.cSTResourceFood
      else if ResType = gLayout.cResWood then SwitchRes := gLayout.cSTResourceWood
      else if ResType = gLayout.cResStone then SwitchRes := gLayout.cSTResourceStone;
      NewState := (NewState and (not gLayout.cSTResource)) or SwitchRes;
    end
    else if iResource <> gLayout.cSTResourceNone then
      NewState := (NewState and (not gLayout.cSTResource)) or gLayout.cSTResourceNone;
  end;

  if (SwitchAct <> gLayout.cSTActionAttack) and (iVisual = gLayout.cSTVisualStage0) and (not IsWater) then
    NewState := (NewState and (not gLayout.cSTVisual)) or gLayout.cSTVisualNone;

  if (SwitchAct = gLayout.cSTActionAttack) and (iMove <> gLayout.cSTMoveIdle) then
    NewState := (NewState and (not gLayout.cSTAction)) or gLayout.cSTActionNone;

  if (SwitchVis = gLayout.cSTVisualHide) and (iEssential = gLayout.cSTEssentialNone) then
  begin
    RecordAccelFallback(ACCEL_ID_SET_TAGSTATES, T0);
    Exit(0);
  end;

  if NewState <> OldState then
    Obj.SetTagStates(NewState);

  if (SM.FCurrentState = nil) or (not FastIsStateNothing(SM.FCurrentState.FName)) then
    SM.SwitchToState('Nothing');

  RecordAccelHit(ACCEL_ID_SET_TAGSTATES, T0);
  Result := 1;
end;

function NativeAccel_GetObjectArgData(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd, ArgInd: LongInt;
  Obj: TXGameObject;
  SMProp: TXStateMachineProperty;
  SM: TXStateMachine;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_GET_ARGDATA, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_GET_ARGDATA, T0); Exit(0); end;
  GoHnd := LongInt(Locals[0]);
  ArgInd := LongInt(Locals[1]);
  if GoHnd = 0 then
  begin
    OutResult := 0;
    RecordAccelHit(ACCEL_ID_GET_ARGDATA, T0);
    Exit(1);
  end;
  Obj := FastResolveObj(GoHnd);
  if Obj = nil then
  begin
    OutResult := 0;
    RecordAccelHit(ACCEL_ID_GET_ARGDATA, T0);
    Exit(1);
  end;
  SMProp := Obj.FObjectData.FStateMachine;
  if (SMProp = nil) or (SMProp.FStateMachine = nil) or (SMProp.FStateMachine.FArgs = nil) then
  begin
    OutResult := 0;
    RecordAccelHit(ACCEL_ID_GET_ARGDATA, T0);
    Exit(1);
  end;
  SM := SMProp.FStateMachine;
  OutResult := Int64(PtrUInt(SM.FArgs.GetDataByInd(ArgInd)));
  RecordAccelHit(ACCEL_ID_GET_ARGDATA, T0);
  Result := 1;
end;

function NativeAccel_GetObjProp(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd: LongInt;
  Obj: TXGameObject;
  pObj, pProp: PByte;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_GET_OBJPROP, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_GET_OBJPROP, T0); Exit(0); end;
  GoHnd := LongInt(Locals[0]);
  Obj := FastResolveObj(GoHnd);
  pObj := FastGetTObjFromGameObj(Obj);
  if pObj = nil then
  begin
    if (Obj <> nil) and (Obj.FObjectData.FStateMachine <> nil) and
       (Obj.FObjectData.FStateMachine.FStateMachine <> nil) and
       (Obj.FObjectData.FStateMachine.FStateMachine.FArgs <> nil) and
       (Obj.FObjectData.FStateMachine.FStateMachine.FArgs.GetDataByInd(gLayout.cArgUnitObj) <> nil) then
    begin
      RecordAccelFallback(ACCEL_ID_GET_OBJPROP, T0);
      Exit(0);
    end;
    OutResult := 0;
    RecordAccelHit(ACCEL_ID_GET_OBJPROP, T0);
    Exit(1);
  end;
  pProp := FastGetObjPropPtr(pObj);
  if pProp = nil then
  begin
    RecordAccelFallback(ACCEL_ID_GET_OBJPROP, T0);
    Exit(0);
  end;
  OutResult := Int64(PtrUInt(pProp));
  RecordAccelHit(ACCEL_ID_GET_OBJPROP, T0);
  Result := 1;
end;

function NativeAccel_GetObjBase(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd, Pl, Cid, Id: LongInt;
  Obj: TXGameObject;
  pObj, pBase: PByte;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_GET_OBJBASE, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_GET_OBJBASE, T0); Exit(0); end;
  GoHnd := LongInt(Locals[0]);
  Obj := FastResolveObj(GoHnd);
  pObj := FastGetTObjFromGameObj(Obj);
  if pObj = nil then
  begin
    if (Obj <> nil) and (Obj.FObjectData.FStateMachine <> nil) and
       (Obj.FObjectData.FStateMachine.FStateMachine <> nil) and
       (Obj.FObjectData.FStateMachine.FStateMachine.FArgs <> nil) and
       (Obj.FObjectData.FStateMachine.FStateMachine.FArgs.GetDataByInd(gLayout.cArgUnitObj) <> nil) then
    begin
      RecordAccelFallback(ACCEL_ID_GET_OBJBASE, T0);
      Exit(0);
    end;
    OutResult := 0;
    RecordAccelHit(ACCEL_ID_GET_OBJBASE, T0);
    Exit(1);
  end;
  Pl := PInt32(pObj + gLayout.OffObjPl)^;
  Cid := PInt32(pObj + gLayout.OffObjCid)^;
  Id := PInt32(pObj + gLayout.OffObjId)^;
  if (Cardinal(Pl) >= Cardinal(gLayout.MaxPlayerCount)) or
     (Cardinal(Cid) >= Cardinal(gLayout.ObjBaseCountCid)) or
     (Cardinal(Id) >= Cardinal(gLayout.ObjBaseCountId)) then
  begin
    RecordAccelFallback(ACCEL_ID_GET_OBJBASE, T0);
    Exit(0);
  end;
  pBase := gLayout.pPlayer + PtrInt(Pl) * gLayout.PlayerStride + gLayout.OffPlObjBase +
           PtrInt(Cid) * gLayout.ObjBaseStrideCid + PtrInt(Id) * gLayout.ObjBaseStrideId;
  OutResult := Int64(PtrUInt(pBase));
  RecordAccelHit(ACCEL_ID_GET_OBJBASE, T0);
  Result := 1;
end;

function NativeAccel_GetRegionByPos(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  X, Z: Single;
  World: TXWorld;
  Topology: TXTopology;
begin
  if gSimDecoupleBlocked then Exit(0);
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if (DMScript = nil) or (DMScript.FProject = nil) or (DMScript.FProject.FMap = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_GET_REG_POS, T0);
    Exit(0);
  end;
  World := DMScript.FProject.FMap.FWorld;
  if (World = nil) or (World.FTopology = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_GET_REG_POS, T0);
    Exit(0);
  end;
  Topology := World.FTopology;
  X := PSingleVal(@Locals[0])^;
  Z := PSingleVal(@Locals[1])^;
  OutResult := FastGetRegionAtXZ(World, Topology, X, Z);
  RecordAccelHit(ACCEL_ID_GET_REG_POS, T0);
  Result := 1;
end;

function NativeAccel_IdleGridProgress(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd, OldX, OldY, NewX, NewY: LongInt;
  Obj: TXGameObject;
  pObj: PByte;
  StandTime: Single;
  pCell: PInt32;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_IDLE_GRID, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_IDLE_GRID, T0); Exit(0); end;
  if (DMScript = nil) or (DMScript.FProject = nil) or (DMScript.FProject.FMap = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_IDLE_GRID, T0);
    Exit(0);
  end;

  GoHnd := LongInt(Locals[0]);
  Obj := FastResolveObj(GoHnd);
  pObj := FastGetTObjFromGameObj(Obj);
  if pObj = nil then
  begin
    RecordAccelHit(ACCEL_ID_IDLE_GRID, T0);
    Exit(1);
  end;

  StandTime := PSingleVal(pObj + gLayout.OffObjStandTime)^;
  OldX := PInt32(pObj + gLayout.OffObjIdleGridX)^;
  OldY := PInt32(pObj + gLayout.OffObjIdleGridY)^;

  if StandTime <= 3.0 then
  begin
    if (OldX > -1) and (OldY > -1) then
    begin
      if (OldX < gLayout.IdleGridCountX) and (OldY < gLayout.IdleGridCountY) then
      begin
        pCell := PInt32(gLayout.pIdleGrid + PtrInt(OldX) * gLayout.IdleGridStrideX + PtrInt(OldY) * gLayout.IdleGridStrideY);
        Dec(pCell^);
      end;
      PInt32(pObj + gLayout.OffObjIdleGridX)^ := -1;
      PInt32(pObj + gLayout.OffObjIdleGridY)^ := -1;
    end;
    RecordAccelHit(ACCEL_ID_IDLE_GRID, T0);
    Exit(1);
  end;

  NewX := OSWGeometry.FastFloor((Obj.FPosition.FCoords[0] + (DMScript.FProject.FMap.FWidth div 2)) / gLayout.cIdleGridSize);
  NewY := OSWGeometry.FastFloor((Obj.FPosition.FCoords[2] + (DMScript.FProject.FMap.FHeight div 2)) / gLayout.cIdleGridSize);
  if (Cardinal(NewX) < Cardinal(gLayout.IdleGridCountX)) and
     (Cardinal(NewY) < Cardinal(gLayout.IdleGridCountY)) then
  begin
    if (NewX <> OldX) or (NewY <> OldY) or (OldX = -1) or (OldY = -1) then
    begin
      if (OldX > -1) and (OldY > -1) and
         (OldX < gLayout.IdleGridCountX) and (OldY < gLayout.IdleGridCountY) then
      begin
        pCell := PInt32(gLayout.pIdleGrid + PtrInt(OldX) * gLayout.IdleGridStrideX + PtrInt(OldY) * gLayout.IdleGridStrideY);
        Dec(pCell^);
      end;
      pCell := PInt32(gLayout.pIdleGrid + PtrInt(NewX) * gLayout.IdleGridStrideX + PtrInt(NewY) * gLayout.IdleGridStrideY);
      Inc(pCell^);
      PInt32(pObj + gLayout.OffObjIdleGridX)^ := NewX;
      PInt32(pObj + gLayout.OffObjIdleGridY)^ := NewY;
    end;
  end;

  RecordAccelHit(ACCEL_ID_IDLE_GRID, T0);
  Result := 1;
end;

function NativeAccel_TopologyProgress(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd, CurZone: LongInt;
  Obj: TXGameObject;
  pObj, pProp: PByte;
  World: TXWorld;
  Topology: TXTopology;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_TOPO_PROG, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_TOPO_PROG, T0); Exit(0); end;
  if (DMScript = nil) or (DMScript.FProject = nil) or (DMScript.FProject.FMap = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_TOPO_PROG, T0);
    Exit(0);
  end;
  World := DMScript.FProject.FMap.FWorld;
  if (World = nil) or (World.FTopology = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_TOPO_PROG, T0);
    Exit(0);
  end;
  Topology := World.FTopology;

  GoHnd := LongInt(Locals[0]);
  Obj := FastResolveObj(GoHnd);
  pObj := FastGetTObjFromGameObj(Obj);
  if pObj = nil then
  begin
    RecordAccelHit(ACCEL_ID_TOPO_PROG, T0);
    Exit(1);
  end;

  pProp := FastGetObjPropPtr(pObj);
  if pProp = nil then
  begin
    RecordAccelFallback(ACCEL_ID_TOPO_PROG, T0);
    Exit(0);
  end;

  if (not PBoolByte(pProp + gLayout.OffPropBBuilding)^) and
     ((Obj.FStatesTagDirect and gLayout.cSTEssentialBirth) <> 0) and
     (PInt32(pObj + gLayout.OffObjTopZone)^ >= 0) then
  begin
    RecordAccelFallback(ACCEL_ID_TOPO_PROG, T0);
    Exit(0);
  end;

  CurZone := FastGetZoneAtXZ(World, Topology, Obj.FPosition.FCoords[0], Obj.FPosition.FCoords[2]);
  if CurZone = PInt32(pObj + gLayout.OffObjTopZone)^ then
  begin
    RecordAccelHit(ACCEL_ID_TOPO_PROG, T0);
    Exit(1);
  end;

  RecordAccelFallback(ACCEL_ID_TOPO_PROG, T0);
  Result := 0;
end;

function NativeAccel_ScanGridProgress(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  GoHnd, StateTag, GridX, GridY, OldX, OldY: LongInt;
  Obj: TXGameObject;
  pObj, pProp: PByte;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_SCAN_GRID, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_SCAN_GRID, T0); Exit(0); end;
  if (DMScript = nil) or (DMScript.FProject = nil) or (DMScript.FProject.FMap = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_SCAN_GRID, T0);
    Exit(0);
  end;

  GoHnd := LongInt(Locals[0]);
  Obj := FastResolveObj(GoHnd);
  pObj := FastGetTObjFromGameObj(Obj);
  if pObj = nil then
  begin
    RecordAccelHit(ACCEL_ID_SCAN_GRID, T0);
    Exit(1);
  end;

  pProp := FastGetObjPropPtr(pObj);
  if pProp = nil then
  begin
    RecordAccelFallback(ACCEL_ID_SCAN_GRID, T0);
    Exit(0);
  end;

  StateTag := Obj.FStatesTagDirect;
  if (not PBoolByte(pProp + gLayout.OffPropBBuilding)^) and
     (((StateTag and gLayout.cSTEssentialBirth) <> 0) or ((StateTag and gLayout.cSTVisualHide) <> 0)) then
  begin
    RecordAccelFallback(ACCEL_ID_SCAN_GRID, T0);
    Exit(0);
  end;

  GridX := OSWGeometry.FastFloor((Obj.FPosition.FCoords[0] + (DMScript.FProject.FMap.FWidth div 2)) / gLayout.cScanGridSize);
  GridY := OSWGeometry.FastFloor((Obj.FPosition.FCoords[2] + (DMScript.FProject.FMap.FHeight div 2)) / gLayout.cScanGridSize);
  if (Cardinal(GridX) >= Cardinal(gLayout.ScanGridCountX)) or
     (Cardinal(GridY) >= Cardinal(gLayout.ScanGridCountY)) then
  begin
    RecordAccelHit(ACCEL_ID_SCAN_GRID, T0);
    Exit(1);
  end;

  OldX := PInt32(pObj + gLayout.OffObjScanGridX)^;
  OldY := PInt32(pObj + gLayout.OffObjScanGridY)^;
  if (GridX = OldX) and (GridY = OldY) and (OldX <> -1) and (OldY <> -1) then
  begin
    RecordAccelHit(ACCEL_ID_SCAN_GRID, T0);
    Exit(1);
  end;

  RecordAccelFallback(ACCEL_ID_SCAN_GRID, T0);
  Result := 0;
end;

{-------------------------------------------------------------------------------
  15..20: Capture, Protectors, Unit Property Leaf Helpers
-------------------------------------------------------------------------------}

function NativeAccel_TestCapture(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  Obj: TXGameObject;
  pObj, pProp: PByte;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_TEST_CAPTURE, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_TEST_CAPTURE, T0); Exit(0); end;
  Obj := FastResolveObj(LongInt(Locals[0]));
  pObj := FastGetTObjFromGameObj(Obj);
  pProp := FastGetObjPropPtr(pObj);
  if (pObj = nil) or (pProp = nil) then
  begin
    RecordAccelFallback(ACCEL_ID_TEST_CAPTURE, T0);
    Exit(0);
  end;
  OutResult := Ord(FastTestCaptureCore(pObj, pProp));
  RecordAccelHit(ACCEL_ID_TEST_CAPTURE, T0);
  Result := 1;
end;

function NativeAccel_SearchProtectors(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  CellX, CellY, PlMask: LongInt;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_SEARCH_PROT, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_SEARCH_PROT, T0); Exit(0); end;
  CellX := LongInt(Locals[0]);
  CellY := LongInt(Locals[1]);
  PlMask := LongInt(Locals[2]);
  if (Cardinal(CellX) >= Cardinal(gLayout.ScanGridCountX)) or
     (Cardinal(CellY) >= Cardinal(gLayout.ScanGridCountY)) then
  begin
    RecordAccelFallback(ACCEL_ID_SEARCH_PROT, T0);
    Exit(0);
  end;
  OutResult := FastSearchProtectorsCore(CellX, CellY, PlMask);
  RecordAccelHit(ACCEL_ID_SEARCH_PROT, T0);
  Result := 1;
end;

function NativeAccel_IsWaterUnit(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  Obj: TXGameObject;
  pObj, pProp: PByte;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_IS_WATER, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_IS_WATER, T0); Exit(0); end;
  Obj := FastResolveObj(LongInt(Locals[0]));
  pObj := FastGetTObjFromGameObj(Obj);
  pProp := FastGetObjPropPtr(pObj);
  if pProp <> nil then
    OutResult := Ord(PInt32(pProp + gLayout.OffPropMedia)^ = gLayout.cMediaWater)
  else
    OutResult := 0;
  RecordAccelHit(ACCEL_ID_IS_WATER, T0);
  Result := 1;
end;

function NativeAccel_IsBuilding(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  Obj: TXGameObject;
  pObj, pProp: PByte;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_IS_BUILDING, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_IS_BUILDING, T0); Exit(0); end;
  Obj := FastResolveObj(LongInt(Locals[0]));
  pObj := FastGetTObjFromGameObj(Obj);
  pProp := FastGetObjPropPtr(pObj);
  if pProp <> nil then
    OutResult := Ord(PBoolByte(pProp + gLayout.OffPropBBuilding)^)
  else
    OutResult := 0;
  RecordAccelHit(ACCEL_ID_IS_BUILDING, T0);
  Result := 1;
end;

function NativeAccel_IsArtillery(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  Obj: TXGameObject;
  pObj, pProp: PByte;
  Usage: LongInt;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_IS_ARTILLERY, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_IS_ARTILLERY, T0); Exit(0); end;
  Obj := FastResolveObj(LongInt(Locals[0]));
  pObj := FastGetTObjFromGameObj(Obj);
  pProp := FastGetObjPropPtr(pObj);
  if (pProp <> nil) and PBoolByte(pProp + gLayout.OffPropBArtillery)^ then
  begin
    Usage := PInt32(pProp + gLayout.OffPropUsage)^;
    OutResult := Ord((Usage = gLayout.cUsageMortar) or
                     (Usage = gLayout.cUsageSuperMortar) or
                     (Usage = gLayout.cUsageCannon));
  end
  else
    OutResult := 0;
  RecordAccelHit(ACCEL_ID_IS_ARTILLERY, T0);
  Result := 1;
end;

function NativeAccel_GetUsage(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
var
  T0: Int64;
  Obj: TXGameObject;
  pObj, pProp: PByte;
begin
  if gScriptPerfCaptureActive then T0 := ScriptPerfNowTicks else T0 := 0;
  if not EnsureLayout then begin RecordAccelFallback(ACCEL_ID_GET_USAGE, T0); Exit(0); end;
  if gLayout.pProfileDbgNil^ then begin RecordAccelFallback(ACCEL_ID_GET_USAGE, T0); Exit(0); end;
  Obj := FastResolveObj(LongInt(Locals[0]));
  pObj := FastGetTObjFromGameObj(Obj);
  pProp := FastGetObjPropPtr(pObj);
  if pProp <> nil then
    OutResult := PInt32(pProp + gLayout.OffPropUsage)^
  else
    OutResult := gLayout.cUsageNone;
  RecordAccelHit(ACCEL_ID_GET_USAGE, T0);
  Result := 1;
end;

function ResolveEnemySearchAccel(const FuncName: AnsiString;
  ParamCount: Integer; CodePtr: Pointer; CodeLen: Integer): TJITNativeAccelFn;
begin
  Result := nil;
  if (CodePtr = nil) or (CodeLen <= 0) then Exit;
  if AnyModOverridesCoreSearchScripts then Exit;
  if SameText(FuncName, '_unit_SearchEnemyScanCells') and (ParamCount = 9) then
    Result := @NativeAccel_SearchEnemyScanCells
  else if SameText(FuncName, '_unit_SearchEnemyInCell') and (ParamCount = 4) then
    Result := @NativeAccel_SearchEnemyInCell
  else if SameText(FuncName, '_unit_SearchEnemyScanCellsLongRange') and (ParamCount = 9) then
    Result := @NativeAccel_SearchEnemyScanCellsLongRange
  else if SameText(FuncName, '_unit_GetRegion') and (ParamCount = 1) then
    Result := @NativeAccel_GetRegion
  else if SameText(FuncName, '_unit_GetTObj') and (ParamCount = 1) then
    Result := @NativeAccel_GetTObj
  else if SameText(FuncName, '_unit_GetMaxAttackRadius') and (ParamCount = 1) then
    Result := @NativeAccel_GetMaxAttackRadius
  else if SameText(FuncName, '_unit_SetTagStates') and (ParamCount = 2) then
    Result := @NativeAccel_SetTagStates
  else if SameText(FuncName, '_misc_GetObjectArgData') and (ParamCount = 2) then
    Result := @NativeAccel_GetObjectArgData
  else if SameText(FuncName, '_unit_GetObjProp') and (ParamCount = 1) then
    Result := @NativeAccel_GetObjProp
  else if SameText(FuncName, '_unit_GetObjBase') and (ParamCount = 1) then
    Result := @NativeAccel_GetObjBase
  else if SameText(FuncName, '_misc_GetRegionByPos') and (ParamCount = 2) then
    Result := @NativeAccel_GetRegionByPos
  else if SameText(FuncName, '_unit_IdleGridProgress') and (ParamCount = 1) then
    Result := @NativeAccel_IdleGridProgress
  else if SameText(FuncName, '_unit_TopologyProgress') and (ParamCount = 1) then
    Result := @NativeAccel_TopologyProgress
  else if SameText(FuncName, '_unit_ScanGridProgress') and (ParamCount = 1) then
    Result := @NativeAccel_ScanGridProgress
  else if SameText(FuncName, '_unit_TestCapture') and (ParamCount = 1) then
    Result := @NativeAccel_TestCapture
  else if SameText(FuncName, '_unit_SearchProtectors') and (ParamCount = 3) then
    Result := @NativeAccel_SearchProtectors
  else if SameText(FuncName, '_unit_IsWaterUnit') and (ParamCount = 1) then
    Result := @NativeAccel_IsWaterUnit
  else if SameText(FuncName, '_unit_IsBuilding') and (ParamCount = 1) then
    Result := @NativeAccel_IsBuilding
  else if SameText(FuncName, '_unit_IsArtillery') and (ParamCount = 1) then
    Result := @NativeAccel_IsArtillery
  else if SameText(FuncName, '_unit_GetUsage') and (ParamCount = 1) then
    Result := @NativeAccel_GetUsage;
end;

procedure InvalidateEnemySearchAccel;
begin
  FillChar(gLayout, SizeOf(gLayout), 0);
end;

procedure RegisterEnemySearchAccel;
begin
  InvalidateEnemySearchAccel;
  ResetAccelTelemetry;
  gJITNativeAccelResolver := @ResolveEnemySearchAccel;
  gScriptPerfResetExtraProc := @ResetAccelTelemetry;
  gScriptPerfGetExtraReportFn := @FormatAccelTelemetryReport;
end;

initialization
  RegisterEnemySearchAccel;

finalization
  gJITNativeAccelResolver := nil;
  gScriptPerfResetExtraProc := nil;
  gScriptPerfGetExtraReportFn := nil;

{$ENDIF}
{$ENDIF}

end.
