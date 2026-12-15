unit XButton;

interface

uses OSWVectorTypes, Classes, Controls, OSWGui, OSWTexture, OSWSerializer, OSWGeometry, OSWScene, OSWState,
  XMaterialLibraryInterface;

type
  TXButton = class;
  TXButtonStyle = (bsButton, bsCheckbox, bsUser); // @size $01

  TXButtonVisibleProperties = class(TObject) // @size $34
  public
    FButton: TXButton; // @offset $04
    FTextureName: AnsiString; // @offset $08
    FXOffset: Integer; // @offset $0C
    FYOffset: Integer; // @offset $10
    FTextYOffset: Integer; // @offset $14
    FTextXOffset: Integer; // @offset $18
    FCursorIndex: Integer; // @offset $1C
    FMaterial: TOSWLibMaterial; // @offset $20
    FTextColor: TVector4f; // @offset $24
    constructor Create(Button: TXButton); // @addr $57D984
    destructor Destroy; override; // @addr $57D9C0
    procedure Assign(Source: TXButtonVisibleProperties); // @addr $57D9E8
    procedure LoadFromBinStream(Stream: TStream); // @addr $57DA30
    procedure SaveToBinStream(Stream: TStream); // @addr $57DAE4
    procedure Apply; // @addr $57DB58
    procedure Prepare; // @addr $57DBCC
    procedure PrepareLoad; // @addr $57DC0C
    procedure SetTextureName(const Value: AnsiString); // @addr $57DC54
    procedure LoadFromStruct(Parser: TOSWParserStruct; ResetValues: Boolean); // @addr $57DC6C
    procedure SaveToStruct(Parser: TOSWParserStruct); // @addr $57DDE4
  end;

  TXButton = class(TOSWImageGuiControl) // @size $2A8
  public
    FDown: TXButtonVisibleProperties; // @offset $268
    FCheckOn: TXButtonVisibleProperties; // @offset $26C
    FUp: TXButtonVisibleProperties; // @offset $270
    FDisabled: TXButtonVisibleProperties; // @offset $274
    FHover: TXButtonVisibleProperties; // @offset $278
    FState: TXButtonVisibleProperties; // @offset $27C
    FNextState: TXButtonVisibleProperties; // @offset $280
    FEnabled: Boolean; // @offset $284
    procedure SetCurrentProperty(Value: TXButtonVisibleProperties); // @addr $57EFC4
    function GetLayerByIndex(Index: Integer): TXButton; // @unbound
    function GetLayersCount: Integer; // @unbound
    procedure InternalMouseDown(Shift: TShiftState; Button: TMouseButton; X, Y: Integer); override; // @addr $57E9D8 @slot $E8
    procedure InternalMouseUp(Shift: TShiftState; Button: TMouseButton; X, Y: Integer); override; // @addr $57EA68 @slot $EC
  public
    FOnPress: TNotifyEvent; // @offset $288
    FOnRelease: TNotifyEvent; // @offset $290
    FOnClick: TNotifyEvent; // @offset $298
    FLinkedButton: TXButton; // @offset $2A0
    FHoverEnabled: Boolean; // @offset $2A4
    FButtonStyle: TXButtonStyle; // @offset $2A5
    FChecked: Boolean; // @offset $2A6
    procedure SetEnable(Value: Boolean); virtual; // @addr $57E218 @slot $170
    constructor Create(AOwner: TComponent); override; // @addr $57DEE0 @slot $2C
    destructor Destroy; override; // @addr $57DFD4
    procedure Assign(Source: TPersistent); override; // @addr $57E03C @slot $08
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $57E11C @slot $98
    procedure InternalRender(var RCI: TRenderContextInfo); override; // @addr $57E1E4
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $57E258 @slot $CC
    procedure SaveToBinStream(Stream: TStream); override; // @addr $57E300 @slot $D0
    procedure LoadFromStruct(Parser: TOSWParserStruct; ResetValues: Boolean); override; // @addr $57EB50 @slot $D4
    procedure SaveToStruct(Parser: TOSWParserStruct); override; // @addr $57ED68 @slot $D8
    procedure PrepareLoad; override; // @addr $57EEF0 @slot $E4
    procedure OnAddLayer(Button: TXButton); // @addr $57EF34
    property Layers[Index: Integer]: TXButton read GetLayerByIndex;
    property LayersCount: Integer read GetLayersCount;
  end;

  TXButtonItem = class(TCollectionItem) // @size $14
  public
    FButton: TXButton; // @offset $0C
    FName: AnsiString; // @offset $10
    constructor Create(Collection: TCollection); override; // @addr $57E3A8 @slot $1C
    destructor Destroy; override; // @addr $57E414
    procedure Assign(Source: TPersistent); override; // @addr $57E444 @slot $08
    procedure SaveToStruct(Parser: TOSWParserStruct); // @unbound
    procedure LoadFromStruct(Parser: TOSWParserStruct); // @addr $57E478
  published
    property Name: AnsiString read FName write FName;
    property button: TXButton read FButton write FButton;
  end;

  TXButtonCollection = class(TCollection) // @size $28
  public
    FFileName: AnsiString; // @offset $18
    FMaterialLibraryInterface: TXMaterialLibraryInterface; // @offset $1C
    FOnApply: TNotifyEvent; // @offset $20
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @addr $57E910
    constructor Create; // @addr $57E52C
    destructor Destroy; override; // @addr $57E580
    procedure Assign(Source: TPersistent); override; // @addr $57E5B0 @slot $08
    function AddButtonItem: TXButtonItem; // @addr $57E5E8
    function GetButtonItem(Index: Integer): TXButtonItem; // @addr $57E678
    function GetButtonByIndex(Index: Integer): TXButton; // @unbound
    function AddNewButton(Parent: TOSWBaseSceneObject; Index: Integer): TXButton; overload; // @unbound @identity AddNewButtonByIndex
    procedure DeleteButtonItem(Index: Word); // @unbound
    procedure Exchange(First, Second: Integer); // @unbound
    function GetButtonByName(Name: AnsiString): TXButton; // @addr $57E6A0
    function AddNewButton(Parent: TOSWBaseSceneObject; Name: AnsiString): TXButton; overload; // @addr $57E75C
    procedure SetupElement(Control: TOSWBaseGuiControl; Index: Integer); overload; // @addr $57E7CC @identity SetupElementByIndex
    procedure SetupElement(Control: TOSWBaseGuiControl; const Name: AnsiString); overload; // @addr $57E844
    procedure LoadFromStream(Stream: TStream); // @addr $57E970
  published
    property FileName: AnsiString read FFileName write FFileName;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
    property OnSetupElement: TNotifyEvent read FOnApply write FOnApply;
  end;

