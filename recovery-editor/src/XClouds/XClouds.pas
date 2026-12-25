unit XClouds;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWMisc, OSWSerializer, OSWTexture, OSWScene, XMaterialLibraryInterface, XDateTimeManager,
  XAir, XColorTable;

type
  TXCloudItem = class;
  TXCloudsCollection = class;
  TXCloud = class;
  TXCloudsBlock = class;

  { InstanceSize 68 }
  TXCloudItem = class(TCollectionItem)
  public
    FName: string; // +C
    FLibMaterialName: string; // +10
    FMinHeight: Single; // +14
    FMaxHeight: Single; // +18
    FMinWidth: Single; // +1C
    FMaxWidth: Single; // +20
    FMinWeather: Word; // +24
    FMaxWeather: Word; // +26
    FMinUpHeight: Single; // +28
    FMaxUpHeight: Single; // +2C
    FPriority: Single; // +30
    FSeason: Byte; // +34
    FBillboardFactor: Single; // +38
    FAlphaLerpDistance: Single; // +3C
    FSpeedFactor: Single; // +40
    procedure Assign(Source: TPersistent); override; // @005A5EC0
    constructor Create(Collection: TCollection); override; // @005A5E60
    destructor Destroy; override; // @005A5E98
    procedure PrepareData; // @005A5F5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @005A5FD4
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @005A630C
    property Name: string read FName write FName;
    property LibMaterialName: string read FLibMaterialName write FLibMaterialName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property MinWidth: Single read FMinWidth write FMinWidth;
    property MaxWidth: Single read FMaxWidth write FMaxWidth;
    property MinWeather: Word read FMinWeather write FMinWeather;
    property MaxWeather: Word read FMaxWeather write FMaxWeather;
    property MinUpHeight: Single read FMinUpHeight write FMinUpHeight;
    property MaxUpHeight: Single read FMaxUpHeight write FMaxUpHeight;
    property Priority: Single read FPriority write FPriority;
    property Season: Byte read FSeason write FSeason;
    property BillboardFactor: Single read FBillboardFactor write FBillboardFactor;
    property AlphaLerpDistance: Single read FAlphaLerpDistance write FAlphaLerpDistance;
    property SpeedFactor: Single read FSpeedFactor write FSpeedFactor;
  end;

  { InstanceSize 28 }
  TXCloudsCollection = class(TCollection)
  public
    FFileName: string; // +18
    constructor Create; // @005A6548
    function AddCloudItem: TXCloudItem; // @005A6584
    function GetCloudItem(Index: Integer): TXCloudItem; // @005A659C
    procedure LoadFromFile(const S: string); // @005A65C4
    procedure LoadFromStream(Stream: TStream); // @005A6630
    procedure SaveToFile(const S: string); // @005A6690
    procedure SaveToStream(Stream: TStream); // @005A66E0
    property FileName: string read FFileName;
    property CloudItem[Index: Integer]: TXCloudItem read GetCloudItem; // ?
  end;

  { InstanceSize 196 }
  TXCloud = class(TOSWCustomSceneObject)
  public
    FActive: Boolean; // +A8
    FHDispersion: Single; // +AC
    FBillboardFactor: Single; // +B0
    FAlphaLerpDistance: Single; // +B4
    FSpeedFactor: Single; // +B8
    FWidth: Single; // +BC
    FDepth: Single; // +C0
    constructor Create(AOwner: TComponent); override; // @005A6744
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @005A67C8
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @005A6914
    destructor Destroy; override; // @005A67A0
    procedure PrepareData; // @005A6C38
    procedure SetActive(Value: Boolean); // @005A6CC0
    procedure SetHDispersion(Value: Single); // @005A6CC8
    procedure SetBillboardFactor(Value: Single); // @005A6CD8
    procedure SetAlphaLerpDistance(Value: Single); // @005A6CE8
    procedure SetSpeedFactor(Value: Single); // @005A6CF8
    procedure LoadFromBinStream(Stream: TStream); // @005A6D08
    procedure SaveToBinStream(Stream: TStream); // @005A6EC4
    property Active: Boolean read FActive write SetActive;
    property HDispersion: Single read FHDispersion write SetHDispersion;
    property BillboardFactor: Single read FBillboardFactor write SetBillboardFactor;
    property AlphaLerpDistance: Single read FAlphaLerpDistance write SetAlphaLerpDistance;
    property SpeedFactor: Single read FSpeedFactor write SetSpeedFactor;
    property Depth: Single read FDepth write FDepth;
    property Width: Single read FWidth write FWidth;
  end;

  { InstanceSize 1900 }
  TXCloudsBlock = class(TOSWBaseSceneObject)
  public
    FActive: Boolean; // +A0
    FHorizont: Single; // +A4
    FHeight: Single; // +A8
    FFogDensity: Single; // +AC
    FSpeedFactor: Single; // +B0
    FMaterialLibraryInterface: TXMaterialLibraryInterface; // +B4
    FCloudsCollection: TXCloudsCollection; // +B8
    FAir: TXAir; // +BC
    FDateTimeManager: TXDateTimeManager; // +C0
    FColorTableInterface: TXColorTableInterface; // +C4
    FFileName: string; // +C8
    FRenderedClouds: Integer; // +CC
    FogColor: TVector; // +D0
    FLastCreateTime: Double; // +E0
    FMaterialLibraryFileName: string; // +E8
    CloudLists: array[0..3, 0..99] of array of Word; // +EC
    CloudsCount: array[0..9] of Word; // +72C
    DeltaCreateTime: array[0..9] of Single; // +740
    FReserved768: Integer; // +768
    constructor Create(AOwner: TComponent); override; // @005A701C
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @005A74B8
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @005A7260
    destructor Destroy; override; // @005A70B0
    procedure PrepareData; // @005A70EC
    procedure ApplyCloudsFog(var rci: TRenderContextInfo); // @005A71C4
    procedure UnapplyCloudsFog(var rci: TRenderContextInfo); // @005A7204
    procedure MakeRandomClouds; // @005A7820
    function AddCloud: TXCloud; // @005A7BD0
    procedure UpdateCloudIndices; // @005A7BF0
    procedure LoadFromFile(const AFileName: string); // @005A7EBC
    procedure LoadFromStream(Stream: TStream); // @005A7F28
    procedure SaveToFile(const S: string); // @005A82E8
    procedure SaveToStream(Stream: TStream); // @005A8338
    procedure LoadFromBinStream(Stream: TStream); // @005A85F4
    procedure SaveToBinStream(Stream: TStream); // @005A8764
    procedure SetFrustum(var rci: TRenderContextInfo); // @005A8D80
    property Active: Boolean read FActive write FActive;
    property Horizont: Single read FHorizont write FHorizont;
    property Height: Single read FHeight write FHeight;
    property FogDensity: Single read FFogDensity write FFogDensity;
    property SpeedFactor: Single read FSpeedFactor write FSpeedFactor;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
    property CloudsCollection: TXCloudsCollection read FCloudsCollection;
    property Air: TXAir read FAir write FAir;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write FDateTimeManager;
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface write FColorTableInterface;
    property FileName: string read FFileName;
    property RenderedClouds: Integer read FRenderedClouds;
    property LastCreateTime: Double read FLastCreateTime write FLastCreateTime; // ?
    property MaterialLibraryFileName: string read FMaterialLibraryFileName write FMaterialLibraryFileName; // ?
    property CloudField768: Integer read FReserved768 write FReserved768; // ?
  end;


