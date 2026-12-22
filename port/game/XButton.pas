unit XButton;
{$I oc3.inc}

{ The buttons of the game GUI (native unit XButton, 0x57D950..0x57F0BC): the button control with its five visual
  states, the state record that applies a texture / offsets / text colour to the button, and the collection of the
  named button styles that the GUI layers apply to their controls.

  Layout (32-bit offsets of the game, from the RTTI, the VMTs and the installed code):
    TXButtonVisibleProperties 0x34, TXButton 0x2A8 (parent TOSWImageGuiControl), TXButtonItem 0x14,
    TXButtonCollection 0x28 (parent TCollection).

  PORT notes:
  - Virtual slots of the OSWGui ancestors are overridden under the Sub_<VA8> names of the base slot bodies (as the
    other ported units do); routines without an original name keep their Sub_<VA8> names.
  - The stream formats (slots 51/52) write the fields with TStream.Read/Write in the order and sizes of the game. }

interface

uses Classes, OSWMisc, OSWScene, OSWGui, OSWTexture, OSWVectorTypes, OSWSerializer, XMaterialLibraryInterface;

type
  TXButtonVisibleProperties = class;

  { The button styles: the names of the game's table 0x8F7080 (the type identifier is descriptive). }
  TXButtonStyle = (bsButton, bsCheckbox, bsUser);

  TXButton = class(TOSWImageGuiControl)
  public
    FDownProperty: TXButtonVisibleProperties;    { 268 }
    FCheckOnProperty: TXButtonVisibleProperties; { 26C }
    FUpProperty: TXButtonVisibleProperties;      { 270 }
    FDisableProperty: TXButtonVisibleProperties; { 274 }
    FHoverProperty: TXButtonVisibleProperties;   { 278 }
    FCurrentProperty: TXButtonVisibleProperties; { 27C }
    FPendingProperty: TXButtonVisibleProperties; { 280 state shown by the next render only }
    FEnable: Boolean;                            { 284 }
    FOnButtonDown: TNotifyEvent;                 { 288 }
    FOnButtonUp: TNotifyEvent;                   { 290 }
    FOnButtonClick: TNotifyEvent;                { 298 }
    FMouseTarget: TOSWBaseGuiControl;            { 2A0 the button that receives this one's mouse input }
    FHoverEnabled: Boolean;                      { 2A4 }
    FButtonStyle: TXButtonStyle;                 { 2A5 }
    FChecked: Boolean;                           { 2A6 }
  public
    constructor Create(AOwner: TComponent); override;                                    { 0x57DEE0 }
    destructor Destroy; override;                                                        { 0x57DFD4 }
    procedure Assign(Source: TPersistent); override;                                     { 0x57E03C }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; { 0x57E11C }
    procedure Sub_00869254(var rci: TRenderContextInfo); override;                       { 0x57E1E4 render }
    procedure Sub_008688B8(Stream: TStream); override;                                   { 0x57E258 load }
    procedure Sub_00868D54(Stream: TStream); override;                                   { 0x57E300 save }
    procedure Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean); override;            { 0x57EB50 }
    procedure Sub_00868E68(Data: TOSWParserStruct); override;                            { 0x57ED68 }
    procedure Sub_00869ACC; override;                                                    { 0x57EEF0 }
    procedure Sub_00869F38(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer); override; { 0x57E9D8 }
    procedure Sub_0086A018(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer); override; { 0x57EA68 }
    procedure Sub_0057E218(Value: Boolean); virtual;                                     { slot 92: SetEnable }
    procedure Sub_0057EF34(AButton: TXButton);                   { make AButton forward its mouse input here }
    procedure Sub_0057EFC4(State: TXButtonVisibleProperties);    { switch to a state }
    property Enable: Boolean read FEnable write Sub_0057E218;
    property Checked: Boolean read FChecked write FChecked;
    property HoverEnabled: Boolean read FHoverEnabled write FHoverEnabled;
    property ButtonStyle: TXButtonStyle read FButtonStyle write FButtonStyle;
    property OnButtonDown: TNotifyEvent read FOnButtonDown write FOnButtonDown;
    property OnButtonUp: TNotifyEvent read FOnButtonUp write FOnButtonUp;
    property OnButtonClick: TNotifyEvent read FOnButtonClick write FOnButtonClick;
  end;

  { TXButtonItem (RTTI unit XButton): the published properties button and Name read and write their fields. }
  TXButtonItem = class(TCollectionItem)
  public
    Fbutton: TXButton;                           { 0C }
    FName: String;                               { 10 }
  public
    constructor Create(Collection: TCollection); override;      { 0x57E3A8 }
    destructor Destroy; override;                                { 0x57E414 }
    procedure Assign(Source: TPersistent); override;             { 0x57E444 }
    procedure Sub_0057E478(Struct: TOSWParserStruct);            { load from a parser node }
  published
    property Name: String read FName write FName;
    property button: TXButton read Fbutton write Fbutton;
  end;

  TXButtonVisibleProperties = class(TObject)
  public
    FButton: TXButton;                           { 04 }
    FTextureName: String;                        { 08 }
    FXOffset: Integer;                           { 0C }
    FYOffset: Integer;                           { 10 }
    FTextYOffset: Integer;                       { 14 }
    FTextXOffset: Integer;                       { 18 }
    FCursorIndex: Integer;                       { 1C }
    FMaterial: TOSWLibMaterial;                  { 20 }
    FTextColor: TVector;                         { 24 }
  public
    constructor Create(AButton: TXButton);                       { 0x57D984 }
    destructor Destroy; override;                                { 0x57D9C0 }
    procedure Sub_0057D9E8(Src: TXButtonVisibleProperties);      { assign }
    procedure Sub_0057DA30(Stream: TStream);                     { load from a stream }
    procedure Sub_0057DAE4(Stream: TStream);                     { save to a stream }
    procedure Sub_0057DB58;                                      { apply to the button }
    procedure Sub_0057DBCC;                                      { reset }
    procedure Sub_0057DC0C;                                      { prepare the texture }
    procedure Sub_0057DC54(const Value: AnsiString);             { set the texture name }
    procedure Sub_0057DC6C(Node: TOSWParserStruct; Reset: Boolean); { load from a parser node }
    procedure Sub_0057DDE4(Node: TOSWParserStruct);              { save to a parser node }
  end;

  TXButtonCollection = class(TCollection)
  public
    FFileName: String;                           { 18 }
    FMaterialLibrary: TXMaterialLibraryInterface; { 1C }
    FOnApplyStyle: TNotifyEvent;                 { 20 }
  public
    constructor Create;                                          { 0x57E52C }
    destructor Destroy; override;                                { 0x57E580 }
    procedure Assign(Source: TPersistent); override;             { 0x57E5B0 }
    function Sub_0057E5E8: TXButtonItem;                         { Add }
    function Sub_0057E678(Index: Integer): TXButtonItem;         { item or nil }
    function Sub_0057E6A0(const AName: AnsiString): TXButton;    { button of a style }
    function Sub_0057E75C(Parent: TOSWBaseSceneObject; const StyleName: AnsiString): TOSWBaseSceneObject;
    procedure Sub_0057E7CC(Control: TOSWBaseGuiControl; Index: Cardinal); { apply a style by index }
    procedure Sub_0057E844(Control: TOSWBaseGuiControl; const StyleName: AnsiString); { apply a style by name }
    procedure Sub_0057E910(const FileName: AnsiString);          { load from a file }
    procedure Sub_0057E970(Stream: TStream);                     { load from a stream }
    property Material: TXMaterialLibraryInterface read FMaterialLibrary;
    property OnApplyStyle: TNotifyEvent read FOnApplyStyle write FOnApplyStyle;
  published
    property FileName: String read FFileName;
  published
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibrary;
    property OnSetupElement: TNotifyEvent read FOnApplyStyle write FOnApplyStyle;
  end;

const
  { 0x8F7080 }
  G008F7080: array[TXButtonStyle] of AnsiString = ('bsButton', 'bsCheckbox', 'bsUser');

function Sub_0057D950(const S: AnsiString): Byte;               { style from its name }
function Sub_0057D968(V: Byte): AnsiString;                     { name of a style }

implementation

uses SysUtils, ValueReader, OSWApplicationFileIO;

const
  cWhite: TVector = (1, 1, 1, 1);               { 0x8F590C }

{ 0x57D950 }
function Sub_0057D950(const S: AnsiString): Byte;
begin
  Result := Sub_00895358(G008F7080, S, 0);
end;

{ 0x57D968 }
function Sub_0057D968(V: Byte): AnsiString;
begin
  Result := G008F7080[TXButtonStyle(V)];
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TXButtonVisibleProperties                                                                                 }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x57D984 }
constructor TXButtonVisibleProperties.Create(AButton: TXButton);
begin
  inherited Create;
  FButton := AButton;
  FCursorIndex := 0;
  Sub_0057DBCC;
