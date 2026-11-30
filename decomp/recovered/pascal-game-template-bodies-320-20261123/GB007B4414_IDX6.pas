unit GB007B4414_IDX6;

{ XGroup.TXGroup: the centre point of the last column of the formation (script GroupGetCenterLastColByHandle):
  the group position moved sideways, perpendicular to its direction (left-hand normal), by half the column span
  of its game-objects grid times the unit spacing MinX. The half span is kept in a 2-component vector of which
  only the first (column) component is used here (the 4-byte slot at [esp+4]), as in the twin 007B436C. }

interface

uses
  Classes;

type
  TAffineVector = array[0..2] of Single;
  TVector2f = array[0..1] of Single;

  TXGameObject = class(TObject);                        { XGameObject (type reference) }
  TXStateMachine = class(TObject);                      { _Unit333 (type reference) }
  TOSWCoordinates = class(TObject);                     { OSWMisc (type reference) }
  TPersistentObjectList = class(TObject);               { OSWPersistentClasses (type reference) }

  TXGroup = class;

  { XGameObjectsGrid.TXGameObjectsGrid (VMT 007C03E0, 100 bytes), as accepted in round 257 }
  TXGridGameObjectMap = array of array of TXGameObject;
  TDefragFlag = (dfVerticalHole, dfVerticalBalance, dfHorizontalHole, dfHorizontalBalance);
  TDefragFlags = set of TDefragFlag;

  TXGameObjectsGrid = class(TObject)
  private
    FMap: TXGridGameObjectMap;                          { 04 }
    FDirty: Boolean;                                    { 08 }
    FForceUpdate: Boolean;                              { 09 }
    FCount: Integer;                                    { 0C }
    FColumns: Integer;                                  { 10 }
    FColumnBound: Integer;                              { 14 }
    FRows: Integer;                                     { 18 }
    FRequestedMode: Byte;                               { 1C }
    FLayoutMode: Byte;                                  { 1D }
    FOwner: TXGroup;                                    { 20 }
    F24: Integer;
    FOnChange: TNotifyEvent;                            { 28 }
    F30: Integer;
    F34: Integer;
    F38: Boolean;
    FSortByPriority: Boolean;                           { 39 }
    FDefrag: TDefragFlags;                              { 3A }
    FMinColumn: Integer;                                { 3C }
    FMaxColumn: Integer;                                { 40 }
    FMaxRow: Integer;                                   { 44 }
    FMinRow: Integer;                                   { 48 }
  end;

  { XGroup.TXGroup (VMT 007AF634, 0x1B0 bytes, a TCollectionItem): the fields up to MinY, offsets from the RTTI
    (published Name 0C, GameObjectsGrid 14, StateMachine 18, priority 1C, Interval 20, DeltaTime 28, Enabled 30,
    StateTargetObject 34, StateTargetPosition 38, TagControl 3C, NearestPoint 60, DesignTime 61, MinX 88,
    MinY 8C) and from the constructor 007B1608 (game objects list 10, position 48 := 0, vectors 64 := (0,0,0),
    70 := (0,0,1) (default direction), 7C := (0,0,1)); 40 and 44 are copied by Assign 007B1B1C and streamed
    as 4 bytes each next to MinX/MinY. }
  TXGroup = class(TCollectionItem)
  private
    FName: string;                                      { 0C }
    FGameObjects: TPersistentObjectList;                { 10 }
    FGameObjectsGrid: TXGameObjectsGrid;                { 14 }
    FStateMachine: TXStateMachine;                      { 18 }
    FPriority: Integer;                                 { 1C }
    FInterval: Integer;                                 { 20 }
    FDeltaTime: Double;                                 { 28 }
    FEnabled: Boolean;                                  { 30 }
    FStateTargetObject: TObject;                        { 34 }
    FStateTargetPosition: TOSWCoordinates;              { 38 }
    FTagControl: Integer;                               { 3C }
    F40: Integer;                                       { 40 }
    F44: Integer;                                       { 44 }
    FPosition: TAffineVector;                           { 48 }
    FDirection: TAffineVector;                          { 54 }
    FNearestPoint: Boolean;                             { 60 }
    FDesignTime: Boolean;                               { 61 }
    F64: TAffineVector;                                 { 64 }
    FDefaultDirection: TAffineVector;                   { 70 }
    F7C: TAffineVector;                                 { 7C }
    FMinX: Single;                                      { 88 }
    FMinY: Single;                                      { 8C }
  public
    function GetCenterLastCol: TAffineVector;
  end;

function dep_004A3308(const V: TAffineVector): TAffineVector;                 { VectorNormalize }
function dep_004A3C30(const V: TAffineVector; Alpha: Single): TAffineVector;  { VectorRotateAroundY }
function dep_004A368C(const V: TAffineVector; Factor: Single): TAffineVector; { VectorScale }
function dep_004A2338(const V1, V2: TAffineVector): TAffineVector;           { VectorAdd }

implementation

function dep_004A3308(const V: TAffineVector): TAffineVector; begin end;
function dep_004A3C30(const V: TAffineVector; Alpha: Single): TAffineVector; begin end;
function dep_004A368C(const V: TAffineVector; Factor: Single): TAffineVector; begin end;
function dep_004A2338(const V1, V2: TAffineVector): TAffineVector; begin end;

function TXGroup.GetCenterLastCol: TAffineVector;
var
  MaxColumn, MinColumn: Integer;
  Half: TVector2f;
  Left, Right, Dir: TAffineVector;
begin
  MinColumn := FGameObjectsGrid.FMinColumn;
  MaxColumn := FGameObjectsGrid.FMaxColumn;
  Half[0] := (MinColumn + MaxColumn) / 2;
  Dir := dep_004A3308(FDirection);
  Left := dep_004A3308(dep_004A3C30(Dir, Pi / 2));
  Right := dep_004A3308(dep_004A3C30(Dir, -Pi / 2));
  Result := dep_004A2338(FPosition, dep_004A368C(Left, Half[0] * FMinX));
end;

end.
