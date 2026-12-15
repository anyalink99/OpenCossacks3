unit XGuiLayer;

interface

uses Classes, OSWGui, OSWScene, OSWSerializer, OSWTexture, XButton, XFont, XGuiScroll, XWideFont, OSWState, Types;

type
  TXGuiLayer = class(TOSWImageGuiControl) // @size $27C
  public
    FButtons: TXButtonCollection; // @offset $268
    FFonts: TXFontCollection; // @offset $26C
    FWideFonts: TXWideFontCollection; // @offset $270
    FDefaultCursorIndex: Integer; // @offset $274
    FScrollEnabled: Boolean; // @offset $278
    constructor Create(AOwner: TComponent); override; // @addr $5A9020 @slot $2C
    destructor Destroy; override; // @addr $5A9084
    function LoadFromFile(FileName: AnsiString): Boolean; virtual; // @addr $5A90AC @slot $170
    function SaveToFile(FileName: AnsiString): Boolean; virtual; // @addr $5A9140 @slot $174
    procedure LoadFromStructChild(Parser: TOSWParserStruct; Parent: TOSWBaseGuiControl); // @addr $5A91C4
    procedure LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean); override; // @addr $5A9488 @slot $D4
    procedure SaveToStructChild(Parser: TOSWParserStruct; Parent: TOSWBaseGuiControl); // @addr $5A9588
    procedure SaveToStruct(Parser: TOSWParserStruct); override; // @addr $5A9708 @slot $D8
    procedure SetButtonCollection(Value: TXButtonCollection); // @addr $5A9D14
    function GetHScroll: TXGuiHScroll; // @addr $5A9D1C
    function GetVScroll: TXGuiVScroll; // @addr $5A9D8C
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); override; // @addr $5A9DFC @slot $168
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $5A9748 @slot $98
    function ChildHAlign(Alignment: TOSWHAlign; Scroll: Boolean): Integer; override; // @addr $5A99F4 @slot $DC
    function ChildVAlign(Alignment: TOSWVAlign; Scroll: Boolean): Integer; override; // @addr $5A9B84 @slot $E0
  end;

implementation

uses XMaterialLibraryInterface;

{ @routine $5A9020 TXGuiLayer_Create }
constructor TXGuiLayer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FButtons := nil;
  FFonts := nil;
  FWideFonts := nil;
  FCursorByIndex := 0;
  FDefaultCursorIndex := 0;
  FScrollEnabled := False;
end;
{ @end $5A9020 }

{ @routine $5A9084 TXGuiLayer_Destroy }
destructor TXGuiLayer.Destroy;
begin
  inherited Destroy;
end;
{ @end $5A9084 }

{ @routine $5A90AC TXGuiLayer_LoadFromFile }
function TXGuiLayer.LoadFromFile(FileName: AnsiString): Boolean;
var
  Parser: TOSWParserEx;
begin
  Result := False;
  DeleteChildren;
  Parser := TOSWParserEx.Create;
  if Parser.LoadFromFile(FileName) then
  begin
    LoadFromStruct(Parser.GetSection(0), True);
    Result := True;
  end;
  Parser.Free;
end;
{ @end $5A90AC }

{ @routine $5A9140 TXGuiLayer_SaveToFile }
function TXGuiLayer.SaveToFile(FileName: AnsiString): Boolean;
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToFile(FileName);
  Parser.Free;
  Result := True;
end;
{ @end $5A9140 }

{ @routine $5A91C4 TXGuiLayer_LoadFromStructChild }
procedure TXGuiLayer.LoadFromStructChild(Parser: TOSWParserStruct; Parent: TOSWBaseGuiControl);
var
  Index: Integer;
  Control: TOSWBaseGuiControl;
  Item: TOSWParserStruct;
  ControlClass: TOSWBaseGuiControlClass;
  Name: AnsiString;
  Font: TXFontItem;
  WideFont: TXWideFontItem;