end;

{ 0x57D9C0 }
destructor TXButtonVisibleProperties.Destroy;
begin
  inherited Destroy;
end;

{ 0x57D9E8 }
procedure TXButtonVisibleProperties.Sub_0057D9E8(Src: TXButtonVisibleProperties);
begin
  if Src <> nil then
  begin
    Sub_0057DC54(Src.FTextureName);
    FMaterial := nil;
    FXOffset := Src.FXOffset;
    FYOffset := Src.FYOffset;
    FTextXOffset := Src.FTextXOffset;
    FTextYOffset := Src.FTextYOffset;
    FCursorIndex := Src.FCursorIndex;
    FTextColor := Src.FTextColor;
  end;
end;

{ 0x57DA30 }
procedure TXButtonVisibleProperties.Sub_0057DA30(Stream: TStream);
var
  S: AnsiString;
begin
  if Stream = nil then Exit;
  S := Sub_00846A44(Stream);
  Sub_0057DC54(S);
  FMaterial := nil;
  Stream.Read(FTextColor, 16);
  Stream.Read(FXOffset, 4);
  Stream.Read(FYOffset, 4);
  Stream.Read(FTextXOffset, 4);
  Stream.Read(FTextYOffset, 4);
  Stream.Read(FCursorIndex, 4);