const
  cTXButtonStyle: array[TXButtonStyle] of AnsiString = ('bsButton', 'bsCheckbox', 'bsUser'); // @addr $8F7080

function StringToButtonStyle(const Value: AnsiString): TXButtonStyle; // @addr $57D950
function ButtonStyleToString(Value: TXButtonStyle): AnsiString; // @addr $57D968

implementation

uses XMisc, SysUtils, OSWApplicationFileIO;

{ @routine $57D950 StringToButtonStyle }
function StringToButtonStyle(const Value: AnsiString): TXButtonStyle;
begin
  Result := TXButtonStyle(GetEnumByName(cTXButtonStyle, Value, Ord(bsButton)));
end;
{ @end $57D950 }

{ @routine $57D968 ButtonStyleToString }
function ButtonStyleToString(Value: TXButtonStyle): AnsiString;
begin
  Result := cTXButtonStyle[Value];
end;
{ @end $57D968 }

{ @routine $57D984 TXButtonVisibleProperties_Create }
constructor TXButtonVisibleProperties.Create(Button: TXButton);
begin
  FButton := Button;
  FCursorIndex := 0;
  Prepare;
end;
{ @end $57D984 }

{ @routine $57D9C0 TXButtonVisibleProperties_Destroy }
destructor TXButtonVisibleProperties.Destroy;
begin
  inherited Destroy;