implementation

uses
  OSWGeometry, OSWApplicationFileIO;


constructor TXCloudItem.Create(Collection: TCollection); {@005A5E60}
begin
end;

destructor TXCloudItem.Destroy; {@005A5E98}
begin
end;

procedure TXCloudItem.Assign(Source: TPersistent); {@005A5EC0}
begin
end;

procedure TXCloudItem.PrepareData; {@005A5F5C}
begin
end;

function TXCloudItem.LoadFromStruct(Node: TOSWParserStruct): Boolean; {@005A5FD4}
begin
end;

function TXCloudItem.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AParserStruct <> nil then
  begin
    AParserStruct.DoAsString(FName, 'name');
    AParserStruct.DoAsString(FLibMaterialName, 'libmaterialname');
    AParserStruct.DoAsSingle(FMinHeight, 'minheight');
    AParserStruct.DoAsSingle(FMaxHeight, 'maxheight');
    AParserStruct.DoAsSingle(FMinWidth, 'minwidth');
    AParserStruct.DoAsSingle(FMaxWidth, 'maxwidth');
    AParserStruct.DoAsWord(FMinWeather, 'minweather');
    AParserStruct.DoAsWord(FMaxWeather, 'maxweather');
    AParserStruct.DoAsSingle(FMinUpHeight, 'minupheight');
    AParserStruct.DoAsSingle(FMaxUpHeight, 'maxupheight');
    AParserStruct.DoAsSingle(FMaxUpHeight, 'maxupheight');
    AParserStruct.DoAsByte(FSeason, 'season');
    AParserStruct.DoAsSingle(FPriority, 'priority');
    AParserStruct.DoAsSingle(FBillboardFactor, 'billboardfactor');
    AParserStruct.DoAsSingle(FAlphaLerpDistance, 'alphalerpdistance');
    AParserStruct.DoAsSingle(FSpeedFactor, 'speedfactor');
    Result := True;
  end;