end;

{ 0x57DAE4 }
procedure TXButtonVisibleProperties.Sub_0057DAE4(Stream: TStream);
begin
  if Stream = nil then Exit;
  Sub_00846A88(Stream, FTextureName);
  Stream.Write(FTextColor, 16);
  Stream.Write(FXOffset, 4);
  Stream.Write(FYOffset, 4);
  Stream.Write(FTextXOffset, 4);
  Stream.Write(FTextYOffset, 4);
  Stream.Write(FCursorIndex, 4);
end;

{ 0x57DB58 }
procedure TXButtonVisibleProperties.Sub_0057DB58;
var
  B: TXButton;
begin
  B := FButton;
  if B <> nil then
  begin
    B.FCursor := FCursorIndex;
    B.FMatOffsetX := FXOffset;
    B.FMatOffsetY := FYOffset;
    B.FTextOffsetX := FTextXOffset;
    B.FTextOffsetY := FTextYOffset;
    B.FTextColor := FTextColor;
    if FMaterial = nil then
      FMaterial := B.Sub_0086C8C4.Sub_004F20B4(FTextureName);
    FButton.Sub_0086C8D0(FMaterial);
  end;
end;

{ 0x57DBCC }
procedure TXButtonVisibleProperties.Sub_0057DBCC;
begin
  FTextureName := '';
  FMaterial := nil;
  FXOffset := 0;
  FYOffset := 0;
  FTextXOffset := 0;
  FTextYOffset := 0;
  FTextColor := cWhite;
  FCursorIndex := 0;
end;

{ 0x57DC0C }
procedure TXButtonVisibleProperties.Sub_0057DC0C;
var
  M: TOSWLibMaterial;
begin
  if FMaterial = nil then
    FMaterial := FButton.Sub_0086C8C4.Sub_004F20B4(FTextureName);
  M := FMaterial;
  if M = nil then Exit;
  if M.FMaterial.Texture.FDisabled then Exit;
  FMaterial.FMaterial.Texture.Sub_004ED14C;            { GetHandle }
end;

{ 0x57DC54 }
procedure TXButtonVisibleProperties.Sub_0057DC54(const Value: AnsiString);
begin
  FTextureName := Value;
  FMaterial := nil;
end;

