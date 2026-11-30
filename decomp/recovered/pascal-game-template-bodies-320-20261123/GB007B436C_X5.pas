unit GB007B436C_X5;
{ XGroup: TXGroup side point of the group front (wave4/G4 draft, class shapes made real) }
interface
uses Classes;
type
  TAffineVector = array[0..2] of Single;
  TVector2f = array[0..1] of Single;

  TXGroup = class;

  { XGameObjectsGrid.TXGameObjectsGrid (VMT 007C03E0, 100 bytes; fields as in the accepted round-257 declaration) }
  TXGameObjectsGrid = class(TObject)
  private
    FMap: Pointer;                                      { 04  TXGridGameObjectMap }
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
    FDefrag: Byte;                                      { 3A  TDefragFlags }
    FMinColumn: Integer;                                { 3C }
    FMaxColumn: Integer;                                { 40 }
    FMaxRow: Integer;                                   { 44 }
    FMinRow: Integer;                                   { 48 }
  end;

  { XGroup.TXGroup (VMT 007AF634, size 0x1B0): fields up to MinY; published properties from its RTTI, the rest from
    Create 0x7B1608 and Assign 0x7B1B1C }
  TXGroup = class(TCollectionItem)
  private
    FName: string;                                      { 0C  Name }
    FGameObjects: TObject;                              { 10  TXGameObjectList }
    FGameObjectsGrid: TXGameObjectsGrid;                { 14  GameObjectsGrid }
    FStateMachine: TObject;                             { 18  StateMachine (TXStateMachine) }
    FPriority: Integer;                                 { 1C  priority }
    FInterval: Integer;                                 { 20  Interval }
    F24: Integer;                                       { 24  UNRESOLVED: neither set by Create nor copied by Assign }
    FDeltaTime: Double;                                 { 28  DeltaTime }
    FEnabled: Boolean;                                  { 30  Enabled }
    FStateTargetObject: TObject;                        { 34  StateTargetObject }
    FStateTargetPosition: TObject;                      { 38  StateTargetPosition (TOSWCoordinates) }
    FTagControl: Integer;                               { 3C  TagControl }
    F40, F44: Single;                                   { 40, 44  copied by Assign next to MinX/MinY (names unknown) }
    FPosition: TAffineVector;                           { 48 }
    FDirection: TAffineVector;                          { 54 }
    FNearestPoint: Boolean;                             { 60  NearestPoint }
    FDesignTime: Boolean;                               { 61  DesignTime }
    F64: TAffineVector;                                 { 64  (0, 0, 0) in Create }
    FDefaultDirection: TAffineVector;                   { 70  (0, 0, 1) in Create }
    F7C: TAffineVector;                                 { 7C  (0, 0, 1) in Create }
    FMinX: Single;                                      { 88  MinX }
    FMinY: Single;                                      { 8C  MinY }
  public
    function RightSidePoint: TAffineVector;
  end;

function dep_004A3308(const V: TAffineVector): TAffineVector;              { VectorNormalize }
function dep_004A3C30(const V: TAffineVector; Alpha: Single): TAffineVector; { rotation of V about the up axis }
function dep_004A368C(const V: TAffineVector; Factor: Single): TAffineVector; { VectorScale }
function dep_004A2338(const V1, V2: TAffineVector): TAffineVector;          { VectorAdd }

implementation

function dep_004A3308(const V: TAffineVector): TAffineVector; begin end;
function dep_004A3C30(const V: TAffineVector; Alpha: Single): TAffineVector; begin end;
function dep_004A368C(const V: TAffineVector; Factor: Single): TAffineVector; begin end;
function dep_004A2338(const V1, V2: TAffineVector): TAffineVector; begin end;

{ the point on the right side of the group front: the position moved along the right-hand normal of the
  direction by half the column span times MinX }
function TXGroup.RightSidePoint: TAffineVector;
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
  Result := dep_004A2338(FPosition, dep_004A368C(Right, Half[0] * FMinX));
end;

end.
