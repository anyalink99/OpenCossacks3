unit XGuiLayer;
{$I oc3.inc}

{ The game's GUI layer control (native unit XGuiLayer, RTTI/IDR unit name): TXGuiLayer (VMT 0x5A8E74, parent
  OSWGui.TOSWImageGuiControl, InstanceSize 0x27C). Ported from this repository's decomp/ recovery and the
  disassembly of decomp/game-g/cossacks.exe.

  Virtual slots of TXGuiLayer (VMT index: own implementation / introducing implementation):
    11 Create                                   38 DoRender      (OSWScene 0x4CBF58)
    53 load from a parser struct (OSWGui 0x8689D0)  54 save to a parser struct (OSWGui 0x868E68)
    55 horizontal align position (OSWGui 0x868580)  56 vertical align position (OSWGui 0x868674)
    90 set material library (OSWGui 0x86C830)       92 load from file (new)   93 save to file (new) }

interface

uses
  D7Math, Classes, Types, OSWMisc, OSWScene, OSWTexture, OSWGui, OSWSerializer, XButton, XFont, XWideFont, XGuiScroll;

type
  TXGuiLayer = class(TOSWImageGuiControl)
  public { t5c: written by XProject }
    FButtons: TXButtonCollection;                       { 268 button styles }
    FFonts: TXFontCollection;                           { 26C bitmap fonts }
    FWideFonts: TXWideFontCollection;                   { 270 wide fonts }
    FDefaultCursorIndex: Integer;                       { 274 }
    FScrollBars: Boolean;                               { 278 }
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override;
    procedure Sub_008689D0(Struct: TOSWParserStruct; Reset: Boolean); override;
    procedure Sub_00868E68(Struct: TOSWParserStruct); override;
    function Sub_00868580(Align: TOSWHAlign; Visible: Boolean): Integer; override;
    function Sub_00868674(Align: TOSWVAlign; Visible: Boolean): Integer; override;
    procedure Sub_0086C830(Value: TOSWMaterialLibrary); override;
    function Sub_005A90AC(const FileName: AnsiString): Boolean; virtual;
    function Sub_005A9140(const FileName: AnsiString): Boolean; virtual;
    { non-virtual }
    procedure Sub_005A91C4(Struct: TOSWParserStruct; Parent: TOSWBaseGuiControl);
    procedure Sub_005A9588(Struct: TOSWParserStruct; Parent: TOSWBaseSceneObject);
    procedure Sub_005A9D14(Value: TXButtonCollection);
    function Sub_005A9D1C: TXGuiHScroll;
    function Sub_005A9D8C: TXGuiVScroll;
    property Buttons: TXButtonCollection read FButtons write Sub_005A9D14;
    property Fonts: TXFontCollection read FFonts write FFonts;
    property WideFonts: TXWideFontCollection read FWideFonts write FWideFonts;
    property DefaultCursorIndex: Integer read FDefaultCursorIndex write FDefaultCursorIndex;
    property ScrollBars: Boolean read FScrollBars write FScrollBars;
  end;

implementation

{ 0x5A9020 }
constructor TXGuiLayer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FButtons := nil;
  FFonts := nil;
  FWideFonts := nil;
  FCursor := 0;
  FDefaultCursorIndex := 0;
  FScrollBars := False;
end;

{ 0x5A9084 }
destructor TXGuiLayer.Destroy;
begin
  inherited Destroy;
end;

{ 0x5A90AC: slot 92, clears the children (slot 30) and loads the layer from a parser file }
function TXGuiLayer.Sub_005A90AC(const FileName: AnsiString): Boolean;
var
  Parser: TOSWParserEx;
begin
  Result := False;
  Sub_004C9A64;
  Parser := TOSWParserEx.Create;
  if Parser.Sub_008990CC(FileName) then
  begin
    Sub_008689D0(Parser.Sub_008990A4(0), True);
    Result := True;
  end;
  Parser.Free;
end;