{ 0x57DC6C }
procedure TXButtonVisibleProperties.Sub_0057DC6C(Node: TOSWParserStruct; Reset: Boolean);
begin
  if Node <> nil then
  begin
    if Reset then
      Sub_0057DBCC;
    FTextureName := Node.Sub_00896BAC('TextureName', FTextureName);
    FMaterial := nil;
    FXOffset := Node.Sub_00896A8C('XOffset', FXOffset);
    FYOffset := Node.Sub_00896A8C('YOffset', FYOffset);
    FTextXOffset := Node.Sub_00896A8C('TextXOffset', FTextXOffset);
    FTextYOffset := Node.Sub_00896A8C('TextYOffset', FTextYOffset);
    FCursorIndex := Node.Sub_00896A8C('CursorIndex', FCursorIndex);
    FTextColor := Node.Sub_00896CD4('TextColor', @FTextColor, 4);
  end;
end;

{ 0x57DDE4 }
procedure TXButtonVisibleProperties.Sub_0057DDE4(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.Sub_00895F6C(FTextureName, 'TextureName');
  Node.Sub_00895E58(FXOffset, 'XOffset');
  Node.Sub_00895E58(FYOffset, 'YOffset');
  Node.Sub_00895E58(FTextXOffset, 'TextXOffset');
  Node.Sub_00895E58(FTextYOffset, 'TextYOffset');
  Node.Sub_00895E58(FCursorIndex, 'CursorIndex');
  Node.Sub_008972DC('TextColor', FTextColor, 4);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TXButton                                                                                                  }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x57DEE0 }
constructor TXButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEvents := [ceMouse];                                 { byte 0x57DFD0 = $01 }
  FDownProperty := TXButtonVisibleProperties.Create(Self);
  FCheckOnProperty := TXButtonVisibleProperties.Create(Self);
  FUpProperty := TXButtonVisibleProperties.Create(Self);
  FDisableProperty := TXButtonVisibleProperties.Create(Self);
  FHoverProperty := TXButtonVisibleProperties.Create(Self);
  Sub_0057E218(True);
  FCurrentProperty := FUpProperty;
  FOnButtonDown := nil;
  FOnButtonUp := nil;
  FOnButtonClick := nil;
  FMouseTarget := nil;
end;

{ 0x57DFD4 }
destructor TXButton.Destroy;
begin
  FDownProperty.Destroy;
  FCheckOnProperty.Destroy;
  FUpProperty.Destroy;
  FDisableProperty.Destroy;
  FHoverProperty.Destroy;
  inherited Destroy;
end;

{ 0x57E03C }
procedure TXButton.Assign(Source: TPersistent);
var
  S: TXButton;
begin
  if Source is TXButton then
  begin
    S := TXButton(Source);
    if FDownProperty <> nil then FDownProperty.Sub_0057D9E8(S.FDownProperty);
    if FCheckOnProperty <> nil then FCheckOnProperty.Sub_0057D9E8(S.FCheckOnProperty);
    if FUpProperty <> nil then FUpProperty.Sub_0057D9E8(S.FUpProperty);
    if FDisableProperty <> nil then FDisableProperty.Sub_0057D9E8(S.FDisableProperty);
    if FHoverProperty <> nil then FHoverProperty.Sub_0057D9E8(S.FHoverProperty);
    FHoverEnabled := S.FHoverEnabled;
    FButtonStyle := S.FButtonStyle;
    FChecked := S.FChecked;
    Sub_0057E218(S.FEnable);
    inherited Assign(Source);
    FCurrentProperty.Sub_0057DB58;
  end
  else
    inherited Assign(Source);
end;