end;
{ @end $57D9C0 }

{ @routine $57D9E8 TXButtonVisibleProperties_Assign }
procedure TXButtonVisibleProperties.Assign(Source: TXButtonVisibleProperties);
begin
  if Source <> nil then
  begin
    SetTextureName(Source.FTextureName);
    FMaterial := nil;
    FXOffset := Source.FXOffset;
    FYOffset := Source.FYOffset;
    FTextXOffset := Source.FTextXOffset;
    FTextYOffset := Source.FTextYOffset;
    FCursorIndex := Source.FCursorIndex;
    FTextColor := Source.FTextColor;
  end;
end;
{ @end $57D9E8 }

{ @routine $57DA30 TXButtonVisibleProperties_LoadFromBinStream }
procedure TXButtonVisibleProperties.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    SetTextureName(LoadStrStream(Stream));
    FMaterial := nil;
    Stream.Read(FTextColor, SizeOf(FTextColor));
    Stream.Read(FXOffset, SizeOf(FXOffset));
    Stream.Read(FYOffset, SizeOf(FYOffset));
    Stream.Read(FTextXOffset, SizeOf(FTextXOffset));
    Stream.Read(FTextYOffset, SizeOf(FTextYOffset));
    Stream.Read(FCursorIndex, SizeOf(FCursorIndex));
  end;
end;
{ @end $57DA30 }

{ @routine $57DAE4 TXButtonVisibleProperties_SaveToBinStream }
procedure TXButtonVisibleProperties.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    SaveStrStream(Stream, FTextureName);
    Stream.Write(FTextColor, SizeOf(FTextColor));
    Stream.Write(FXOffset, SizeOf(FXOffset));
    Stream.Write(FYOffset, SizeOf(FYOffset));
    Stream.Write(FTextXOffset, SizeOf(FTextXOffset));
    Stream.Write(FTextYOffset, SizeOf(FTextYOffset));
    Stream.Write(FCursorIndex, SizeOf(FCursorIndex));
  end;
end;
{ @end $57DAE4 }

{ @routine $57DB58 TXButtonVisibleProperties_Apply }
procedure TXButtonVisibleProperties.Apply;
begin
  if Assigned(FButton) then
  begin
    FButton.FCursorByIndex := FCursorIndex;
    FButton.FImageOffsetX := FXOffset;
    FButton.FImageOffsetY := FYOffset;
    FButton.FTextOffsetX := FTextXOffset;
    FButton.FTextOffsetY := FTextYOffset;
    FButton.FColor := FTextColor;
    if FMaterial = nil then
      FMaterial := FButton.GetMaterialLibrary.LibMaterialByName(FTextureName);
    FButton.SetLibMaterial(FMaterial);
  end;
end;
{ @end $57DB58 }

{ @routine $57DBCC TXButtonVisibleProperties_Prepare }
procedure TXButtonVisibleProperties.Prepare;
begin
  FTextureName := '';
  FMaterial := nil;
  FXOffset := 0;
  FYOffset := 0;
  FTextXOffset := 0;
  FTextYOffset := 0;
  FTextColor := clrWhite;
  FCursorIndex := 0;
end;
{ @end $57DBCC }

{ @routine $57DC0C TXButtonVisibleProperties_PrepareLoad }
procedure TXButtonVisibleProperties.PrepareLoad;
begin
  if FMaterial = nil then
    FMaterial := FButton.GetMaterialLibrary.LibMaterialByName(FTextureName);
  if Assigned(FMaterial) and not FMaterial.Material.GetTexture.Disabled then
    FMaterial.Material.GetTexture.GetHandle;
end;
{ @end $57DC0C }

{ @routine $57DC54 TXButtonVisibleProperties_SetTextureName }
procedure TXButtonVisibleProperties.SetTextureName(const Value: AnsiString);
begin
  FTextureName := Value;
  FMaterial := nil;
end;
{ @end $57DC54 }

