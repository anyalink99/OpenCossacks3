unit GB0074B1A8_CL2;
{ XCastleCollection.TXCastleWall: rebuilds the wall's placement grid. When a wall
  constructor is given, the wall's start and finish points are swapped if the game
  object of the wall block (found through the castle player) lies on the other side
  of the start->finish line (sign of the cross product's Y); then the old cells are
  freed and the 2D cell array is laid out along the wall's direction and side vectors. }
interface
uses Classes;
type
  TVector3f = array[0..2] of Single;
  TVector = array[0..3] of Single;

  TXCastleWall = class;

  { XCastleCollection.TXCastleWallCell (VMT 0x749008, size 0x20) }
  TC00748FBC = class(TObject)
  public
    FState: Integer;
    FX: Integer;
    FY: Integer;
    FPosition: TVector3f;
    FWall: TXCastleWall;
  end;

  { OSWScene }
  TOSWBaseSceneObject = class(TComponent)
  public
    function dep_004CA3B8: TVector;      { AbsolutePosition }
  end;

  { XPlayer }
  TXPlayer = class(TObject)
  public
    function dep_0078E3F4(const ACustomName: AnsiString): TOSWBaseSceneObject;  { game object by custom name }
  end;

  { XCastleCollection }
  TXWallBlockCollection = class(TCollection)
  end;
  TXCastleCollection = class(TCollection)
  end;

  { XCastleCollection.TXWallBlockItem (VMT 0x7487D8, size 0x24) }
  TXWallBlockItem = class(TCollectionItem)
  private
    FName: AnsiString;
    FBaseName: AnsiString;
    FChildren: TXWallBlockCollection;
    FOffsetX: Single;
    FOffsetY: Single;
    FOffsetZ: Single;
  end;

  { XCastleCollection.TXMainWallBlockItem (VMT 0x748A38, size 0x6C) }
  TXMainWallBlockItem = class(TXWallBlockItem)
  private
    FPreviousCustomName: AnsiString;
    FNextCustomName: AnsiString;
    FGameObjectCustomName: AnsiString;
  end;

  { XProject / XPlayer }
  TXProject = class(TComponent)
  end;
  TXPlayers = class(TComponent)
  end;

  { _Unit270.TXWallConstructor (VMT 0x744D1C, size 0x80) }
  TXWallConstructor = class(TObject)
  private
    FProject: TXProject;
    FPreviousPosition: TVector3f;
    FPosition: TVector3f;
    FPreviousName: AnsiString;
    FName: AnsiString;
    FPlayers: TXPlayers;
    FTemplates: TXCastleCollection;
    FCastles: TXCastleCollection;
  public
    function dep_00745528(Index: Integer): TXPlayer;   { player of castle Index }
  end;

  { XCastleCollection.TXCastleWall (VMT 0x7490F4, size 0x30) }
  TXCastleWall = class(TObject)
  public
    FCellWidth: Single;
    FCellHeight: Single;
    FCells: array of array of TC00748FBC;
    FBlock: TXMainWallBlockItem;
    FStart: TVector3f;
    FFinish: TVector3f;
    function dep_0074B05C: Integer;     { column count }
    function dep_0074B068: Integer;     { row count }
    function dep_0074B74C: TVector3f;   { direction }
    function dep_0074B764: TVector3f;   { side }
    procedure sub_0074B1A8(AConstructor: TXWallConstructor);
  end;

function dep_004A2504(const A, B: TVector3f): TVector3f;                 { VectorSubtract }
function dep_004A2338(const A, B: TVector3f): TVector3f;                 { VectorAdd }
function dep_004A2A60(const A, B: TVector3f): TVector3f;                 { VectorCrossProduct }
function dep_004A368C(const V: TVector3f; S: Single): TVector3f;         { VectorScale }
procedure dep_004A215C(const V: TVector; var A: TVector3f);              { SetVector }
function dep_004A3910(const A, B: TVector3f): Single;                    { VectorDistance }
function dep_004A698C(S: Single): Integer;                               { Ceil }

implementation

function TOSWBaseSceneObject.dep_004CA3B8: TVector; begin end;
function TXPlayer.dep_0078E3F4(const ACustomName: AnsiString): TOSWBaseSceneObject; begin Result := nil; end;
function TXWallConstructor.dep_00745528(Index: Integer): TXPlayer; begin Result := nil; end;
function TXCastleWall.dep_0074B05C: Integer; begin Result := 0; end;
function TXCastleWall.dep_0074B068: Integer; begin Result := 0; end;
function TXCastleWall.dep_0074B74C: TVector3f; begin end;
function TXCastleWall.dep_0074B764: TVector3f; begin end;
function dep_004A2504(const A, B: TVector3f): TVector3f; begin end;
function dep_004A2338(const A, B: TVector3f): TVector3f; begin end;
function dep_004A2A60(const A, B: TVector3f): TVector3f; begin end;
function dep_004A368C(const V: TVector3f; S: Single): TVector3f; begin end;
procedure dep_004A215C(const V: TVector; var A: TVector3f); begin end;
function dep_004A3910(const A, B: TVector3f): Single; begin Result := 0; end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;

procedure TXCastleWall.sub_0074B1A8(AConstructor: TXWallConstructor);
var
  Len, W, S: Single;
  Dir, Side, Tmp, ObjectPos: TVector3f;
  I, J: Integer;
  Obj: TC00748FBC;             { first the castle's game object, then each new cell }
begin
  if AConstructor <> nil then
  begin
    for I := 0 to AConstructor.FCastles.Count - 1 do
    begin
      Obj := TC00748FBC(AConstructor.dep_00745528(I).dep_0078E3F4(FBlock.FGameObjectCustomName));
      if Obj <> nil then
        Break;
    end;
    if Obj <> nil then
    begin
      dep_004A215C(TOSWBaseSceneObject(Obj).dep_004CA3B8, ObjectPos);
      Tmp := dep_004A2504(FStart, FFinish);
      Tmp[1] := 0;
      S := dep_004A2A60(Tmp, ObjectPos)[1];
      if S < 0 then
      begin
        Tmp := FStart;
        FStart := FFinish;
        FFinish := Tmp;
      end;
    end;
  end;
  for I := dep_0074B05C - 1 downto 0 do
    for J := dep_0074B068 - 1 downto 0 do
      if (I < Length(FCells)) and (J < Length(FCells[I])) then
      begin
        FCells[I][J].Free;
        FCells[I][J] := nil;
      end;
  Dir := dep_0074B74C;
  Len := dep_004A3910(FStart, FFinish);
  Side := dep_0074B764;
  W := FCellHeight * 6;
  SetLength(FCells, dep_004A698C(Len / FCellWidth), dep_004A698C(W / FCellHeight));
  for I := dep_0074B05C - 1 downto 0 do
    for J := dep_0074B068 - 1 downto 0 do
    begin
      Obj := TC00748FBC.Create;
      FCells[I][J] := Obj;
      Obj.FX := I;
      Obj.FY := J;
      Obj.FState := 0;
      FCells[I][J].FPosition := dep_004A2338(FStart,
        dep_004A2504(dep_004A368C(Dir, I * FCellWidth),
          dep_004A368C(Side, J * FCellHeight - dep_0074B068 * FCellHeight / 2)));
      FCells[I][J].FWall := Self;
    end;
end;

end.