{ 0x57E11C }
procedure TXButton.Sub_004CBF58(var rci: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  State: TXButtonVisibleProperties;
  T: TOSWBaseGuiControl;
begin
  T := FMouseTarget;
  if T <> nil then
  begin
    FPositionX := TXButton(T).FPositionX;
    FPositionY := TXButton(T).FPositionY;
    FVAlign := TXButton(T).FVAlign;
    FHAlign := TXButton(T).FHAlign;
    FCursor := TXButton(T).FCursor;
  end;
  State := FPendingProperty;
  if State = nil then
  begin
    if (FCurrentProperty = FUpProperty) and FHoverEnabled and (Sub_00867F2C = Self) then
      State := FHoverProperty
    else
      State := FCurrentProperty;
  end;
  State.Sub_0057DB58;
  FPendingProperty := nil;
  inherited Sub_004CBF58(rci, RenderSelf, RenderChildren);
end;

{ 0x57E1E4 }
procedure TXButton.Sub_00869254(var rci: TRenderContextInfo);
begin
  if FChecked then
  begin
    Sub_0086CF5C(rci);
    FCheckOnProperty.Sub_0057DB58;
  end;
  inherited Sub_00869254(rci);
end;

{ 0x57E218 }
procedure TXButton.Sub_0057E218(Value: Boolean);
begin
  if FEnable <> Value then
  begin
    FEnable := Value;
    if not FEnable then
    begin
      FCurrentProperty := FDisableProperty;
      FPendingProperty := nil;
    end
    else
    begin
      FCurrentProperty := FUpProperty;
      FPendingProperty := nil;
    end;
  end;
end;

{ 0x57E258 }
procedure TXButton.Sub_008688B8(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited Sub_008688B8(Stream);
  if FDownProperty <> nil then FDownProperty.Sub_0057DA30(Stream);
  if FCheckOnProperty <> nil then FCheckOnProperty.Sub_0057DA30(Stream);
  if FUpProperty <> nil then FUpProperty.Sub_0057DA30(Stream);
  if FDisableProperty <> nil then FDisableProperty.Sub_0057DA30(Stream);
  if FHoverProperty <> nil then FHoverProperty.Sub_0057DA30(Stream);
  Stream.Read(FEnable, 1);
  Stream.Read(FHoverEnabled, 1);
  Stream.Read(FButtonStyle, 1);
end;

{ 0x57E300 }
procedure TXButton.Sub_00868D54(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited Sub_00868D54(Stream);
  if FDownProperty <> nil then FDownProperty.Sub_0057DAE4(Stream);
  if FCheckOnProperty <> nil then FCheckOnProperty.Sub_0057DAE4(Stream);
  if FUpProperty <> nil then FUpProperty.Sub_0057DAE4(Stream);
  if FDisableProperty <> nil then FDisableProperty.Sub_0057DAE4(Stream);
  if FHoverProperty <> nil then FHoverProperty.Sub_0057DAE4(Stream);
  Stream.Write(FEnable, 1);
  Stream.Write(FHoverEnabled, 1);
  Stream.Write(FButtonStyle, 1);
end;

{ 0x57E9D8 }
procedure TXButton.Sub_00869F38(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer);
begin
  if FMouseTarget <> nil then
    FMouseTarget.Sub_00869F38(Shift, Button, X, Y)
  else
  begin
    inherited Sub_00869F38(Shift, Button, X, Y);
    if FEnable then
    begin
      if Byte(FButtonStyle) < 2 then
      begin
        FCurrentProperty := FDownProperty;
        FPendingProperty := FDownProperty;
      end;
      if Assigned(FOnButtonDown) then
        FOnButtonDown(Self);
      Sub_00867DA4(Self, 1);
    end;
  end;
end;

{ 0x57EA68 }
procedure TXButton.Sub_0086A018(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer);
begin
  if FMouseTarget <> nil then
    FMouseTarget.Sub_0086A018(Shift, Button, X, Y)
  else
  begin
    inherited Sub_0086A018(Shift, Button, X, Y);
    if FEnable then
    begin
      case Byte(FButtonStyle) of
        0: FCurrentProperty := FUpProperty;
        1:
          begin
            FCurrentProperty := FUpProperty;
            FChecked := not FChecked;
          end;
      end;
      if Assigned(FOnButtonUp) then
        FOnButtonUp(Self);
      if Assigned(FOnButtonClick) and FEnable and Sub_0086A5B4(X, Y) then
        FOnButtonClick(Self);
      Sub_00867DA4(Self, 2);
      Sub_00867DA4(Self, 3);
    end;
  end;
end;

{ 0x57EB50 }
procedure TXButton.Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean);
begin
  if Data = nil then Exit;
  if Reset then
  begin
    FEnable := True;
    FButtonStyle := bsButton;
    FHoverEnabled := False;
  end;
  inherited Sub_008689D0(Data, Reset);
  Sub_0057E218(Data.Sub_008967B4('Enable', FEnable));
  FHoverEnabled := Data.Sub_008967B4('HoverEnabled', False);
  FButtonStyle := TXButtonStyle(Sub_00895358(G008F7080, Data.Sub_00896BAC('ButtonStyle', ''), Byte(FButtonStyle)));
  FDownProperty.Sub_0057DC6C(Data.Sub_008959F8('DownProperty'), Reset);
  FCheckOnProperty.Sub_0057DC6C(Data.Sub_008959F8('CheckOnProperty'), Reset);
  FUpProperty.Sub_0057DC6C(Data.Sub_008959F8('UpProperty'), Reset);
  FDisableProperty.Sub_0057DC6C(Data.Sub_008959F8('DisableProperty'), Reset);
  FHoverProperty.Sub_0057DC6C(Data.Sub_008959F8('HoverProperty'), Reset);
end;

{ 0x57ED68 }
procedure TXButton.Sub_00868E68(Data: TOSWParserStruct);
begin
  if Data = nil then Exit;
  inherited Sub_00868E68(Data);
  Data.Sub_00896E90('Enable', FEnable);
  Data.Sub_00896E90('HoverEnabled', FHoverEnabled);
  Data.Sub_008971C4('ButtonStyle', G008F7080[FButtonStyle]);
  FDownProperty.Sub_0057DDE4(Data.Sub_00895430('DownProperty'));
  FCheckOnProperty.Sub_0057DDE4(Data.Sub_00895430('CheckOnProperty'));
  FUpProperty.Sub_0057DDE4(Data.Sub_00895430('UpProperty'));
  FDisableProperty.Sub_0057DDE4(Data.Sub_00895430('DisableProperty'));
  FHoverProperty.Sub_0057DDE4(Data.Sub_00895430('HoverProperty'));
end;

{ 0x57EEF0 }
procedure TXButton.Sub_00869ACC;
begin
  FDownProperty.Sub_0057DC0C;
  FCheckOnProperty.Sub_0057DC0C;
  FUpProperty.Sub_0057DC0C;
  FDisableProperty.Sub_0057DC0C;
  FHoverProperty.Sub_0057DC0C;
  inherited Sub_00869ACC;
end;

{ 0x57EF34 }
procedure TXButton.Sub_0057EF34(AButton: TXButton);
begin
  if AButton = nil then Exit;
  AButton.FMouseTarget := Self;
  AButton.FEvents := [];                                { byte 0x57EFC0 = 0 }
  AButton.FOnButtonDown := nil;
  AButton.FOnButtonUp := nil;
  AButton.FOnMouseDown := nil;
  AButton.FOnMouseUp := nil;
  AButton.FOnMouseMove := nil;
  AButton.FOnMouseEnter := nil;
  AButton.FOnMouseLeave := nil;
  AButton.FCursor := FCursor;
end;

{ 0x57EFC4 }
procedure TXButton.Sub_0057EFC4(State: TXButtonVisibleProperties);
begin
  if State = FDownProperty then
  begin
    Sub_0057E218(True);
    FCurrentProperty := FDownProperty;
  end
  else if State = FUpProperty then
  begin
    Sub_0057E218(True);
    FChecked := False;
    FCurrentProperty := FUpProperty;
  end
  else if State = FDisableProperty then
  begin
    Sub_0057E218(False);
    FCurrentProperty := FDisableProperty;
  end
  else if State = FCheckOnProperty then
  begin
    Sub_0057E218(True);
    FChecked := True;
    FCurrentProperty := FUpProperty;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TXButtonItem                                                                                              }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x57E3A8 (the fields are set before the inherited constructor, as in the game) }