{ 0x5A9140: slot 93, saves the layer to a parser file }
function TXGuiLayer.Sub_005A9140(const FileName: AnsiString): Boolean;
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  Sub_00868E68(Parser.Sub_00899DBC(nil, '', '', ''));
  Parser.Sub_0089940C(FileName);
  Parser.Free;
  Result := True;
end;

{ 0x5A91C4: creates / sets up the child controls described by the '*' structs of Struct under Parent }
procedure TXGuiLayer.Sub_005A91C4(Struct: TOSWParserStruct; Parent: TOSWBaseGuiControl);
var
  I, N: Integer;
  Node: TOSWParserStruct;
  Name, InheritedName: AnsiString;
  Ctl: TOSWBaseGuiControl;
  GuiClass: TOSWSceneObjectClass;
  WideItem: TXWideFontItem;
  FontItem: TXFontItem;
begin
  if Struct = nil then
    Exit;
  N := Struct.Sub_008959B0;
  for I := 0 to N - 1 do
  begin
    Node := Struct.Sub_00895D5C(I);
    if Node.FName <> '*' then
      Continue;
    Name := Node.Sub_00896BAC('name', '');
    if Name <> '' then
      Ctl := TOSWBaseGuiControl(Parent.Sub_00869D10(Name))
    else
      Ctl := nil;
    if Ctl = nil then
    begin
      GuiClass := TOSWSceneObjectClass(Sub_00867F78(Node.Sub_00896BAC('class', '')));
      if GuiClass = nil then
        Continue;
      Ctl := TOSWBaseGuiControl(Parent.Sub_004C9EE4(GuiClass));
      Ctl.GuiName := Node.Sub_00896BAC('name', '');
    end;
    Node := Node.Sub_008959F8('setup');
    if Node = nil then
      Continue;
    InheritedName := Node.Sub_00896BAC('inherited', '');
    if Ctl is TXGuiLayer then
    begin
      TXGuiLayer(Ctl).Sub_005A9D14(FButtons);
      TXGuiLayer(Ctl).FFonts := FFonts;
      TXGuiLayer(Ctl).FWideFonts := FWideFonts;
    end;
    if Ctl is TOSWImageGuiControl then
      TOSWImageGuiControl(Ctl).Sub_0086C830(FButtons.Material.MaterialLibrary);
    if InheritedName <> '' then
      FButtons.Sub_0057E844(Ctl, InheritedName);
    Ctl.Sub_008689D0(Node, False);
    if Ctl is TOSWBaseGuiTextControl then
    begin
      if FWideFonts <> nil then
      begin
        WideItem := FWideFonts.Sub_005A566C(TOSWBaseGuiTextControl(Ctl).FontName);
        if WideItem <> nil then
          TOSWBaseGuiTextControl(Ctl).Sub_0086BF40(WideItem.GetFont);
      end;
      if FFonts <> nil then
        if TOSWBaseGuiTextControl(Ctl).SpaceText = nil then
        begin
          FontItem := FFonts.Sub_005A4734(TOSWBaseGuiTextControl(Ctl).FontName);
          if FontItem <> nil then
            TOSWBaseGuiTextControl(Ctl).Sub_0086BF38(FontItem.Font);
        end;
    end;
    Sub_005A91C4(Node.Sub_008959F8('setup'), Ctl);
  end;
end;

{ 0x5A9488: slot 53 }
procedure TXGuiLayer.Sub_008689D0(Struct: TOSWParserStruct; Reset: Boolean);
var
  S: AnsiString;
  Parser: TOSWParserEx;
begin
  if Reset then
  begin
    FDefaultCursorIndex := 0;
    Sub_004C9A64;
  end;
  if Struct <> nil then
  begin
    inherited Sub_008689D0(Struct, Reset);
    S := Struct.Sub_00896BAC('Inherited', '');
    if S <> '' then
    begin
      Parser := TOSWParserEx.Create;
      if Parser.Sub_008990CC(FInherited) then
        Sub_008689D0(Parser.Sub_008990A4(0), False);
      Parser.Free;
    end;
    Sub_005A91C4(Struct.Sub_008959F8('setup'), Self);
  end;