{ @routine $57DC6C TXButtonVisibleProperties_LoadFromStruct }
procedure TXButtonVisibleProperties.LoadFromStruct(Parser: TOSWParserStruct; ResetValues: Boolean);
begin
  if Assigned(Parser) then
  begin
    if ResetValues then
      Prepare;
    FTextureName := Parser.ReadAsString('TextureName', FTextureName);
    FMaterial := nil;
    FXOffset := Parser.ReadAsInteger('XOffset', FXOffset);
    FYOffset := Parser.ReadAsInteger('YOffset', FYOffset);
    FTextXOffset := Parser.ReadAsInteger('TextXOffset', FTextXOffset);
    FTextYOffset := Parser.ReadAsInteger('TextYOffset', FTextYOffset);
    FCursorIndex := Parser.ReadAsInteger('CursorIndex', FCursorIndex);
    FTextColor := Parser.ReadAsVector('TextColor', FTextColor, 4);
  end;
end;
{ @end $57DC6C }

{ @routine $57DDE4 TXButtonVisibleProperties_SaveToStruct }
procedure TXButtonVisibleProperties.SaveToStruct(Parser: TOSWParserStruct);
begin
  if not Assigned(Parser) then Exit;
  Parser.DoAsString(FTextureName, 'TextureName');
  Parser.DoAsInteger(FXOffset, 'XOffset');
  Parser.DoAsInteger(FYOffset, 'YOffset');
  Parser.DoAsInteger(FTextXOffset, 'TextXOffset');
  Parser.DoAsInteger(FTextYOffset, 'TextYOffset');
  Parser.DoAsInteger(FCursorIndex, 'CursorIndex');
  Parser.WriteAsVector('TextColor', FTextColor, 4);
end;
{ @end $57DDE4 }

{ @routine $57DEE0 TXButton_Create }
constructor TXButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FInputOptions := [ceMouse];
  FDown := TXButtonVisibleProperties.Create(Self);
  FCheckOn := TXButtonVisibleProperties.Create(Self);
  FUp := TXButtonVisibleProperties.Create(Self);
  FDisabled := TXButtonVisibleProperties.Create(Self);
  FHover := TXButtonVisibleProperties.Create(Self);
  SetEnable(True);
  FState := FUp;
  FOnPress := nil;
  FOnRelease := nil;
  FOnClick := nil;
  FLinkedButton := nil;
end;
{ @end $57DEE0 }

{ @routine $57DFD4 TXButton_Destroy }
destructor TXButton.Destroy;
begin
  FDown.Destroy;
  FCheckOn.Destroy;
  FUp.Destroy;
  FDisabled.Destroy;
  FHover.Destroy;
  inherited Destroy;
end;
{ @end $57DFD4 }

{ @routine $57E03C TXButton_Assign }
procedure TXButton.Assign(Source: TPersistent);
begin
  if Source is TXButton then
  begin
    if FDown <> nil then
      FDown.Assign(TXButton(Source).FDown);
    if FCheckOn <> nil then
      FCheckOn.Assign(TXButton(Source).FCheckOn);
    if FUp <> nil then
      FUp.Assign(TXButton(Source).FUp);
    if FDisabled <> nil then
      FDisabled.Assign(TXButton(Source).FDisabled);
    if FHover <> nil then
      FHover.Assign(TXButton(Source).FHover);
    with TXButton(Source) do
    begin
      Self.FHoverEnabled := FHoverEnabled;
      Self.FButtonStyle := FButtonStyle;
      Self.FChecked := FChecked;
      Self.SetEnable(FEnabled);
    end;
    inherited Assign(Source);
    FState.Apply;
  end
  else
    inherited Assign(Source);
end;
{ @end $57E03C }