constructor TXButtonItem.Create(Collection: TCollection);
begin
  Fbutton := TXButton.Create(nil);
  FName := 'DefName';
  inherited Create(Collection);
end;

{ 0x57E414 }
destructor TXButtonItem.Destroy;
begin
  Fbutton.Free;
  inherited Destroy;
end;

{ 0x57E444 (no inherited call) }
procedure TXButtonItem.Assign(Source: TPersistent);
begin
  if Source is TXButtonItem then
  begin
    FName := TXButtonItem(Source).FName;
    Fbutton.Assign(TXButtonItem(Source).Fbutton);
  end;
end;

{ 0x57E478 }
procedure TXButtonItem.Sub_0057E478(Struct: TOSWParserStruct);
begin
  Struct.Sub_00895F6C(FName, 'name');
  FName := LowerCase(FName);
  if Fbutton <> nil then
  begin
    Fbutton.Sub_008689D0(Struct.Sub_008959F8('button'), True);
    Fbutton.FGuiName := FName;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TXButtonCollection                                                                                        }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x57E52C }
constructor TXButtonCollection.Create;
begin
  FFileName := '';
  FMaterialLibrary := TXMaterialLibraryInterface.Create(nil);
  inherited Create(TXButtonItem);
end;

{ 0x57E580 }
destructor TXButtonCollection.Destroy;
begin
  FMaterialLibrary.Destroy;
  inherited Destroy;