begin
  if Parser = nil then Exit;
  for Index := 0 to Parser.GetCount - 1 do
  begin
    Item := Parser.GetChildByIndex(Index);
    if Item.Name <> '*' then Continue;
    Name := Item.ReadAsString('name', '');
    if Name <> '' then
      Control := Parent.GetElementByName(Name)
    else
      Control := nil;
    if Control = nil then
    begin
      ControlClass := GetRegisterdGuiClass(Item.ReadAsString('class', ''));
      if ControlClass = nil then
        Continue;
      Control := TOSWBaseGuiControl(Parent.AddNewChild(ControlClass));
      Control.FName := Item.ReadAsString('name', '');
    end;
    Item := Item.GetChild('setup');
    if Item <> nil then
    begin
      Name := Item.ReadAsString('inherited', '');
      if Control is TXGuiLayer then
        with TXGuiLayer(Control) do
        begin
          SetButtonCollection(Self.FButtons);
          FFonts := Self.FFonts;
          FWideFonts := Self.FWideFonts;
        end;
      if Control is TOSWImageGuiControl then
        TOSWImageGuiControl(Control).SetMaterialLibrary(FButtons.MaterialLibraryInterface.MaterialLibrary);
      if Name <> '' then
        FButtons.SetupElement(Control, Name);
      Control.LoadFromStruct(Item, False);
      if Control is TOSWBaseGuiTextControl then
      begin
        if FWideFonts <> nil then
        begin
          WideFont := FWideFonts.GetItemByID(TOSWBaseGuiTextControl(Control).FFont);
          if WideFont <> nil then
            TOSWBaseGuiTextControl(Control).SetVectorFont(WideFont.GetFont);
        end;
        if (FFonts <> nil) and (TOSWBaseGuiTextControl(Control).FWideFont = nil) then
          with TOSWBaseGuiTextControl(Control) do
          begin
            Font := Self.FFonts.GetItemByName(FFont);
            if Font <> nil then
              SetBitmapFont(Font.Font);
          end;
      end;
      LoadFromStructChild(Item.GetChild('setup'), Control);
    end;
  end;
end;
{ @end $5A91C4 }

{ @routine $5A9488 TXGuiLayer_LoadFromStruct }
procedure TXGuiLayer.LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean);
var
  InheritedName: AnsiString;
  Template: TOSWParserEx;
begin
  if Reset then
  begin
    FDefaultCursorIndex := 0;
    DeleteChildren;
  end;
  if Parser <> nil then
  begin
    inherited LoadFromStruct(Parser, Reset);
    InheritedName := Parser.ReadAsString('Inherited', '');
    if InheritedName <> '' then
    begin
      Template := TOSWParserEx.Create;
      if Template.LoadFromFile(FInheritedLayout) then
        LoadFromStruct(Template.GetSection(0), False);
      Template.Free;
    end;
    LoadFromStructChild(Parser.GetChild('setup'), Self);
  end;
end;
{ @end $5A9488 }

{ @routine $5A9588 TXGuiLayer_SaveToStructChild }
procedure TXGuiLayer.SaveToStructChild(Parser: TOSWParserStruct; Parent: TOSWBaseGuiControl);
var
  Index: Integer;
  Control: TOSWBaseGuiControl;
  Item: TOSWParserStruct;
begin
  if Parser = nil then Exit;
  for Index := 0 to Parent.GetCount - 1 do
    if Parent.Get(Index) is TOSWBaseGuiControl then
    begin
      Control := Parent.Get(Index) as TOSWBaseGuiControl;
      if (Length(Control.FName) > 0) and (Control.FName[1] = '_') then Continue;
      Item := Parser.AddChild('*');
      Item.WriteAsString('name', Control.FName);
      Item.WriteAsString('class', Control.ClassName);
      Item := Item.AddChild('setup');
      Control.SaveToStruct(Item);
      SaveToStructChild(Item.AddChild('setup'), Control);
    end;