{ @routine $57E11C TXButton_DoRender }
procedure TXButton.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  State: TXButtonVisibleProperties;
begin
  if Assigned(FLinkedButton) then
  begin
    FPositionX := FLinkedButton.FPositionX;
    FPositionY := FLinkedButton.FPositionY;
    FVerticalAlignment := FLinkedButton.FVerticalAlignment;
    FHorizontalAlignment := FLinkedButton.FHorizontalAlignment;
    FCursorByIndex := FLinkedButton.FCursorByIndex;
  end;
  if FNextState <> nil then
    State := FNextState
  else
  begin
    if (FState = FUp) and FHoverEnabled and (GetControlUnderMouse = Self) then
      State := FHover
    else
      State := FState;
  end;
  State.Apply;
  FNextState := nil;
  inherited DoRender(RCI, RenderSelf, RenderChildren);
end;
{ @end $57E11C }

{ @routine $57E1E4 TXButton_InternalRender }
procedure TXButton.InternalRender(var RCI: TRenderContextInfo);
begin
  if FChecked then
  begin
    InternalRenderImage(RCI);
    FCheckOn.Apply;
  end;
  inherited InternalRender(RCI);
end;
{ @end $57E1E4 }

{ @routine $57E218 TXButton_SetEnable }
procedure TXButton.SetEnable(Value: Boolean);
begin
  if Value <> FEnabled then
  begin
    FEnabled := Value;
    if not FEnabled then
    begin
      FState := FDisabled;
      FNextState := nil;
    end
    else
    begin
      FState := FUp;
      FNextState := nil;
    end;
  end;
end;
{ @end $57E218 }

{ @routine $57E258 TXButton_LoadFromBinStream }
procedure TXButton.LoadFromBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    inherited LoadFromBinStream(Stream);
    if FDown <> nil then FDown.LoadFromBinStream(Stream);
    if FCheckOn <> nil then FCheckOn.LoadFromBinStream(Stream);
    if FUp <> nil then FUp.LoadFromBinStream(Stream);
    if FDisabled <> nil then FDisabled.LoadFromBinStream(Stream);
    if FHover <> nil then FHover.LoadFromBinStream(Stream);
    Stream.Read(FEnabled, SizeOf(FEnabled));
    Stream.Read(FHoverEnabled, SizeOf(FHoverEnabled));
    Stream.Read(FButtonStyle, SizeOf(FButtonStyle));
  end;
end;
{ @end $57E258 }

{ @routine $57E300 TXButton_SaveToBinStream }
procedure TXButton.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    inherited SaveToBinStream(Stream);
    if FDown <> nil then FDown.SaveToBinStream(Stream);
    if FCheckOn <> nil then FCheckOn.SaveToBinStream(Stream);
    if FUp <> nil then FUp.SaveToBinStream(Stream);
    if FDisabled <> nil then FDisabled.SaveToBinStream(Stream);
    if FHover <> nil then FHover.SaveToBinStream(Stream);
    Stream.Write(FEnabled, SizeOf(FEnabled));
    Stream.Write(FHoverEnabled, SizeOf(FHoverEnabled));
    Stream.Write(FButtonStyle, SizeOf(FButtonStyle));
  end;
end;
{ @end $57E300 }

{ @routine $57E3A8 TXButtonItem_Create }
constructor TXButtonItem.Create(Collection: TCollection);
begin
  FButton := TXButton.Create(nil);
  FName := 'DefName';
  inherited Create(Collection);
end;
{ @end $57E3A8 }

{ @routine $57E414 TXButtonItem_Destroy }
destructor TXButtonItem.Destroy;
begin
  FButton.Free;
  inherited Destroy;
end;
{ @end $57E414 }

{ @routine $57E444 TXButtonItem_Assign }
procedure TXButtonItem.Assign(Source: TPersistent);
begin
  if Source is TXButtonItem then
    with TXButtonItem(Source) do
    begin
      Self.FName := FName;
      Self.FButton.Assign(FButton);
    end;
end;
{ @end $57E444 }

{ @routine $57E478 TXButtonItem_LoadFromStruct }
procedure TXButtonItem.LoadFromStruct(Parser: TOSWParserStruct);
begin
  Parser.DoAsString(FName, 'name');
  FName := LowerCase(FName);
  if Assigned(FButton) then
  begin
    FButton.LoadFromStruct(Parser.GetChild('button'), True);
    FButton.FName := FName;
  end;
end;
{ @end $57E478 }

