  TRaceView=class
    Gap04:array[0..11]of Byte;
    Name:AnsiString;
  end;
  TPlayerView=class
    Gap04:Cardinal;
    Race:TRaceView;
    function FindObject(const Value:AnsiString):TObject;
  end;
  TPlayersView=class
    function Find(const Value:AnsiString):TPlayerView;
  end;
  TSceneNamesView=class
    Gap04:array[0..$e3]of Byte;
    PresetFile, VariationFile:AnsiString;
  end;
  TGraphProjectView=class
    Gap04:array[0..$4b]of Byte;
    Scene:TSceneNamesView;
    Gap54:array[0..11]of Byte;
    Players:TPlayersView;
  end;
  TWallListView=class
    Unknown04:Cardinal;
    Data:Pointer;
    Count:Integer;
    function Item(Index:Integer):TXCastleWall;
    function Add(Item:TXCastleWall):Integer;
    procedure V00; virtual; abstract;
    procedure V04; virtual; abstract;
    procedure V08; virtual; abstract;
    procedure V0C; virtual; abstract;
    procedure V10; virtual; abstract;
    procedure V14; virtual; abstract;
    procedure V18; virtual; abstract;
    procedure V1C; virtual; abstract;
    procedure V20; virtual; abstract;
    procedure V24; virtual; abstract;
    procedure V28; virtual; abstract;
    procedure V2C; virtual; abstract;
    procedure V30; virtual; abstract;
    procedure V34; virtual; abstract;
    procedure V38; virtual; abstract;
    procedure V3C; virtual; abstract;
    procedure V40; virtual; abstract;
    procedure V44; virtual; abstract;
    procedure V48; virtual; abstract;
    procedure Clean; virtual; abstract;
  end;
  TXWallConstructor=class
    Project:TGraphProjectView;
    Gap08:array[0..23]of Byte;
    Name20, Name24:AnsiString;
    Players:TPlayersView;
    Presets, Castles:TXCastleCollection;
    CurrentCastle:TXCastleItem;
    CurrentBlock, Previous, Next, Extra44, Extra48, Extra4C, Extra50:TXMainWallBlockItem;
    Flag54:Boolean; Pad55:array[0..2]of Byte;
    Value58:Single; Vector5C:TWallVector;
    Flag68,Flag69,Flag6A:Boolean; Pad6B:Byte;
    Value6C:Single; Flag70:Boolean; Pad71:array[0..2]of Byte;
    Value74:Single; Flag78:Boolean; Pad79:array[0..2]of Byte;
    Walls:TWallListView;
    function PresetCastle:TXCastleItem;
    procedure BeforeSave;
    procedure WriteToStream(Stream:TStream);
    procedure RestoreReferences;
    procedure ReadFromStream(Stream:TStream);
    procedure BeforeLoad;
    function FindBlock(Value:AnsiString):TXMainWallBlockItem;
    procedure PrepareVariations;
    function Player(Index:Integer):TPlayerView;
  end;
  TGraphFixtureHook=function(const Name:AnsiString; Instance:TObject; A:Integer):Integer;
var GraphFixtureHook:TGraphFixtureHook;
function GraphCall(const Name:AnsiString;Instance:TObject;A:Integer=0):Integer;
procedure ReadGraphInt(Stream:TStream;var Value:Integer);
function ReadGraphCount(Stream:TStream):Integer;
procedure WriteGraphCount(Stream:TStream;Value:Integer);
