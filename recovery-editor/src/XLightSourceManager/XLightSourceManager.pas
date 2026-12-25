unit XLightSourceManager;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWScene, OSWVectorTypes;

type
  TXLightSourceManager = class;

  { InstanceSize 32 }
  TXLightSourceManager = class(TObject)
  public
    FScene: TOSWScene; // +4
    FFileName: string; // +8
    FMainIndex: Integer; // +C
    FShadowIndex: Integer; // +10
    FLensFlareIndex: Integer; // +14
    FMoonIndex: Integer; // +18
    FAttached: Boolean; // +1C
    destructor Destroy; override; // @005A9004
    constructor Create(AOwner: TOSWScene); // @005A8FC4
    procedure Delete(Index: Integer);
    function Add: TOSWLightSource; // @005A9050
    function GetMainLight: TOSWLightSource; // @005A9088
    function GetShadowLight: TOSWLightSource; // @005A90C0
    function GetLensFlareLight: TOSWLightSource; // @005A90FC
    function GetMoonLight: TOSWLightSource; // @005A9134
    function Get(Index: Integer): TOSWLightSource; // @005A916C
    function GetByName(const S: string): TOSWLightSource;
    procedure Clear; // @005A91A0
    procedure Defragmentation;
    procedure PrepareData; // @005A91F8
    procedure SetScene(Value: TOSWScene); // @005A91FC
    function GetCount: Integer; // @005A9200
    procedure LoadFromFile(const FileName: string); // @005A923C
    procedure LoadFromStream(Stream: TStream); // @005A92A8
    procedure SaveToFile(const FileName: string);
    procedure SaveToStream(Stream: TStream);
    procedure LoadFromBinFile(const S: string);
    procedure LoadFromBinStream(Stream: TStream); // @005A93BC
    procedure SaveToBinFile(const S: string);
    procedure SaveToBinStream(Stream: TStream); // @005A97A0
    property MainLight: TOSWLightSource read GetMainLight; // ?
    property ShadowLight: TOSWLightSource read GetShadowLight; // ?
    property LensFlareLight: TOSWLightSource read GetLensFlareLight; // ?
    property MoonLight: TOSWLightSource read GetMoonLight; // ?
    property Count: Integer read GetCount; // ?
    property Items[Index: Integer]: TOSWLightSource read Get; default;
    property Attached: Boolean read FAttached write FAttached;
    property FileName: string read FFileName write FFileName;
    property LensFlareIndex: Integer read FLensFlareIndex write FLensFlareIndex;
    property MainIndex: Integer read FMainIndex write FMainIndex;
    property MoonIndex: Integer read FMoonIndex write FMoonIndex;
    property Scene: TOSWScene read FScene write SetScene;
    property ShadowIndex: Integer read FShadowIndex write FShadowIndex;
  end;


implementation

uses
  OSWApplicationFileIO, OSWSerializer;

destructor TXLightSourceManager.Destroy; {@005A9004}
begin
end;

constructor TXLightSourceManager.Create(AOwner: TOSWScene); {@005A8FC4}
begin
end;

procedure TXLightSourceManager.Delete(Index: Integer);
begin
  if Get(Index) <> nil then
    Get(Index).Free;
end;

function TXLightSourceManager.Add: TOSWLightSource; {@005A9050}
begin
end;

function TXLightSourceManager.GetMainLight: TOSWLightSource; {@005A9088}
begin
end;

function TXLightSourceManager.GetShadowLight: TOSWLightSource; {@005A90C0}
begin
end;

function TXLightSourceManager.GetLensFlareLight: TOSWLightSource; {@005A90FC}
begin
end;

function TXLightSourceManager.GetMoonLight: TOSWLightSource; {@005A9134}
begin
end;

function TXLightSourceManager.Get(Index: Integer): TOSWLightSource; {@005A916C}
begin
end;

function TXLightSourceManager.GetByName(const S: string): TOSWLightSource;
begin
end;

procedure TXLightSourceManager.Clear; {@005A91A0}
begin
end;

procedure TXLightSourceManager.Defragmentation;
var
  Count: Integer;
begin
  if FScene <> nil then
  begin
    Count := FScene.Lights.Count;
    FScene.Lights.Pack;
    FScene.Lights.Count := Count;
  end;
end;

procedure TXLightSourceManager.PrepareData; {@005A91F8}
begin
end;

procedure TXLightSourceManager.SetScene(Value: TOSWScene); {@005A91FC}
begin
end;

function TXLightSourceManager.GetCount: Integer; {@005A9200}
begin
end;

procedure TXLightSourceManager.LoadFromFile(const FileName: string); {@005A923C}
begin
end;

procedure TXLightSourceManager.LoadFromStream(Stream: TStream); {@005A92A8}
begin
end;

procedure TXLightSourceManager.SaveToFile(const FileName: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXLightSourceManager.SaveToStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to GetCount - 1 do
    Get(I).SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXLightSourceManager.LoadFromBinFile(const S: string);
begin
end;

procedure TXLightSourceManager.LoadFromBinStream(Stream: TStream); {@005A93BC}
begin
end;

procedure TXLightSourceManager.SaveToBinFile(const S: string);
begin
end;

procedure TXLightSourceManager.SaveToBinStream(Stream: TStream); {@005A97A0}
begin
end;

end.
