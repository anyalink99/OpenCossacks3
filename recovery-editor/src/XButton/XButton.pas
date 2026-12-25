unit XButton;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWSerializer, OSWTexture, OSWScene, OSWGui, XMaterialLibraryInterface;

type
  TXButtonVisibleProperties = class;
  TXButton = class;
  TXButtonItem = class;
  TXButtonCollection = class;
  TXButtonStyle = (bsButton, bsCheckbox, bsUser);

  { InstanceSize 52 }
  TXButtonVisibleProperties = class(TObject)
  public
    FButton: TXButton; // +4
    FTextureName: string; // +8
    FXOffset: Integer; // +C
    FYOffset: Integer; // +10
    FTextYOffset: Integer; // +14
    FTextXOffset: Integer; // +18
    FCursorIndex: Integer; // +1C
    FMaterial: TOSWLibMaterial; // +20
    TextColor: TVector; // +24
    destructor Destroy; override; // @0059249C
    constructor Create(AOwner: TXButton); // @00592460
    procedure Assign(Src: TXButtonVisibleProperties); // @005924C4
    procedure LoadFromBinStream(Stream: TStream); // @0059250C
    procedure SaveToBinStream(Stream: TStream); // @005925C0
    procedure Apply; // @00592634
    procedure Prepare; // @005926A8
    procedure PrepareLoad; // @005926E8
    procedure SetTextureName(const Value: string); // @00592730
    procedure LoadFromStruct(Node: TOSWParserStruct; Reset: Boolean); // @00592748
    procedure SaveToStruct(Node: TOSWParserStruct); // @005928C0
    property Button: TXButton read FButton write FButton; // ?
    property CursorIndex: Integer read FCursorIndex write FCursorIndex; // ?
    property Material: TOSWLibMaterial read FMaterial write FMaterial; // ?
    property TextureName: string read FTextureName write SetTextureName;
    property TextXOffset: Integer read FTextXOffset write FTextXOffset; // ?
    property TextYOffset: Integer read FTextYOffset write FTextYOffset; // ?
    property XOffset: Integer read FXOffset write FXOffset; // ?
    property YOffset: Integer read FYOffset write FYOffset; // ?
  end;

  { InstanceSize 680 }
  TXButton = class(TOSWImageGuiControl)
  public
    FDownProperty: TXButtonVisibleProperties; // +268
    FCheckOnProperty: TXButtonVisibleProperties; // +26C
    FUpProperty: TXButtonVisibleProperties; // +270
    FDisableProperty: TXButtonVisibleProperties; // +274
    FHoverProperty: TXButtonVisibleProperties; // +278
    FCurrentProperty: TXButtonVisibleProperties; // +27C
    FPendingProperty: TXButtonVisibleProperties; // +280
    FEnable: Boolean; // +284
    FOnButtonDown: TNotifyEvent; // +288
    FOnButtonUp: TNotifyEvent; // +290
    FOnButtonClick: TNotifyEvent; // +298
    FMouseTarget: TOSWBaseGuiControl; // +2A0
    FHoverEnabled: Boolean; // +2A4
    FButtonStyle: TXButtonStyle; // +2A5
    FChecked: Boolean; // +2A6
    constructor Create(AOwner: TComponent); override; // @005929BC
    destructor Destroy; override; // @00592AB0
    procedure Assign(Source: TPersistent); override; // @00592B18
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @00592BF8
    procedure InternalRender(var rci: TRenderContextInfo); override; // @00592CC0
    procedure SetEnable(Value: Boolean); virtual; // @00592CF4
    procedure LoadFromBinStream(Stream: TStream); override; // @00592D34
    procedure SaveToBinStream(Stream: TStream); override; // @00592DDC
    procedure InternalMouseDown(Shift: TShiftState; Button: TMouseButton; Index, Index2: Integer); override; // @00593654
    procedure InternalMouseUp(Shift: TShiftState; Button: TMouseButton; Index, Index2: Integer); override; // @005936E4
    procedure LoadFromStruct(Data: TOSWParserStruct; Reset: Boolean); override; // @005937CC
    procedure SaveToStruct(Data: TOSWParserStruct); override; // @005939E4
    procedure PrepareLoad; override; // @00593B6C
    function GetLayerByIndex(Index: Integer): TXButton;
    function GetLayersCount: Integer;
    procedure OnAddLayer(AButton: TXButton); // @00593BB0
    procedure SetCurrentProperty(State: TXButtonVisibleProperties); // @00593C40
    property ButtonStyle: TXButtonStyle read FButtonStyle write FButtonStyle;
    property Checked: Boolean read FChecked write FChecked;
    property CheckOnProperty: TXButtonVisibleProperties read FCheckOnProperty write FCheckOnProperty; // ?
    property CurrentProperty: TXButtonVisibleProperties read FCurrentProperty write SetCurrentProperty;
    property DisableProperty: TXButtonVisibleProperties read FDisableProperty write FDisableProperty; // ?
    property DownProperty: TXButtonVisibleProperties read FDownProperty write FDownProperty; // ?
    property Enable: Boolean read FEnable write SetEnable;
    property HoverEnabled: Boolean read FHoverEnabled write FHoverEnabled;
    property HoverProperty: TXButtonVisibleProperties read FHoverProperty write FHoverProperty; // ?
    property MouseTarget: TOSWBaseGuiControl read FMouseTarget write FMouseTarget; // ?
    property OnButtonClick: TNotifyEvent read FOnButtonClick write FOnButtonClick;
    property OnButtonDown: TNotifyEvent read FOnButtonDown write FOnButtonDown;
    property OnButtonUp: TNotifyEvent read FOnButtonUp write FOnButtonUp;
    property PendingProperty: TXButtonVisibleProperties read FPendingProperty write FPendingProperty; // ?
    property UpProperty: TXButtonVisibleProperties read FUpProperty write FUpProperty; // ?
  end;

  { InstanceSize 20 }
  TXButtonItem = class(TCollectionItem)
  public
    Fbutton: TXButton; // +C
    FName: string; // +10
    constructor Create(Collection: TCollection); override; // @00592E84
    destructor Destroy; override; // @00592EF0
    procedure Assign(Source: TPersistent); override; // @00592F20
    procedure LoadFromStruct(Struct: TOSWParserStruct); // @00592F54
    procedure SaveToStruct(Node: TOSWParserStruct);
    property Name: string read FName write FName;
    property button: TXButton read Fbutton write Fbutton;
  end;

  { InstanceSize 40 }
  TXButtonCollection = class(TCollection)
  public
    FFileName: string; // +18
    FMaterialLibraryInterface: TXMaterialLibraryInterface; // +1C
    FOnSetupElement: TNotifyEvent; // +20
    constructor Create; // @00593064
    destructor Destroy; override; // @005930B8
    function AddButtonItem: TXButtonItem; // @00593120
    procedure DeleteButtonItem(Index: Word);
    function GetButtonItem(Index: Integer): TXButtonItem; // @005931D8
    function GetButtonByName(AName: string): TXButton; // @00593200
    function GetButtonByIndex(Index: Integer): TXButton;
    function AddNewButton(Parent: TOSWBaseSceneObject; StyleName: string): TXButton; // @005932BC
    procedure SetupElement(Control: TOSWBaseGuiControl; Index: Integer); overload; // @0059332C
    procedure SetupElement(Control: TOSWBaseGuiControl; const StyleName: string); overload; // @005933A4
    procedure LoadFromFile(const FileName: string); // @00593470
    procedure LoadFromStream(Stream: TStream); // @005934D0
    procedure SaveToFile(const FileName: string);
    procedure SaveToStream(Stream: TStream);
    procedure Exchange(Index1, Index2: Cardinal);
    property FileName: string read FFileName write FFileName;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
    property OnSetupElement: TNotifyEvent read FOnSetupElement write FOnSetupElement;
    property ButtonItem[Index: Integer]: TXButtonItem read GetButtonItem; // ?
    property ButtonByName[AName: string]: TXButton read GetButtonByName; // ?
  end;