end;

{ 0x57E5B0 }
procedure TXButtonCollection.Assign(Source: TPersistent);
begin
  if Source is TXButtonCollection then
  begin
    FMaterialLibrary := TXButtonCollection(Source).FMaterialLibrary;
    FFileName := TXButtonCollection(Source).FFileName;
    inherited Assign(Source);
  end;
end;

{ 0x57E5E8 }
function TXButtonCollection.Sub_0057E5E8: TXButtonItem;
begin
  Result := TXButtonItem(inherited Add);
  Result.FName := 'DefaultName' + IntToStr(Count - 1);
  if FMaterialLibrary <> nil then
    Result.Fbutton.Sub_0086C830(FMaterialLibrary.MaterialLibrary);
end;

{ 0x57E678 }
function TXButtonCollection.Sub_0057E678(Index: Integer): TXButtonItem;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXButtonItem(Items[Index])
  else
    Result := nil;
end;

{ 0x57E6A0 }
function TXButtonCollection.Sub_0057E6A0(const AName: AnsiString): TXButton;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if LowerCase(Sub_0057E678(I).FName) = LowerCase(AName) then
    begin
      Result := Sub_0057E678(I).Fbutton;
      Exit;
    end;
end;

{ 0x57E75C }
function TXButtonCollection.Sub_0057E75C(Parent: TOSWBaseSceneObject; const StyleName: AnsiString): TOSWBaseSceneObject;
begin
  Result := nil;
  if Parent <> nil then
  begin
    Result := Parent.Sub_004C9EE4(TXButton);
    if Result <> nil then
      Sub_0057E844(TOSWBaseGuiControl(Result), StyleName);
  end;
end;

{ 0x57E7CC }
procedure TXButtonCollection.Sub_0057E7CC(Control: TOSWBaseGuiControl; Index: Cardinal);
begin
  if Control = nil then Exit;
  if Control is TOSWImageGuiControl then
    TOSWImageGuiControl(Control).Sub_0086C830(FMaterialLibrary.MaterialLibrary);
  if Int64(Index) < Int64(Count) then
  begin
    Control.Assign(Sub_0057E678(Index).Fbutton);
    if Assigned(FOnApplyStyle) then
      FOnApplyStyle(Control);
  end;
end;

{ 0x57E844 }
procedure TXButtonCollection.Sub_0057E844(Control: TOSWBaseGuiControl; const StyleName: AnsiString);
var
  I: Integer;
begin
  if Control = nil then Exit;
  if Control is TOSWImageGuiControl then
    TOSWImageGuiControl(Control).Sub_0086C830(FMaterialLibrary.MaterialLibrary);
  for I := 0 to Count - 1 do
    if LowerCase(Sub_0057E678(I).FName) = LowerCase(StyleName) then
    begin
      Sub_0057E7CC(Control, I);
      Break;
    end;
end;

{ 0x57E910 }
procedure TXButtonCollection.Sub_0057E910(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := Sub_004C32FC(FileName, $20, False);
  try
    Sub_0057E970(Stream);
    FFileName := FileName;
  finally
    Stream.Free;
  end;
end;

{ 0x57E970 }
procedure TXButtonCollection.Sub_0057E970(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
begin
  Clear;
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  if Parser.Sub_0089917C(Stream) then
    for I := 0 to Parser.Sub_0089909C - 1 do
    begin
      Node := Parser.Sub_008990A4(I);
      Sub_0057E5E8.Sub_0057E478(Node);
    end;
  Parser.Free;
end;

initialization
  { 0x57F0A8 }
  OSWGui.Sub_00867F3C(TXButton);

end.