end;

{ 0x5A9588: writes the children of Parent (except the internal '_' ones) as '*' structs }
procedure TXGuiLayer.Sub_005A9588(Struct: TOSWParserStruct; Parent: TOSWBaseSceneObject);
var
  I, N: Integer;
  Ctl: TOSWBaseGuiControl;
  Node: TOSWParserStruct;
begin
  if Struct = nil then
    Exit;
  N := Parent.Sub_004C9D90;
  for I := 0 to N - 1 do
    if Parent.Sub_004C9D70(I) is TOSWBaseGuiControl then
    begin
      Ctl := Parent.Sub_004C9D70(I) as TOSWBaseGuiControl;
      if (Length(Ctl.GuiName) > 0) and (Ctl.GuiName[1] = '_') then
        Continue;
      Node := Struct.Sub_00895430('*');
      Node.Sub_008971C4('name', Ctl.GuiName);
      Node.Sub_008971C4('class', Ctl.ClassName);
      Node := Node.Sub_00895430('setup');
      Ctl.Sub_00868E68(Node);
      Sub_005A9588(Node.Sub_00895430('setup'), Ctl);
    end;
end;

{ 0x5A9708: slot 54 }
procedure TXGuiLayer.Sub_00868E68(Struct: TOSWParserStruct);
begin
  if Struct = nil then
    Exit;
  inherited Sub_00868E68(Struct);
  Sub_005A9588(Struct.Sub_00895430('setup'), Self);
end;

{ 0x5A9748: slot 38, renders the layer clipped to its logic size with scroll bars }
procedure TXGuiLayer.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  HS: TXGuiHScroll;
  VS: TXGuiVScroll;
  R, Old: TRect;
  P: TOSWCoordinates;
begin
  if FNoScreenRect then
  begin
    inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
    Exit;
  end;
  HS := Sub_005A9D1C;
  VS := Sub_005A9D8C;
  HS.Visible := (FWidth > FLogicWidth) and FScrollBars;
  VS.Visible := (FHeight > FLogicHeight) and FScrollBars;
  if HS.Visible or VS.Visible then
  begin
    Sub_00869264;
    Position.X := Sub_00868138;
    Position.Y := Sub_0086835C;
    HS.Sub_008687C0(FLogicWidth);
    VS.Sub_008687C8(FLogicHeight);
    if rci.ignoreMaterials or FNoScreenRect then
    begin
      FScreenRect.Left := 0;
      FScreenRect.Top := 0;
      FScreenRect.Right := -1;
      FScreenRect.Bottom := -1;
      Exit;
    end;
    P := Position;
    R.Left := Round(P.X);
    R.Top := Round(P.Y);
    R.Right := Round(FLogicWidth * FAbsoluteScaleX + R.Left);
    R.Bottom := Round(FLogicHeight * FAbsoluteScaleY + R.Top);
    if Sub_00867DC4 > 0 then
    begin
      Sub_00867F14(Old);
      if not IntersectRect(R, R, Old) then
      begin
        FScreenRect.Left := 0;
        FScreenRect.Top := 0;
        FScreenRect.Right := -1;
        FScreenRect.Bottom := -1;
        Exit;
      end;
    end;
    Sub_00867DCC(R, FScene, Old);
    HS.FNoScreenRect := True;
    VS.FNoScreenRect := True;
    FScreenRect := R;
    Sub_008691C0(rci);
    if ARenderChildren and (Sub_004C9D90 > 0) then
      Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
    Sub_00867E84(Old, FScene);
    HS.FNoScreenRect := False;
    VS.FNoScreenRect := False;
    if HS.Visible then
      HS.Sub_004CBF58(rci, True, True);
    if VS.Visible then
      VS.Sub_004CBF58(rci, True, True);
  end
  else
    inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
end;

{ 0x5A99F4: slot 55. Alignments 0..3 call the inherited routine and answer 0 (as the game does). }
function TXGuiLayer.Sub_00868580(Align: TOSWHAlign; Visible: Boolean): Integer;
var
  W: Integer;