end;
{ @end $5A9588 }

{ @routine $5A9708 TXGuiLayer_SaveToStruct }
procedure TXGuiLayer.SaveToStruct(Parser: TOSWParserStruct);
begin
  if Parser <> nil then
  begin
    inherited SaveToStruct(Parser);
    SaveToStructChild(Parser.AddChild('setup'), Self);
  end;
end;
{ @end $5A9708 }

{ @routine $5A9748 TXGuiLayer_DoRender }
procedure TXGuiLayer.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  HScroll: TXGuiHScroll;
  VScroll: TXGuiVScroll;
  Previous, Bounds: TRect;
begin
  if FRenderDisabled then
  begin
    inherited DoRender(RCI, RenderSelf, RenderChildren);
    Exit;
  end;
  HScroll := GetHScroll;
  VScroll := GetVScroll;
  HScroll.SetVisible((FWidth > FLogicWidth) and FScrollEnabled);
  VScroll.SetVisible((FHeight > FLogicHeight) and FScrollEnabled);
  if HScroll.FVisible or VScroll.FVisible then
  begin
    DoLastAlphaScale;
    FPosition.SetCoordinate(0, AlignX);
    FPosition.SetCoordinate(1, AlignY);
    HScroll.SetLogicWidth(FLogicWidth);
    VScroll.SetLogicHeight(FLogicHeight);
    if RCI.IgnoreMaterials or FRenderDisabled then
    begin
      FRenderBounds.Left := 0;
      FRenderBounds.Top := 0;
      FRenderBounds.Right := -1;
      FRenderBounds.Bottom := -1;
      Exit;
    end;
    Bounds.Left := Round(FPosition.FCoords[0]);
    Bounds.Top := Round(FPosition.FCoords[1]);
    Bounds.Right := Round(Bounds.Left + FLogicWidth * FScreenScaleX);
    Bounds.Bottom := Round(Bounds.Top + FLogicHeight * FScreenScaleY);
    if ScissorModeCounter > 0 then
    begin
      Previous := ScissorRect;
      if not IntersectRect(Bounds, Bounds, Previous) then
      begin
        FRenderBounds.Left := 0;
        FRenderBounds.Top := 0;
        FRenderBounds.Right := -1;
        FRenderBounds.Bottom := -1;
        Exit;
      end;
    end;
    Previous := EnterScissorMode(Bounds, Scene);
    HScroll.FRenderDisabled := True;
    VScroll.FRenderDisabled := True;
    FRenderBounds := Bounds;
    DoSelfInternalRender(RCI);
    if RenderChildren and (GetCount > 0) then
      Self.RenderChildren(0, GetCount - 1, RCI);
    ExitScissorMode(Previous, Scene);
    HScroll.FRenderDisabled := False;
    VScroll.FRenderDisabled := False;
    if HScroll.FVisible then HScroll.DoRender(RCI, True, True);
    if VScroll.FVisible then VScroll.DoRender(RCI, True, True);
  end
  else inherited DoRender(RCI, RenderSelf, RenderChildren);
end;
{ @end $5A9748 }

{ @routine $5A99F4 TXGuiLayer_ChildHAlign }
function TXGuiLayer.ChildHAlign(Alignment: TOSWHAlign; Scroll: Boolean): Integer;
begin
  if ((FWidth > FLogicWidth) and Scroll) and FScrollEnabled then
  begin
    Result := 0;
    case Alignment of
      halLeft, halMiddle, halRight, halRightWidth: inherited ChildHAlign(Alignment, Scroll);
      halParentLeft: Result := Round(FPosition.FCoords[0] - GetHScroll.GetScrollPosition * (FWidth - FLogicWidth) * FScreenScaleX);
      halParentMiddle: Result := Round(FPosition.FCoords[0] + (FWidth div 2) * FScreenScaleX - GetHScroll.GetScrollPosition * (FWidth - FLogicWidth) * FScreenScaleX);
      halParentRight: Result := Round(FPosition.FCoords[0] + FWidth * FScreenScaleX - GetHScroll.GetScrollPosition * (FWidth - FLogicWidth) * FScreenScaleX);
      halParentRightWidth: Result := Round(FPosition.FCoords[0] + FWidth * FScreenScaleX - GetHScroll.GetScrollPosition * (FWidth - FLogicWidth) * FScreenScaleX);
    end;
  end
  else
    Result := inherited ChildHAlign(Alignment, Scroll);