procedure TXButtonItem.SaveToStruct(Parser: TOSWParserStruct);
begin
  Parser.DoAsString(FName, 'name');
  if Assigned(FButton) then FButton.SaveToStruct(Parser.AddChild('button'));
end;

{ @routine $57E52C TXButtonCollection_Create }
constructor TXButtonCollection.Create;
begin
  FFileName := '';
  FMaterialLibraryInterface := TXMaterialLibraryInterface.Create(nil);
  inherited Create(TXButtonItem);
end;
{ @end $57E52C }

{ @routine $57E580 TXButtonCollection_Destroy }
destructor TXButtonCollection.Destroy;
begin
  MaterialLibraryInterface.Destroy;
  inherited Destroy;
end;
{ @end $57E580 }

{ @routine $57E5B0 TXButtonCollection_Assign }
procedure TXButtonCollection.Assign(Source: TPersistent);
begin
  if Source is TXButtonCollection then
  begin
    with TXButtonCollection(Source) do
    begin
      Self.FMaterialLibraryInterface := MaterialLibraryInterface;
      Self.FFileName := FFileName;
    end;
    inherited Assign(Source);
  end;
end;
{ @end $57E5B0 }

{ @routine $57E5E8 TXButtonCollection_AddButtonItem }
function TXButtonCollection.AddButtonItem: TXButtonItem;
begin
  Result := TXButtonItem(Add);
  Result.Name := 'DefaultName' + IntToStr(Count - 1);
  if Assigned(MaterialLibraryInterface) then
    Result.FButton.SetMaterialLibrary(MaterialLibraryInterface.MaterialLibrary);
end;
{ @end $57E5E8 }

procedure TXButtonCollection.DeleteButtonItem(Index: Word);
begin
  if (Index >= 0) and (Count > Index) then Delete(Index);
end;

{ @routine $57E678 TXButtonCollection_GetButtonItem }
function TXButtonCollection.GetButtonItem(Index: Integer): TXButtonItem;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXButtonItem(Items[Index])
  else
    Result := nil;
end;
{ @end $57E678 }

{ @routine $57E6A0 TXButtonCollection_GetButtonByName }
function TXButtonCollection.GetButtonByName(Name: AnsiString): TXButton;
var
  Index: Integer;
begin
  Result := nil;
  for Index := 0 to Count - 1 do
    if LowerCase(GetButtonItem(Index).FName) = LowerCase(Name) then
    begin
      Result := GetButtonItem(Index).FButton;
      Break;
    end;
end;
{ @end $57E6A0 }

function TXButtonCollection.GetButtonByIndex(Index: Integer): TXButton;
begin
  if (Index >= 0) and (Index < Count) then Result := GetButtonItem(Index).FButton
  else Result := nil;
end;

{ @routine $57E75C TXButtonCollection_AddNewButton }
function TXButtonCollection.AddNewButton(Parent: TOSWBaseSceneObject; Name: AnsiString): TXButton;
begin
  Result := nil;
  if Assigned(Parent) then
  begin
    Result := TXButton(Parent.AddNewChild(TXButton));
    if Assigned(Result) then
      SetupElement(Result, Name);
  end;
end;
{ @end $57E75C }

function TXButtonCollection.AddNewButton(Parent: TOSWBaseSceneObject; Index: Integer): TXButton; // @identity AddNewButtonByIndex
begin
  Result := nil;
  if Assigned(Parent) then
  begin
    Result := TXButton(Parent.AddNewChild(TXButton));
    if Assigned(Result) then SetupElement(Result, Index);
  end;
end;

{ @routine $57E7CC TXButtonCollection_SetupElementByIndex }
procedure TXButtonCollection.SetupElement(Control: TOSWBaseGuiControl; Index: Integer); // @identity SetupElementByIndex
begin
  if Assigned(Control) then
  begin
    if Control is TOSWImageGuiControl then
      TOSWImageGuiControl(Control).SetMaterialLibrary(MaterialLibraryInterface.MaterialLibrary);
    if Cardinal(Index) < Count then
    begin
      Control.Assign(GetButtonItem(Index).FButton);
      if Assigned(FOnApply) then
        FOnApply(Control);
    end;
  end;