var
  ctXButtonStyle: array[TXButtonStyle] of string; // @00A2B1E0

function StringToButtonStyle(const S: string): TXButtonStyle; // @0059242C
function ButtonStyleToString(AButtonStyle: TXButtonStyle): string; // @00592444

implementation

uses
  OSWApplicationFileIO;

destructor TXButtonVisibleProperties.Destroy; {@0059249C}
begin
end;

constructor TXButtonVisibleProperties.Create(AOwner: TXButton); {@00592460}
begin
end;

procedure TXButtonVisibleProperties.Assign(Src: TXButtonVisibleProperties); {@005924C4}
begin
end;

procedure TXButtonVisibleProperties.LoadFromBinStream(Stream: TStream); {@0059250C}
begin
end;

procedure TXButtonVisibleProperties.SaveToBinStream(Stream: TStream); {@005925C0}
begin
end;

procedure TXButtonVisibleProperties.Apply; {@00592634}
begin
end;

procedure TXButtonVisibleProperties.Prepare; {@005926A8}
begin
end;

procedure TXButtonVisibleProperties.PrepareLoad; {@005926E8}
begin
end;

procedure TXButtonVisibleProperties.SetTextureName(const Value: string); {@00592730}
begin
end;

procedure TXButtonVisibleProperties.LoadFromStruct(Node: TOSWParserStruct; Reset: Boolean); {@00592748}
begin
end;