end;

constructor TXCloudsCollection.Create; {@005A6548}
begin
end;

function TXCloudsCollection.AddCloudItem: TXCloudItem; {@005A6584}
begin
end;

function TXCloudsCollection.GetCloudItem(Index: Integer): TXCloudItem; {@005A659C}
begin
end;

procedure TXCloudsCollection.LoadFromFile(const S: string); {@005A65C4}
begin
end;

procedure TXCloudsCollection.LoadFromStream(Stream: TStream); {@005A6630}
begin
end;

procedure TXCloudsCollection.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXCloudsCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
    CloudItem[I].SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

constructor TXCloud.Create(AOwner: TComponent); {@005A6744}
begin
end;

destructor TXCloud.Destroy; {@005A67A0}
begin
end;

procedure TXCloud.DoProgress(const ProgressTime: TProgressTimes); {@005A67C8}
begin
end;

procedure TXCloud.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@005A6914}
begin
end;

procedure TXCloud.PrepareData; {@005A6C38}
begin
end;

procedure TXCloud.SetActive(Value: Boolean); {@005A6CC0}
begin
end;

procedure TXCloud.SetHDispersion(Value: Single); {@005A6CC8}
begin
end;

procedure TXCloud.SetBillboardFactor(Value: Single); {@005A6CD8}
begin
end;

procedure TXCloud.SetAlphaLerpDistance(Value: Single); {@005A6CE8}
begin
end;

procedure TXCloud.SetSpeedFactor(Value: Single); {@005A6CF8}
begin
end;

procedure TXCloud.LoadFromBinStream(Stream: TStream); {@005A6D08}
begin
end;

procedure TXCloud.SaveToBinStream(Stream: TStream); {@005A6EC4}
begin
end;

constructor TXCloudsBlock.Create(AOwner: TComponent); {@005A701C}
begin
end;

destructor TXCloudsBlock.Destroy; {@005A70B0}
begin
end;

procedure TXCloudsBlock.PrepareData; {@005A70EC}
begin
end;

procedure TXCloudsBlock.ApplyCloudsFog(var rci: TRenderContextInfo); {@005A71C4}
begin
end;

procedure TXCloudsBlock.UnapplyCloudsFog(var rci: TRenderContextInfo); {@005A7204}
begin
end;

procedure TXCloudsBlock.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@005A7260}
begin
end;

procedure TXCloudsBlock.DoProgress(const ProgressTime: TProgressTimes); {@005A74B8}
begin
end;

procedure TXCloudsBlock.MakeRandomClouds; {@005A7820}
begin
end;

function TXCloudsBlock.AddCloud: TXCloud; {@005A7BD0}
begin
end;

procedure TXCloudsBlock.UpdateCloudIndices; {@005A7BF0}
begin
end;

procedure TXCloudsBlock.LoadFromFile(const AFileName: string); {@005A7EBC}
begin
end;

procedure TXCloudsBlock.LoadFromStream(Stream: TStream); {@005A7F28}
begin
end;

procedure TXCloudsBlock.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXCloudsBlock.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Section, Node: TOSWParserStruct;
  I: Integer;
  B: Boolean;
  F: Single;
  S: string;
begin
  Parser := TOSWParserEx.Create;
  Section := Parser.AddSection(nil, '', '', '');
  B := FVisible;
  Section.DoAsBoolean(B, 'visible');
  B := FActive;
  Section.DoAsBoolean(B, 'active');
  F := FHorizont;
  Section.DoAsSingle(F, 'horizont');
  F := FHeight;
  Section.DoAsSingle(F, 'height');
  F := FFogDensity;
  Section.DoAsSingle(F, 'fogdensity');
  F := FSpeedFactor;
  Section.DoAsSingle(F, 'speedfactor');
  Node := Section.AddChild('materiallibraryinterface');
  Node.DoAsString(FMaterialLibraryFileName, 'loadfromfile');
  Node := Section.AddChild('cloudscollection');
  S := FCloudsCollection.FileName;
  Node.DoAsString(S, 'loadfromfile');
  Node := Section.AddChild('cloudscount');
  for I := 0 to 9 do
    Node.DoAsWord(CloudsCount[I], IntToStr(I));
  Node := Section.AddChild('deltacreatetime');
  for I := 0 to 9 do
    Node.DoAsSingle(DeltaCreateTime[I], IntToStr(I));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXCloudsBlock.LoadFromBinStream(Stream: TStream); {@005A85F4}
begin
end;

procedure TXCloudsBlock.SaveToBinStream(Stream: TStream); {@005A8764}
begin
end;

procedure TXCloudsBlock.SetFrustum(var rci: TRenderContextInfo); {@005A8D80}
begin
end;

end.