end;
{ @end $5A99F4 }

{ @routine $5A9B84 TXGuiLayer_ChildVAlign }
function TXGuiLayer.ChildVAlign(Alignment: TOSWVAlign; Scroll: Boolean): Integer;
begin
  if ((FHeight > FLogicHeight) and Scroll) and FScrollEnabled then
  begin
    Result := 0;
    case Alignment of
      valTop, valMiddle, valBottom, valBottomHeight: inherited ChildVAlign(Alignment, Scroll);
      valParentTop: Result := Round(FPosition.FCoords[1] - GetVScroll.GetScrollPosition * (FHeight - FLogicHeight) * FScreenScaleY);
      valParentMiddle: Result := Round(FPosition.FCoords[1] + (FHeight div 2) * FScreenScaleY - GetVScroll.GetScrollPosition * (FHeight - FLogicHeight) * FScreenScaleY);
      valParentBottom: Result := Round(FPosition.FCoords[1] + FHeight * FScreenScaleY - GetVScroll.GetScrollPosition * (FHeight - FLogicHeight) * FScreenScaleY);
      valParentBottomHeight: Result := Round(FPosition.FCoords[1] + FHeight * FScreenScaleY - GetVScroll.GetScrollPosition * (FHeight - FLogicHeight) * FScreenScaleY);
    end;
  end
  else
    Result := inherited ChildVAlign(Alignment, Scroll);
end;
{ @end $5A9B84 }

{ @routine $5A9D14 TXGuiLayer_SetButtonCollection }
procedure TXGuiLayer.SetButtonCollection(Value: TXButtonCollection);
begin
  FButtons := Value;
end;
{ @end $5A9D14 }

{ @routine $5A9D1C TXGuiLayer_GetHScroll }
function TXGuiLayer.GetHScroll: TXGuiHScroll;
begin
  Result := TXGuiHScroll(ChildElementByName('_hs'));
  if Result = nil then
  begin
    Result := TXGuiHScroll(AddNewChild(TXGuiHScroll));
    Result.FName := '_hs';
    Result.FHorizontalAlignment := halParentLeft;
    Result.FVerticalAlignment := valParentBottomHeight;
    Result.SetMaterialLibrary(GetMaterialLibrary);
    Result.FAllowScroll := False;
  end;
end;
{ @end $5A9D1C }

{ @routine $5A9D8C TXGuiLayer_GetVScroll }
function TXGuiLayer.GetVScroll: TXGuiVScroll;
begin
  Result := TXGuiVScroll(ChildElementByName('_vs'));
  if Result = nil then
  begin
    Result := TXGuiVScroll(AddNewChild(TXGuiVScroll));
    Result.FName := '_vs';
    Result.FHorizontalAlignment := halParentRightWidth;
    Result.FVerticalAlignment := valParentTop;
    Result.SetMaterialLibrary(GetMaterialLibrary);
    Result.FAllowScroll := False;
  end;
end;
{ @end $5A9D8C }

{ @routine $5A9DFC TXGuiLayer_SetMaterialLibrary }
procedure TXGuiLayer.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  inherited SetMaterialLibrary(Value);
  GetHScroll.SetMaterialLibrary(Value);
  GetVScroll.SetMaterialLibrary(Value);
end;
{ @end $5A9DFC }

// @unit-initialization $5A9E60
// @unit-finalization $5A9E30
initialization
  RegisterGuiClass(TXGuiLayer);
end.