procedure TXButtonVisibleProperties.SaveToStruct(Node: TOSWParserStruct); {@005928C0}
begin
end;

constructor TXButton.Create(AOwner: TComponent); {@005929BC}
begin
end;

destructor TXButton.Destroy; {@00592AB0}
begin
end;

procedure TXButton.Assign(Source: TPersistent); {@00592B18}
begin
end;

procedure TXButton.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@00592BF8}
begin
end;

procedure TXButton.InternalRender(var rci: TRenderContextInfo); {@00592CC0}
begin
end;

procedure TXButton.SetEnable(Value: Boolean); {@00592CF4}
begin
end;

procedure TXButton.LoadFromBinStream(Stream: TStream); {@00592D34}
begin
end;

procedure TXButton.SaveToBinStream(Stream: TStream); {@00592DDC}
begin
end;

procedure TXButton.InternalMouseDown(Shift: TShiftState; Button: TMouseButton; Index, Index2: Integer); {@00593654}
begin
end;

procedure TXButton.InternalMouseUp(Shift: TShiftState; Button: TMouseButton; Index, Index2: Integer); {@005936E4}
begin
end;

procedure TXButton.LoadFromStruct(Data: TOSWParserStruct; Reset: Boolean); {@005937CC}
begin
end;

procedure TXButton.SaveToStruct(Data: TOSWParserStruct); {@005939E4}
begin
end;

procedure TXButton.PrepareLoad; {@00593B6C}
begin
end;

function TXButton.GetLayerByIndex(Index: Integer): TXButton;
begin
end;

function TXButton.GetLayersCount: Integer;
begin
end;

procedure TXButton.OnAddLayer(AButton: TXButton); {@00593BB0}
begin
end;

procedure TXButton.SetCurrentProperty(State: TXButtonVisibleProperties); {@00593C40}
begin
end;

constructor TXButtonItem.Create(Collection: TCollection); {@00592E84}
begin
end;

destructor TXButtonItem.Destroy; {@00592EF0}
begin
end;

procedure TXButtonItem.Assign(Source: TPersistent); {@00592F20}
begin
end;

procedure TXButtonItem.LoadFromStruct(Struct: TOSWParserStruct); {@00592F54}
begin
end;

procedure TXButtonItem.SaveToStruct(Node: TOSWParserStruct);
begin
  Node.DoAsString(FName, 'name');
  if FButton <> nil then
    FButton.SaveToStruct(Node.AddChild('button'));
end;

constructor TXButtonCollection.Create; {@00593064}
begin
end;

destructor TXButtonCollection.Destroy; {@005930B8}
begin
end;

function TXButtonCollection.AddButtonItem: TXButtonItem; {@00593120}
begin
end;

procedure TXButtonCollection.DeleteButtonItem(Index: Word);
begin
  if (Index >= 0) and (Count > Index) then
    Delete(Index);
end;

function TXButtonCollection.GetButtonItem(Index: Integer): TXButtonItem; {@005931D8}
begin
end;

function TXButtonCollection.GetButtonByName(AName: string): TXButton; {@00593200}
begin
end;

function TXButtonCollection.GetButtonByIndex(Index: Integer): TXButton;
begin
end;

function TXButtonCollection.AddNewButton(Parent: TOSWBaseSceneObject; StyleName: string): TXButton; {@005932BC}
begin
end;

procedure TXButtonCollection.SetupElement(Control: TOSWBaseGuiControl; Index: Integer); {@0059332C}
begin
end;

procedure TXButtonCollection.SetupElement(Control: TOSWBaseGuiControl; const StyleName: string); {@005933A4}
begin
end;

procedure TXButtonCollection.LoadFromFile(const FileName: string); {@00593470}
begin
end;

procedure TXButtonCollection.LoadFromStream(Stream: TStream); {@005934D0}
begin
end;

procedure TXButtonCollection.SaveToFile(const FileName: string);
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

procedure TXButtonCollection.SaveToStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    for I := 0 to Count - 1 do
      GetButtonItem(I).SaveToStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

procedure TXButtonCollection.Exchange(Index1, Index2: Cardinal);
begin
  if (Index1 < Count) and (Index2 < Count) then
    GetButtonItem(Index1).Index := Index2;
end;

function StringToButtonStyle(const S: string): TXButtonStyle; {@0059242C}
begin
end;

function ButtonStyleToString(AButtonStyle: TXButtonStyle): string; {@00592444}
begin
end;

end.