begin
  W := FWidth;
  if (W > FLogicWidth) and Visible and FScrollBars then
  begin
    Result := 0;
    case Ord(Align) of
      0..3:
        inherited Sub_00868580(Align, Visible);
      4:
        Result := Round(KeepExt(Position.X) - Sub_005A9D1C.Sub_005A8C14 * (FWidth - FLogicWidth) * FAbsoluteScaleX);
      6:
        Result := Round(KeepExt(W div 2) * FAbsoluteScaleX + Position.X
          - Sub_005A9D1C.Sub_005A8C14 * (FWidth - FLogicWidth) * FAbsoluteScaleX);
      5, 7:
        Result := Round(KeepExt(W) * FAbsoluteScaleX + Position.X
          - Sub_005A9D1C.Sub_005A8C14 * (FWidth - FLogicWidth) * FAbsoluteScaleX);
    end;
  end
  else
    Result := inherited Sub_00868580(Align, Visible);
end;

{ 0x5A9B84: slot 56 }
function TXGuiLayer.Sub_00868674(Align: TOSWVAlign; Visible: Boolean): Integer;
var
  H: Integer;
begin
  H := FHeight;
  if (H > FLogicHeight) and Visible and FScrollBars then
  begin
    Result := 0;
    case Ord(Align) of
      0..3:
        inherited Sub_00868674(Align, Visible);
      4:
        Result := Round(KeepExt(Position.Y) - Sub_005A9D8C.Sub_005A8C14 * (FHeight - FLogicHeight) * FAbsoluteScaleY);
      6:
        Result := Round(KeepExt(H div 2) * FAbsoluteScaleY + Position.Y
          - Sub_005A9D8C.Sub_005A8C14 * (FHeight - FLogicHeight) * FAbsoluteScaleY);
      5, 7:
        Result := Round(KeepExt(H) * FAbsoluteScaleY + Position.Y
          - Sub_005A9D8C.Sub_005A8C14 * (FHeight - FLogicHeight) * FAbsoluteScaleY);
    end;
  end
  else
    Result := inherited Sub_00868674(Align, Visible);
end;

{ 0x5A9D14 }
procedure TXGuiLayer.Sub_005A9D14(Value: TXButtonCollection);
begin
  FButtons := Value;
end;

{ 0x5A9D1C: the horizontal scroll bar child '_hs' (created on demand) }
function TXGuiLayer.Sub_005A9D1C: TXGuiHScroll;
begin
  Result := TXGuiHScroll(Sub_00869C40('_hs'));
  if Result = nil then
  begin
    Result := TXGuiHScroll(Sub_004C9EE4(TXGuiHScroll));
    Result.GuiName := '_hs';
    Result.FHAlign := halParentLeft;
    Result.FVAlign := valParentBottomHeight;
    Result.Sub_0086C830(Sub_0086C8C4);
    Result.FAllowScroll := False;
  end;
end;

{ 0x5A9D8C: the vertical scroll bar child '_vs' (created on demand) }
function TXGuiLayer.Sub_005A9D8C: TXGuiVScroll;
begin
  Result := TXGuiVScroll(Sub_00869C40('_vs'));
  if Result = nil then
  begin
    Result := TXGuiVScroll(Sub_004C9EE4(TXGuiVScroll));
    Result.GuiName := '_vs';
    Result.FHAlign := halParentRightWidth;
    Result.FVAlign := valParentTop;
    Result.Sub_0086C830(Sub_0086C8C4);
    Result.FAllowScroll := False;
  end;
end;

{ 0x5A9DFC: slot 90 }
procedure TXGuiLayer.Sub_0086C830(Value: TOSWMaterialLibrary);
begin
  inherited Sub_0086C830(Value);
  Sub_005A9D1C.Sub_0086C830(Value);
  Sub_005A9D8C.Sub_0086C830(Value);
end;

initialization
  { 0x5A9E60 }
  Sub_00867F3C(TXGuiLayer);

finalization
  { 0x5A9E30: nothing }

end.