end;
{ @end $57E7CC }

{ @routine $57E844 TXButtonCollection_SetupElement }
procedure TXButtonCollection.SetupElement(Control: TOSWBaseGuiControl; const Name: AnsiString);
var
  Index: Integer;
begin
  if Assigned(Control) then
  begin
    if Control is TOSWImageGuiControl then
      TOSWImageGuiControl(Control).SetMaterialLibrary(MaterialLibraryInterface.MaterialLibrary);
    for Index := 0 to Count - 1 do
      if LowerCase(GetButtonItem(Index).FName) = LowerCase(Name) then
      begin
        SetupElement(Control, Index);
        Break;
      end;
  end;
end;
{ @end $57E844 }

{ @routine $57E910 TXButtonCollection_LoadFromFile }
procedure TXButtonCollection.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
  try
    LoadFromStream(Stream);
    FFileName := FileName;
  finally
    Stream.Free;
  end;
end;
{ @end $57E910 }

{ @routine $57E970 TXButtonCollection_LoadFromStream }
procedure TXButtonCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Index: Integer;
begin
  Clear;
  if not (Assigned(Stream)) then Exit;
  Parser := TOSWParserEx.Create;
  if Parser.LoadFromStream(Stream) then
    for Index := 0 to Parser.GetCount - 1 do
      AddButtonItem.LoadFromStruct(Parser.GetSection(Index));
  Parser.Free;
end;
{ @end $57E970 }

procedure TXButtonCollection.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXButtonCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Index: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  for Index := 0 to Count - 1 do
    GetButtonItem(Index).SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXButtonCollection.Exchange(First, Second: Integer);
begin
  if (Cardinal(First) < Count) and (Cardinal(Second) < Count) then
    GetButtonItem(First).Index := Second;
end;

{ @routine $57E9D8 TXButton_InternalMouseDown }
procedure TXButton.InternalMouseDown(Shift: TShiftState; Button: TMouseButton; X, Y: Integer);
begin
  if FLinkedButton <> nil then
  begin
    FLinkedButton.InternalMouseDown(Shift, Button, X, Y);
    Exit;
  end;
  inherited InternalMouseDown(Shift, Button, X, Y);
  if FEnabled then
  begin
    case FButtonStyle of
      bsButton, bsCheckbox: begin
        FState := FDown;
        FNextState := FDown;
      end;
    end;
    if Assigned(FOnPress) then
      FOnPress(Self);
    DoGuiHookEvent(Self, geMouseDown);
  end;
end;
{ @end $57E9D8 }

{ @routine $57EA68 TXButton_InternalMouseUp }
procedure TXButton.InternalMouseUp(Shift: TShiftState; Button: TMouseButton; X, Y: Integer);
begin
  if FLinkedButton <> nil then
  begin
    FLinkedButton.InternalMouseUp(Shift, Button, X, Y);
    Exit;
  end;
  inherited InternalMouseUp(Shift, Button, X, Y);
  if FEnabled then
  begin
    case FButtonStyle of
      bsButton: FState := FUp;
      bsCheckbox:
        begin
          FState := FUp;
          FChecked := not FChecked;
        end;
    end;
    if Assigned(FOnRelease) then
      FOnRelease(Self);
    if Assigned(FOnClick) and FEnabled and TestHit(X, Y) then
      FOnClick(Self);
    DoGuiHookEvent(Self, geMouseUp);
    DoGuiHookEvent(Self, geClick);
  end;
end;
{ @end $57EA68 }

