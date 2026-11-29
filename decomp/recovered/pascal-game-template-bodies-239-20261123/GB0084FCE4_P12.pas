unit GB0084FCE4_P12;
//VA 0084FCE4
//SYM TXCliffBlockSet.Init
//NOTE hand-written Pascal: XCliff TXCliffBlockSet initialisation called by its constructor: for each of the 113 block kinds it sizes the block and client-list arrays from the default counts and creates the cliff blocks (static constructor through the VMT-76 slot variable, added to the owner, named from the kind name table) and their TLists, then resets the set's state

interface

uses Classes;

type
  TProgressTimes = record
    deltaTime, newTime: Double;
  end;

  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual;
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure NotifyChange(Sender: TObject); virtual;
  end;

  { OSWScene.TOSWBaseSceneObject (VMT 004C659C, size A0): virtual slots 14..28 at their native VAs, slot 29 adds a child }
  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FFields30: array[$30..$9F] of Byte;
  public
    procedure dep_004CC3A4; virtual;
    procedure dep_004CC3B0; virtual;
    procedure dep_004C99A8; virtual;
    procedure dep_004CAB0C; virtual;
    procedure dep_004C99EC; virtual;
    procedure dep_004C9928; virtual;
    procedure dep_004CA590; virtual;
    procedure dep_004CA690; virtual;
    procedure dep_004CA6AC; virtual;
    procedure dep_004CA740; virtual;
    procedure dep_004CA884; virtual;
    procedure dep_004CA8F4; virtual;
    procedure dep_004CA980; virtual;
    procedure dep_004C9EE4; virtual;
    procedure dep_004C9F04; virtual;
    procedure dep_004C9E8C(AChild: TOSWBaseSceneObject); virtual;
  end;

  { XCliff.TXCliffBlock (VMT 0084E308, size 10C): fields and published properties from its RTTI }
  TXCliffBlock = class(TOSWBaseSceneObject)
  private
    FLoaded: Boolean;
    FMesh: TComponent;
    FFieldsA8: array[$A8..$E7] of Byte;
    FLibMatName: string;
    FMaterialLibrary: TComponent;
    FIDString: string;
    FFieldF4: Integer;
    FPath: string;
    FCountOfClients: Integer;
    FFields100: array[$100..$10B] of Byte;
    procedure dep_0084F628(const Value: string);
    procedure dep_0084F710(const Value: string);
    procedure dep_0084F740(const Value: TComponent);
    function dep_0084F774: Single;
  public
    constructor dep_0084F2C4(AOwner: TOSWBaseSceneObject);
  published
    property Mesh: TComponent read FMesh;
    property LibMatName: string read FLibMatName write dep_0084F710;
    property MaterialLibrary: TComponent read FMaterialLibrary write dep_0084F740;
    property IDString: string read FIDString write FIDString;
    property Loaded: Boolean read FLoaded write FLoaded;
    property Path: string read FPath write dep_0084F628;
    property Height: Single read dep_0084F774;
    property CountOfClients: Integer read FCountOfClients write FCountOfClients;
  end;

  TXCliffBlockClass = class of TXCliffBlock;
  TListClass = class of TList;

  TXCliffBlockSet = class(TObject)
  private
    FName: string;
    FBlocks: array[0..112] of array of TXCliffBlock;
    FClients: array[0..112] of array of TList;
    FFileName: string;
    FFields394: array[$394..$3AB] of Byte;
    FModified: Boolean;
    FOwner: TOSWBaseSceneObject;
    FField3B4: Boolean;
    FSelected: Integer;
    FHighlighted: Integer;
    FMarginX: Integer;
    FMarginY: Integer;
    FMarginZ: Integer;
    FCounts: array[0..112] of Byte;
  public
    procedure Init;
  end;

var
  dep_0084E2BC: TXCliffBlockClass;
  dep_00422354: TListClass;
  dep_008FA8C4: array[0..112] of string[5];

implementation

procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
procedure TOSWBaseSceneObject.dep_004CC3A4; begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TOSWBaseSceneObject.dep_004C9928; begin end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
procedure TOSWBaseSceneObject.dep_004CA8F4; begin end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C(AChild: TOSWBaseSceneObject); begin end;
procedure TXCliffBlock.dep_0084F628(const Value: string); begin end;
procedure TXCliffBlock.dep_0084F710(const Value: string); begin end;
procedure TXCliffBlock.dep_0084F740(const Value: TComponent); begin end;
function TXCliffBlock.dep_0084F774: Single; begin Result := 0; end;
constructor TXCliffBlock.dep_0084F2C4(AOwner: TOSWBaseSceneObject); begin end;

procedure TXCliffBlockSet.Init;
var
  I, J: Integer;
begin
  for I := 0 to 112 do
  begin
    SetLength(FBlocks[I], FCounts[I]);
    SetLength(FClients[I], FCounts[I]);
    for J := 0 to FCounts[I] - 1 do
    begin
      FBlocks[I][J] := dep_0084E2BC.dep_0084F2C4(FOwner);
      FOwner.dep_004C9E8C(FBlocks[I][J]);
      FBlocks[I][J].FIDString := dep_008FA8C4[I];
      FClients[I][J] := dep_00422354.Create;
    end;
  end;
  FSelected := 0;
  FHighlighted := 0;
  FFileName := '';
  FModified := False;
  FName := '';
end;

end.
