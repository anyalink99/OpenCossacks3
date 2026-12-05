unit XAIRegion;

{ Source revision of XAIRegion (wave 13, ANONM): the AI region's two script notifications in their real unit, so that
  the compile numbers the unit's anonymous types like the native unit. Both are accepted bodies of round 133
  (game-template-bodies-133-20261123): GB007682C4.TX.sub_007682C4 (0x7682C4, 186 B; called by the region's enter
  routine 0x768490) and GB007683A4.TX.sub_007683A4 (0x7683A4, 186 B; called by the leave routine 0x7684C4). Each
  either runs the region's script function (OnInclude 58 / OnDeclude 5C, compiled once into the code object cached
  at 64 / 68) with the arguments (Self, P) in a local `array of Pointer`, or, without ExecuteAsFunc, notifies the
  region and passes the state name to the state machine.

  Native unit (first TypeInfo 0x766458, first routine 0x766C8C, initialization 0x769480): Delphi 7 numbers a unit's
  anonymous types in declaration order; every class declaration takes one number, a typed constant of an anonymous
  managed array type takes one number and emits no TypeInfo record (its finalization passes the element TypeInfo and
  the element count), and the implementation section starts with a number of its own (DCC32 7.0/7.1 oracle, wave 13
  TERRAIN and ANONM labs). Native evidence, in declaration order:
  * the enumeration TXAIRegionScanMode (TypeInfo 0x766458; named, no number);
  * the classes TXAIRegion (.1, VMT 0x7664EC), TXAIRegions (.2, VMT 0x766A04) and TXAIRegionManager (.3, VMT
    0x766AD8) in VMT order;
  * the typed constant of the scan mode names (.4): its two AnsiString literals 'airsmGameObjects' and 'airsmGroups'
    (0x766C64, 0x766C80) lie after TXAIRegionManager's RTTI and before the unit's first routine 0x766C8C, its two
    cells are DATA 0x8FA554..0x8FA55C, the routines 0x766C8C and 0x766CA8 index it, and the unit finalization
    0x769438 finalizes exactly it (FinalizeArray(@0x8FA554, TypeInfo(String), 2)). The oracle places a typed
    constant's literals there for a constant declared after the classes (in the interface after the types or at the
    start of the implementation: identical numbers and bytes); declared before the classes its literals precede
    TXAIRegion's VMT (not native). Identifier not evidenced (descriptive name, owner decision Q-DATA9-1); value, type
    and placement are proved by the compile;
  * the implementation section (.5) and the two notifications' local `array of Pointer` (.6 0x7682A4, .7 0x768384).
  Without the typed constant the oracle numbers the locals .5 and .6.

  TXAIRegion (InstanceSize 0x74; parent TCollectionItem): the fields of its published properties at their RTTI
  offsets (TypeInfo 0x766550: Name 0C, Enabled 10, MinX..MaxY 14..20, MinXIndex..MaxYIndex 24..30, StateMachine 40,
  ScanObjects 44, Interval 48, DeltaTime 4C, ScanPlayer 50, ScanPlayerName 54, OnInclude 58, OnDeclude 5C, OnNotify
  60, ExecuteAsFunc 6C, ScanMode 6D, UseCollision..UseVisible 6E..72); the five fields without RTTI are named by
  their offsets: the two object lists 34/38 and the integer list 3C that the constructor 0x766E0C creates
  (TPersistentObjectList, TPersistentObjectList, TIntegerList) and the two cached code objects 64/68 (filled from
  0x70E9FC by these bodies). Field types without a declarable class keep the nearest declarable one (owner decision
  B2; the native class in the comment); the state machine and the code objects keep round 133's views (companion
  GB007682C4). TXAIRegions and TXAIRegionManager are type stubs (owner decision Q-META6-1 A). Behavior and
  source-edit tests: pending. }

interface

uses
  Classes, OSWMisc, OSWPersistentClasses, GB007682C4;

type
  TXAIRegionScanMode = (airsmGameObjects, airsmGroups);

  TXAIRegion = class(TCollectionItem)
  private
    FName: string;                               { 0C }
    FEnabled: Boolean;                           { 10 }
    FMinX: Single;                               { 14 }
    FMinY: Single;                               { 18 }
    FMaxX: Single;                               { 1C }
    FMaxY: Single;                               { 20 }
    FMinXIndex: Integer;                         { 24 }
    FMinYIndex: Integer;                         { 28 }
    FMaxXIndex: Integer;                         { 2C }
    FMaxYIndex: Integer;                         { 30 }
    F34: TPersistentObjectList;                  { 34 }
    F38: TPersistentObjectList;                  { 38 }
    F3C: TObject;                                { 3C TIntegerList }
    FStateMachine: TF;                           { 40 TXStateMachine }
    FScanObjects: Boolean;                       { 44 }
    FInterval: Integer;                          { 48 }
    FDeltaTime: Single;                          { 4C }
    FScanPlayer: TObject;                        { 50 TXPlayer }
    FScanPlayerName: string;                     { 54 }
    FOnInclude: string;                          { 58 }
    FOnDeclude: string;                          { 5C }
    FOnNotify: string;                           { 60 }
    F64: TR;                                     { 64 OnInclude's code object }
    F68: TR;                                     { 68 OnDeclude's code object }
    FExecuteAsFunc: Boolean;                     { 6C }
    FScanMode: TXAIRegionScanMode;               { 6D }
    FUseCollision: Boolean;                      { 6E }
    FUseScanPlayer: Boolean;                     { 6F }
    FUseInitialized: Boolean;                    { 70 }
    FUsePlayableObj: Boolean;                    { 71 }
    FUseVisible: Boolean;                        { 72 }
    procedure dep_007681BC(P: Pointer);          { notifies the region's state }
  public
    procedure sub_007682C4(P: Pointer);
    procedure sub_007683A4(P: Pointer);
  end;

  TXAIRegions = class(TCollection)
  end;

  TXAIRegionManager = class(TOSWUpdateAbleComponent)
  end;

const
  { the scan mode names (identifier not evidenced; value, type and placement proved by the compile, owner decision
    Q-DATA9-1) }
  ScanModeNames: array[TXAIRegionScanMode] of string = ('airsmGameObjects', 'airsmGroups');

implementation

procedure TXAIRegion.dep_007681BC(P: Pointer); begin end;

procedure TXAIRegion.sub_007682C4(P: Pointer);
var L: array of Pointer;
begin
  if FOnInclude = '' then Exit;
  if FExecuteAsFunc then begin
    if F64 = nil then F64 := dep_00705944.dep_0070E9FC(FOnInclude);
    if F64 = nil then Exit;
    SetLength(L, 2);
    L[0] := Self;
    L[1] := P;
    F64.F14.dep_007059F0(L);
  end else begin
    dep_007681BC(P);
    FStateMachine.dep_008638E0(FOnInclude);
  end;
end;

procedure TXAIRegion.sub_007683A4(P: Pointer);
var L: array of Pointer;
begin
  if FOnDeclude = '' then Exit;
  if FExecuteAsFunc then begin
    if F68 = nil then F68 := dep_00705944.dep_0070E9FC(FOnDeclude);
    if F68 = nil then Exit;
    SetLength(L, 2);
    L[0] := Self;
    L[1] := P;
    F68.F14.dep_007059F0(L);
  end else begin
    dep_007681BC(P);
    FStateMachine.dep_008638E0(FOnDeclude);
  end;
end;

end.