{ @routine $57EB50 TXButton_LoadFromStruct }
procedure TXButton.LoadFromStruct(Parser: TOSWParserStruct; ResetValues: Boolean);
begin
  if Assigned(Parser) then
  begin
    if ResetValues then
    begin
      FEnabled := True;
      FButtonStyle := bsButton;
      FHoverEnabled := False;
    end;
    inherited LoadFromStruct(Parser, ResetValues);
    SetEnable(Parser.ReadAsBoolean('Enable', FEnabled));
    FHoverEnabled := Parser.ReadAsBoolean('HoverEnabled', False);
    FButtonStyle := TXButtonStyle(GetEnumByName(cTXButtonStyle,
      Parser.ReadAsString('ButtonStyle', ''), Ord(FButtonStyle)));
    FDown.LoadFromStruct(Parser.GetChild('DownProperty'), ResetValues);
    FCheckOn.LoadFromStruct(Parser.GetChild('CheckOnProperty'), ResetValues);
    FUp.LoadFromStruct(Parser.GetChild('UpProperty'), ResetValues);
    FDisabled.LoadFromStruct(Parser.GetChild('DisableProperty'), ResetValues);
    FHover.LoadFromStruct(Parser.GetChild('HoverProperty'), ResetValues);
  end;
end;
{ @end $57EB50 }

{ @routine $57ED68 TXButton_SaveToStruct }
procedure TXButton.SaveToStruct(Parser: TOSWParserStruct);
begin
  if not Assigned(Parser) then Exit;
  inherited SaveToStruct(Parser);
  Parser.WriteAsBoolean('Enable', FEnabled);
  Parser.WriteAsBoolean('HoverEnabled', FHoverEnabled);
  Parser.WriteAsString('ButtonStyle', cTXButtonStyle[FButtonStyle]);
  FDown.SaveToStruct(Parser.AddChild('DownProperty'));
  FCheckOn.SaveToStruct(Parser.AddChild('CheckOnProperty'));
  FUp.SaveToStruct(Parser.AddChild('UpProperty'));
  FDisabled.SaveToStruct(Parser.AddChild('DisableProperty'));
  FHover.SaveToStruct(Parser.AddChild('HoverProperty'));
end;
{ @end $57ED68 }

{ @routine $57EEF0 TXButton_PrepareLoad }
procedure TXButton.PrepareLoad;
begin
  FDown.PrepareLoad;
  FCheckOn.PrepareLoad;
  FUp.PrepareLoad;
  FDisabled.PrepareLoad;
  FHover.PrepareLoad;
  inherited PrepareLoad;
end;
{ @end $57EEF0 }

{ @scaffold TXButton_GetLayerByIndex }
function TXButton.GetLayerByIndex(Index: Integer): TXButton;
begin
  Result := nil;
end;
{ @endscaffold TXButton_GetLayerByIndex }

{ @scaffold TXButton_GetLayersCount }
function TXButton.GetLayersCount: Integer;
begin
  Result := 0;
end;
{ @endscaffold TXButton_GetLayersCount }

{ @routine $57EF34 TXButton_OnAddLayer }
procedure TXButton.OnAddLayer(Button: TXButton);
begin
  if Button <> nil then
  begin
    Button.FLinkedButton := Self;
    Button.FInputOptions := [];
    Button.FOnPress := nil;
    Button.FOnRelease := nil;
    Button.FOnMouseDown := nil;
    Button.FOnMouseUp := nil;
    Button.FOnPointerMove := nil;
    Button.FOnMouseEnter := nil;
    Button.FOnMouseLeave := nil;
    Button.FCursorByIndex := FCursorByIndex;
  end;
end;
{ @end $57EF34 }

{ @routine $57EFC4 TXButton_SetCurrentProperty }
procedure TXButton.SetCurrentProperty(Value: TXButtonVisibleProperties);
begin
  if Value = FDown then
  begin
    SetEnable(True);
    FState := FDown;
  end
  else if Value = FUp then
  begin
    SetEnable(True);
    FChecked := False;
    FState := FUp;
  end
  else if Value = FDisabled then
  begin
    SetEnable(False);
    FState := FDisabled;
  end
  else if Value = FCheckOn then
  begin
    SetEnable(True);
    FChecked := True;
    FState := FUp;
  end;
end;
{ @end $57EFC4 }

// @unit-initialization $57F0A8
// @unit-finalization $57F060
initialization
  RegisterGuiClass(TXButton);
end.
