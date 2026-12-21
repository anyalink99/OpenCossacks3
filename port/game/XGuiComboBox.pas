unit XGuiComboBox;

{$I oc3.inc}

{ List box and combo box gui controls of the native unit XGuiComboBox (code $005F486C..$005F659C of the game image),
  translated literally from the disassembly of the game.
  - TXGuiListTab (VMT 0x5F4448, InstanceSize $1C): a column of a list box row (items are split at #9).
  - TXGuiListBox (VMT 0x5F44A4, InstanceSize $2B8): rows of an AnsiString TStringList or a WSDLIntf.TWideStrings
    (FField1018), a vertical TXGuiScroll child, selection / hover highlight materials.
  - TXGuiComboBox (VMT 0x5F469C, InstanceSize $278): a caption control owning a drop-down TXGuiListBox child; the
    dropped combo box is the unit global G009043D4 (0x9043D4), rendered last by XGui (Sub_005F639C).
  Both control classes are registered with OSWGui at initialization. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWGui, OSWScene, OSWPersistentClasses, OSWTexture, OSWSpaceText,
  XGuiScroll;

type
  TXGuiListTab = class(TObject)
  public
    FColor: TVector;                             { 04 }
    FWidth: Integer;                             { 14 }
    FTabStyle: Byte;                             { 18 0 tsText, 1 tsImage (library material name) }
  end;

  TXGuiListBox = class(TOSWImageGuiControl)
  public
    FUnknown264: Integer;                        { 264 no access in any build }
    FField0761: TOSWMaterial;                    { 268 selection material }
    FField0387: TOSWMaterial;                    { 26C hover material }
    FItems: TObject;                             { 270 TStringList, or TWideStrings if FField1018 }
    FField1010: Integer;                         { 274 visible rows }
    FTopIndex: Integer;                          { 278 }
    FRowHeight: Integer;                         { 27C }
    FItemIndex: Integer;                         { 280 }
    FOnChange: TNotifyEvent;                     { 288 }
    FField0489: Byte;                            { 290 hover mode: 1 text colour, 2 material, 3 both }
    FField0386: Integer;                         { 294 hover row }
    FField0385: TVector;                         { 298 hover text colour }
    FScrollBar: TXGuiScroll;                     { 2A8 }
    FComboBox: TOSWImageGuiControl;              { 2AC TXGuiComboBox owning the list }
    FTabs: TPersistentObjectList;                { 2B0 TXGuiListTab (owned) }
    FField1018: Boolean;                         { 2B4 wide items }
    constructor Create(AOwner: TComponent); override;                                    { 0x5F4874 }
    destructor Destroy; override;                                                        { 0x5F49A8 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x5F55A4 }
    procedure Sub_008687C8(Value: Integer); override;                                    { 0x5F4A3C }
    procedure Sub_00869254(var rci: TRenderContextInfo); override;                       { 0x5F5258 }
    procedure Sub_00869ACC; override;                                                    { 0x5F60B8 }
    procedure Sub_00869F38(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer); override; { 0x5F4AB8 }
    procedure Sub_00869FE8(Shift: TShiftState; X, Y: Integer); override;                 { 0x5F4B5C }
    procedure Sub_00869F6C(Shift: TShiftState; X, Y: Integer); override;                 { 0x5F4B24 }
    procedure Sub_00869FBC(Shift: TShiftState; X, Y: Integer); override;                 { 0x5F4B94 }
    procedure Sub_0086C830(Value: TOSWMaterialLibrary); override;                        { 0x5F4A00 }
    procedure Sub_005F4A6C(Sender: TObject);                                             { scroll bar changed }
    function Sub_005F4BB8(Y: Integer): Integer;                                          { row at a y }
    procedure Sub_005F4C34(var rci: TRenderContextInfo; Color: TVector; X, Y: Single; S: AnsiString);
    procedure Sub_005F4E54(var rci: TRenderContextInfo; Color: TVector; X, Y: Single; S: WideString);
    procedure Sub_005F5088(var rci: TRenderContextInfo; Material: TOSWMaterial; Row: Integer);  { row highlight }
    procedure Sub_005F5608(Value: Integer);                                              { set visible rows }
    procedure Sub_005F565C(Value: Integer);                                              { set row height }
    procedure Sub_005F5674(Value: Integer);                                              { set top index }
    procedure Sub_005F56B8(Value: Integer);                                              { set item index (clamped) }
    procedure Sub_005F56FC(Value: Integer);                                              { set item index }
    procedure Sub_005F5728(const S: AnsiString; AObject: TObject);                       { add }
    procedure Sub_005F57B8(const S: WideString; AObject: TObject);                       { add wide }
    procedure Sub_005F5848;                                                              { clear }
    procedure Sub_005F5898(Index: Cardinal);                                             { delete }
    function Sub_005F5968(Index: Integer): AnsiString;                                   { item }
    function Sub_005F5A04(Index: Integer): WideString;                                   { item wide }
    function Sub_005F5AA0(Index: Integer): TObject;                                      { item object }
    function Sub_005F5AE4: Integer;                                                      { count }
    procedure Sub_005F5B08(const S: AnsiString; AObject: TObject; Index: Integer);       { insert }
    procedure Sub_005F5BD8(const S: WideString; AObject: TObject; Index: Integer);       { insert wide }
    function Sub_005F5CA8(const S: AnsiString): Integer;                                 { index of }
    function Sub_005F5D1C(const S: WideString): Integer;                                 { index of wide }
    function Sub_005F5D90(ATag: Integer): Integer;                                       { index of object }
    procedure Sub_005F5DB4(Index: Integer; const S: AnsiString);                         { set item }
    procedure Sub_005F5E38(Index: Integer; const S: WideString);                         { set item wide }
    procedure Sub_005F5EBC(Index: Integer; ATag: Integer);                               { set item object }
    procedure Sub_005F5F04(Value: Boolean);                                              { set wide mode }
    function Sub_005F606C(const AColor: TVector; AWidth: Integer; ATabStyle: Boolean): TXGuiListTab;  { add tab }
    procedure Sub_005F6128;                                                              { clear tabs }
    procedure Sub_005F6134(Index: Cardinal);                                             { delete tab }
    function Sub_005F616C: Integer;                                                      { tab count }
    function Sub_005F6178(Index: Cardinal): TXGuiListTab;                                { tab }
  end;

  TXGuiComboBox = class(TOSWImageGuiControl)
  public
    FUnknown264: Integer;                        { 264 }
    FListBox: TXGuiListBox;                      { 268 }
    FOnChange: TNotifyEvent;                     { 270 }
    constructor Create(AOwner: TComponent); override;                                    { 0x5F61B4 }
    destructor Destroy; override;                                                        { 0x5F6268 }
    procedure Sub_00869254(var rci: TRenderContextInfo); override;                       { 0x5F63D0 }
    procedure Sub_00869F38(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer); override; { 0x5F6470 }
    procedure Sub_0086A018(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer); override; { 0x5F64A0 }
    procedure Sub_0086BF38(Value: TOSWUpdateAbleComponent); override;                    { 0x5F64C8 }
    procedure Sub_0086BF40(Value: TOSWSpaceText); override;                              { 0x5F64EC }
    procedure Sub_0086C830(Value: TOSWMaterialLibrary); override;                        { 0x5F6510 }
    { slot 92 (+$170), 0x5F639C: render the dropped list }
    procedure Sub_005F639C(var rci: TRenderContextInfo); virtual;
    procedure Sub_005F629C;                                                              { close up }
    procedure Sub_005F62C0;                                                              { drop down }
    function Sub_005F6390: Boolean;                                                      { dropped }
    procedure Sub_005F64A8(Sender: TObject);                                             { list box changed }
  end;

const
  { 0x8F7964 }
  Var_008F7964: array[0..1] of AnsiString = ('tsText', 'tsImage');

var
  G009043D4: TXGuiComboBox;                      { the dropped combo box }

function Sub_005F486C: TXGuiComboBox;

implementation

uses
  StrUtils, Types, Math, OSWGeometry, OSWState, OSWOpenGL, WSDLIntf;

{ 0x5F486C }
function Sub_005F486C: TXGuiComboBox;
begin
  Result := G009043D4;
end;

{ ---------------------------------------------------------------- TXGuiListBox }

{ 0x5F4874 }
constructor TXGuiListBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTabs := TPersistentObjectList.Create;
  FField0761 := TOSWMaterial.Create(nil);
  FField0761.FRegUserEnabled := False;
  FField0761.FNotifyTexEnabled := False;
  FField0387 := TOSWMaterial.Create(nil);
  FField0387.FRegUserEnabled := False;
  FField0387.FNotifyTexEnabled := False;
  FEvents := FEvents + [ceMouse];
  FField1018 := False;
  FItems := TStringList.Create;
  FField1010 := 8;
  FTopIndex := 0;
  FRowHeight := $D;
  FItemIndex := -1;
  FField0386 := -1;
  { the game creates a vertical scroll bar here (class reference 0x5A80A8, as for the '_vs' bar of XGuiLayer) }
  FScrollBar := TXGuiScroll(Sub_004C9EE4(TXGuiVScroll));
  FScrollBar.SetVisible(False);
  FScrollBar.FNoScreenRect := True;
  FScrollBar.FOnChange := Sub_005F4A6C;
  FScrollBar.FHAlign := halParentRightWidth;
  FScrollBar.FVAlign := valParentTop;
end;

{ 0x5F49A8 }
destructor TXGuiListBox.Destroy;
begin
  Sub_005F6128;
  FTabs.Free;
  FItems.Free;
  FField0761.Free;
  FField0387.Free;
  inherited Destroy;
end;

{ 0x5F4A00 }
procedure TXGuiListBox.Sub_0086C830(Value: TOSWMaterialLibrary);
begin
  inherited Sub_0086C830(Value);
  FField0761.SetMaterialLibrary(Value);
  FField0387.SetMaterialLibrary(Value);
  FScrollBar.Sub_0086C830(Value);
end;

{ 0x5F4A3C }
procedure TXGuiListBox.Sub_008687C8(Value: Integer);
begin
  inherited Sub_008687C8(Value);
  FScrollBar.Sub_008687C8(Value);
  FScrollBar.FHeight := Value;
end;

{ 0x5F4A6C }
procedure TXGuiListBox.Sub_005F4A6C(Sender: TObject);
begin
  Sub_005F5674(Sub_004A6A5C((Sub_005F5AE4 - FField1010) * TXGuiScroll(Sender).Sub_005A8C14));
end;

{ 0x5F4AB8 }
procedure TXGuiListBox.Sub_00869F38(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer);
begin
  FItemIndex := Sub_005F4BB8(Y);
  if Assigned(FOnChange) then FOnChange(Self);
  if FComboBox <> nil then TXGuiComboBox(FComboBox).Sub_005F629C;
  Sub_00867DA4(Self, 10);
  inherited Sub_00869F38(Shift, Button, X, Y);
end;

{ 0x5F4B24 }
procedure TXGuiListBox.Sub_00869F6C(Shift: TShiftState; X, Y: Integer);
begin
  FField0386 := Sub_005F4BB8(Y);
  inherited Sub_00869F6C(Shift, X, Y);
end;

{ 0x5F4B5C }
procedure TXGuiListBox.Sub_00869FE8(Shift: TShiftState; X, Y: Integer);
begin
  FField0386 := Sub_005F4BB8(Y);
  inherited Sub_00869FE8(Shift, X, Y);
end;

{ 0x5F4B94 }
procedure TXGuiListBox.Sub_00869FBC(Shift: TShiftState; X, Y: Integer);
begin
  FField0386 := -1;
  inherited Sub_00869FBC(Shift, X, Y);
end;

{ 0x5F4BB8 }
function TXGuiListBox.Sub_005F4BB8(Y: Integer): Integer;
var
  R: Integer;
begin
  Y := Y + FTextOffsetY;
  R := Sub_004A698C((Y - FPosition.FCoords[1]) / (FRowHeight * FAbsoluteScaleY)) + FTopIndex;
  if R < FTopIndex then
    R := FTopIndex
  else if R > FTopIndex + FField1010 - 1 then
    R := FTopIndex + FField1010 - 1;
  if R < 0 then
    R := -1
  else if R >= Sub_005F5AE4 then
    R := Sub_005F5AE4 - 1;
  Result := R;
end;

{ 0x5F4C34: one row, split into the tab columns at #9 }
procedure TXGuiListBox.Sub_005F4C34(var rci: TRenderContextInfo; Color: TVector; X, Y: Single; S: AnsiString);
var
  J, E, Start: Integer;
  V2: TVector;
  It: TXGuiListTab;
  LM: TOSWLibMaterial;
begin
  if FTabs.Count > 0 then
  begin
    J := 0;
    Start := 1;
    E := PosEx(#9, S, 1);
    while (Length(S) >= E) and (Start < Length(S)) do
    begin
      if E < 1 then E := Length(S) + 1;
      It := Sub_005F6178(J);
      V2[0] := It.FColor[0] * Color[0];
      V2[1] := It.FColor[1] * Color[1];
      V2[2] := It.FColor[2] * Color[2];
      V2[3] := It.FColor[3] * Color[3];
      if It.FTabStyle = 0 then
        Sub_0086B018(rci, V2, X, Y, Copy(S, Start, E - Start), It.FWidth, FRowHeight, nil)
      else
      begin
        LM := Sub_0086C8C4.FMaterials.Sub_004F0D48(Copy(S, Start, E - Start));
        if LM <> nil then
          Sub_0086CA14(rci, LM, V2, FTextOffsetX + X, FTextOffsetY + Y, It.FWidth, FRowHeight);
      end;
      X := It.FWidth + X;
      Start := E + 1;
      E := PosEx(#9, S, Start);
      Inc(J);
      if J >= FTabs.Count then J := FTabs.Count - 1;
    end;
  end
  else
    Sub_0086B018(rci, Color, X, Y, S, -1, FRowHeight, nil);
end;

{ 0x5F4E54 }
procedure TXGuiListBox.Sub_005F4E54(var rci: TRenderContextInfo; Color: TVector; X, Y: Single; S: WideString);
var
  J, E, Start: Integer;
  V2: TVector;
  It: TXGuiListTab;
  LM: TOSWLibMaterial;
begin
  if FTabs.Count > 0 then
  begin
    J := 0;
    Start := 1;
    E := Sub_0053E038(#9, S, 1);
    while (Length(S) >= E) and (Start < Length(S)) do
    begin
      if E < 1 then E := Length(S) + 1;
      It := Sub_005F6178(J);
      V2[0] := It.FColor[0] * Color[0];
      V2[1] := It.FColor[1] * Color[1];
      V2[2] := It.FColor[2] * Color[2];
      V2[3] := It.FColor[3] * Color[3];
      if It.FTabStyle = 0 then
        Sub_0086B35C(rci, V2, X, Y, Sub_0053E0A4(S, Start, E - Start), It.FWidth, FRowHeight, nil)
      else
      begin
        LM := Sub_0086C8C4.FMaterials.Sub_004F0D48(AnsiString(Sub_0053E0A4(S, Start, E - Start)));
        if LM <> nil then
          Sub_0086CA14(rci, LM, V2, FTextOffsetX + X, FTextOffsetY + Y, It.FWidth, FRowHeight);
      end;
      X := It.FWidth + X;
      Start := E + 1;
      E := Sub_0053E038(#9, S, Start);
      Inc(J);
      if J >= FTabs.Count then J := FTabs.Count - 1;
    end;
  end
  else
    Sub_0086B35C(rci, Color, X, Y, S, -1, FRowHeight, nil);
end;

{ 0x5F5088 }
procedure TXGuiListBox.Sub_005F5088(var rci: TRenderContextInfo; Material: TOSWMaterial; Row: Integer);
var
  Col: TVector;
begin
  if Row < FTopIndex then Exit;
  if Row > Min(FTopIndex + FField1010 - 1, Sub_005F5AE4 - 1) then Exit;
  Row := -(Row - FTopIndex) * FRowHeight + FTextOffsetY;
  Material.Sub_004EF810(rci);
  if 1.0 - EPSILON > FAbsoluteBlend then
  begin
    rci.GLStates.Sub_0088F0F0(stBlend);
    rci.GLStates.Sub_0088F0F0(stAlphaTest);
    rci.GLStates.Sub_0088FB78(Byte(6), Byte(7));
    rci.GLStates.Sub_0088FC8C($408, $1602);
    if Material.FLibMaterial <> nil then
      Col := Material.FLibMaterial.FMaterial.FFrontProperties.FDiffuse.FColor
    else
      Col := Material.FFrontProperties.FDiffuse.FColor;
    Col[3] := Col[3] * FAbsoluteBlend;
    glColor4fv(@Col);
  end;
  glBegin(7);
  glTexCoord2f(0, 0);
  glVertex2f(0, Row);
  glTexCoord2f(0, -1);
  glVertex2f(0, Row - FRowHeight);
  glTexCoord2f(1, -1);
  glVertex2f(FWidth, Row - FRowHeight);
  glTexCoord2f(1, 0);
  glVertex2f(FWidth, Row);
  glEnd;
  Material.Sub_004EFAFC(rci);
end;

{ 0x5F5258 }
procedure TXGuiListBox.Sub_00869254(var rci: TRenderContextInfo);
var
  X, Y, I, Hi: Integer;
  Clip: Boolean;
  R, C: TRect;
  Col: TVector;
begin
  inherited Sub_00869254(rci);
  if (FBitmapFont = nil) and (FSpaceText = nil) then Exit;
  if (gbsBlinkColor in FBlinkState) and (gbsBlinkPhase in FBlinkState) and Sub_0086914C then
    Col := FTextBlinkColor
  else
    Col := FTextColor;
  X := 0;
  Y := 0;
  Sub_005F5088(rci, FField0761, FItemIndex);
  if (FField0386 >= 0) and (FField0489 in [2, 3]) then
    Sub_005F5088(rci, FField0387, FField0386);
  Clip := (FLogicWidth > 0) and (FLogicHeight > 0);
  if Clip then
  begin
    R.Left := Sub_004A6A5C(FPosition.FCoords[0]);
    R.Top := Sub_004A6A5C(FPosition.FCoords[1]);
    R.Right := Sub_004A6A5C(FLogicWidth * FAbsoluteScaleX + R.Left);
    R.Bottom := Sub_004A6A5C(FLogicHeight * FAbsoluteScaleY + R.Top);
    if Sub_00867DC4 > 0 then
    begin
      Sub_00867F14(C);
      if not IntersectRect(R, R, C) then Exit;
    end;
    Sub_00867DCC(R, FScene, C);
  end;
  Hi := Min(FTopIndex + FField1010 - 1, Sub_005F5AE4 - 1);
  if FField1018 then
  begin
    for I := FTopIndex to Hi do
    begin
      if (I = FField0386) and (FField0489 in [1, 3]) then
        Sub_005F4E54(rci, FField0385, X, Y, TWideStrings(FItems).Sub_0053E4AC(I))
      else
        Sub_005F4E54(rci, Col, X, Y, TWideStrings(FItems).Sub_0053E4AC(I));
      Y := Y - FRowHeight;
    end;
  end
  else
  begin
    for I := FTopIndex to Hi do
    begin
      if (I = FField0386) and (FField0489 in [1, 3]) then
        Sub_005F4C34(rci, FField0385, X, Y, TStrings(FItems)[I])
      else
        Sub_005F4C34(rci, Col, X, Y, TStrings(FItems)[I]);
      Y := Y - FRowHeight;
    end;
  end;
  if Clip then Sub_00867E84(C, FScene);
end;

{ 0x5F55A4 }
procedure TXGuiListBox.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  inherited Sub_004CBF58(rci, False, True);
  inherited Sub_004CBF58(rci, True, False);
  if not FNoScreenRect then
    if FScrollBar.FVisible then
    begin
      FScrollBar.FNoScreenRect := False;
      FScrollBar.Sub_004CBF58(rci, True, ARenderChildren);
      FScrollBar.FNoScreenRect := True;
    end;
end;

{ 0x5F5608 }
procedure TXGuiListBox.Sub_005F5608(Value: Integer);
begin
  FField1010 := Value;
  if FField1010 < 1 then
  begin
    FField1010 := (FLogicHeight + FTextOffsetY) div FRowHeight;
    if FField1010 < 1 then FField1010 := 1;
  end;
  FScrollBar.SetVisible(Sub_005F5AE4 > FField1010);
end;

{ 0x5F565C }
procedure TXGuiListBox.Sub_005F565C(Value: Integer);
begin
  FRowHeight := Value;
  if FRowHeight < 1 then FRowHeight := 1;
end;

{ 0x5F5674 }
procedure TXGuiListBox.Sub_005F5674(Value: Integer);
begin
  FTopIndex := Value;
  if Value > Sub_005F5AE4 - FField1010 then
    FTopIndex := Sub_005F5AE4 - FField1010;
  if FTopIndex < 0 then FTopIndex := 0;
end;

{ 0x5F56B8 }
procedure TXGuiListBox.Sub_005F56B8(Value: Integer);
begin
  if Value < 0 then
    Sub_005F56FC(-1)
  else if Value < Sub_005F5AE4 then
    Sub_005F56FC(Value)
  else
    Sub_005F56FC(Sub_005F5AE4 - 1);
end;

{ 0x5F56FC }
procedure TXGuiListBox.Sub_005F56FC(Value: Integer);
begin
  if Value = FItemIndex then Exit;
  FItemIndex := Value;
  if Assigned(FOnChange) then FOnChange(Self);
end;

{ 0x5F5728 }
procedure TXGuiListBox.Sub_005F5728(const S: AnsiString; AObject: TObject);
begin
  if FField1018 then
    TWideStrings(FItems).Sub_0053E5C8(WideString(S), AObject)
  else
    TStrings(FItems).AddObject(S, AObject);
  FScrollBar.SetVisible(Sub_005F5AE4 > FField1010);
end;

{ 0x5F57B8 }
procedure TXGuiListBox.Sub_005F57B8(const S: WideString; AObject: TObject);
begin
  if FField1018 then
    TWideStrings(FItems).Sub_0053E5C8(S, AObject)
  else
    TStrings(FItems).AddObject(AnsiString(S), AObject);
  FScrollBar.SetVisible(Sub_005F5AE4 > FField1010);
end;

{ 0x5F5848 }
procedure TXGuiListBox.Sub_005F5848;
begin
  if FField1018 then
    TWideStrings(FItems).Clear
  else
    TStrings(FItems).Clear;
  FField0386 := -1;
  FTopIndex := 0;
  Sub_005F56FC(-1);
  FScrollBar.SetVisible(False);
end;

{ 0x5F5898 }
procedure TXGuiListBox.Sub_005F5898(Index: Cardinal);
begin
  if Int64(Index) < Int64(Sub_005F5AE4) then
    if FField1018 then
      TWideStrings(FItems).Sub_0053E694(Integer(Index))
    else
      TStrings(FItems).Delete(Integer(Index));
  if Sub_005F5AE4 <= FItemIndex then
    Sub_005F56FC(Sub_005F5AE4 - 1);
  if Sub_005F5AE4 <= FTopIndex then
    FTopIndex := Max(0, Sub_005F5AE4 - FField1010);
  if Sub_005F5AE4 <= FField0386 then
    FField0386 := -1;
  FScrollBar.SetVisible(Sub_005F5AE4 > FField1010);
end;

{ 0x5F5968 }
function TXGuiListBox.Sub_005F5968(Index: Integer): AnsiString;
begin
  if (Index < Sub_005F5AE4) and (Index >= 0) then
  begin
    if FField1018 then
      Result := AnsiString(TWideStrings(FItems).Sub_0053E4AC(Index))
    else
      Result := TStrings(FItems)[Index];
  end
  else
    Result := EmptyStr;
end;

{ 0x5F5A04 }
function TXGuiListBox.Sub_005F5A04(Index: Integer): WideString;
begin
  if (Index < Sub_005F5AE4) and (Index >= 0) then
  begin
    if FField1018 then
      Result := TWideStrings(FItems).Sub_0053E4AC(Index)
    else
      Result := WideString(TStrings(FItems)[Index]);
  end
  else
    Result := EmptyWideStr;
end;

{ 0x5F5AA0 }
function TXGuiListBox.Sub_005F5AA0(Index: Integer): TObject;
begin
  if (Index < Sub_005F5AE4) and (Index >= 0) then
  begin
    if FField1018 then
      Result := TWideStrings(FItems).Sub_0053E600(Index)
    else
      Result := TStrings(FItems).Objects[Index];
  end
  else
    Result := nil;
end;

{ 0x5F5AE4 }
function TXGuiListBox.Sub_005F5AE4: Integer;
begin
  if FField1018 then
    Result := TWideStrings(FItems).Sub_0053E550
  else
    Result := TStrings(FItems).Count;
end;

{ 0x5F5B08 }
procedure TXGuiListBox.Sub_005F5B08(const S: AnsiString; AObject: TObject; Index: Integer);
begin
  if (Index <= Sub_005F5AE4) and (Index >= 0) then
  begin
    if FField1018 then
    begin
      TWideStrings(FItems).Sub_0053E594(Index, WideString(S));
      TWideStrings(FItems).Sub_0053E668(Index, AObject);
    end
    else
    begin
      TStrings(FItems).Insert(Index, S);
      TStrings(FItems).Objects[Index] := AObject;
    end;
    FScrollBar.SetVisible(Sub_005F5AE4 > FField1010);
  end;
end;

{ 0x5F5BD8 }
procedure TXGuiListBox.Sub_005F5BD8(const S: WideString; AObject: TObject; Index: Integer);
begin
  if (Index <= Sub_005F5AE4) and (Index >= 0) then
  begin
    if FField1018 then
    begin
      TWideStrings(FItems).Sub_0053E594(Index, S);
      TWideStrings(FItems).Sub_0053E668(Index, AObject);
    end
    else
    begin
      TStrings(FItems).Insert(Index, AnsiString(S));
      TStrings(FItems).Objects[Index] := AObject;
    end;
    FScrollBar.SetVisible(Sub_005F5AE4 > FField1010);
  end;
end;

{ 0x5F5CA8 }
function TXGuiListBox.Sub_005F5CA8(const S: AnsiString): Integer;
begin
  if FField1018 then
    Result := TWideStrings(FItems).IndexOf(WideString(S))
  else
    Result := TStrings(FItems).IndexOf(S);
end;

{ 0x5F5D1C }
function TXGuiListBox.Sub_005F5D1C(const S: WideString): Integer;
begin
  if FField1018 then
    Result := TWideStrings(FItems).IndexOf(S)
  else
    Result := TStrings(FItems).IndexOf(AnsiString(S));
end;

{ 0x5F5D90 }
function TXGuiListBox.Sub_005F5D90(ATag: Integer): Integer;
begin
  if FField1018 then
    Result := TWideStrings(FItems).Sub_0053E624(TObject(PtrInt(ATag)))
  else
    Result := TStrings(FItems).IndexOfObject(TObject(PtrInt(ATag)));
end;

{ 0x5F5DB4 }
procedure TXGuiListBox.Sub_005F5DB4(Index: Integer; const S: AnsiString);
begin
  if (Index < Sub_005F5AE4) and (Index >= 0) then
    if FField1018 then
      TWideStrings(FItems).Sub_0053E4E8(Index, WideString(S))
    else
      TStrings(FItems)[Index] := S;
end;

{ 0x5F5E38 }
procedure TXGuiListBox.Sub_005F5E38(Index: Integer; const S: WideString);
begin
  if (Index < Sub_005F5AE4) and (Index >= 0) then
    if FField1018 then
      TWideStrings(FItems).Sub_0053E4E8(Index, S)
    else
      TStrings(FItems)[Index] := AnsiString(S);
end;

{ 0x5F5EBC }
procedure TXGuiListBox.Sub_005F5EBC(Index: Integer; ATag: Integer);
begin
  if (Index < Sub_005F5AE4) and (Index >= 0) then
    if FField1018 then
      TWideStrings(FItems).Sub_0053E668(Index, TObject(PtrInt(ATag)))
    else
      TStrings(FItems).Objects[Index] := TObject(PtrInt(ATag));
end;

{ 0x5F5F04 }
procedure TXGuiListBox.Sub_005F5F04(Value: Boolean);
var
  A: TStrings;
  B: TWideStrings;
  I: Integer;
begin
  if Value <> FField1018 then
  begin
    FField1018 := Value;
    if FField1018 then
    begin
      A := TStrings(FItems);
      B := TWideStrings.Create;
      for I := 0 to A.Count - 1 do
        B.Sub_0053E5C8(WideString(A[I]), A.Objects[I]);
      A.Free;
      FItems := B;
    end
    else
    begin
      A := TStringList.Create;
      B := TWideStrings(FItems);
      for I := 0 to B.Sub_0053E550 - 1 do
        A.AddObject(AnsiString(B.Sub_0053E4AC(I)), B.Sub_0053E600(I));
      B.Free;
      FItems := A;
    end;
  end;
end;

{ 0x5F606C }
function TXGuiListBox.Sub_005F606C(const AColor: TVector; AWidth: Integer; ATabStyle: Boolean): TXGuiListTab;
begin
  Result := TXGuiListTab.Create;
  Result.FColor := AColor;
  Result.FWidth := AWidth;
  Result.FTabStyle := Byte(ATabStyle);
  FTabs.Sub_0089E558(Result);
end;

{ 0x5F60B8 }
procedure TXGuiListBox.Sub_00869ACC;
var
  LM: TOSWLibMaterial;
begin
  LM := FField0761.FLibMaterial;
  if (LM <> nil) and not LM.FMaterial.GetTexture.FDisabled then
    FField0761.FLibMaterial.FMaterial.GetTexture.Sub_004ED14C;
  LM := FField0387.FLibMaterial;
  if (LM <> nil) and not LM.FMaterial.GetTexture.FDisabled then
    FField0387.FLibMaterial.FMaterial.GetTexture.Sub_004ED14C;
  inherited Sub_00869ACC;
end;

{ 0x5F6128 }
procedure TXGuiListBox.Sub_005F6128;
begin
  FTabs.Clean;
end;

{ 0x5F6134 }
procedure TXGuiListBox.Sub_005F6134(Index: Cardinal);
begin
  if Int64(Index) < Int64(FTabs.Count) then FTabs.Sub_0089E128(Integer(Index));
end;

{ 0x5F616C }
function TXGuiListBox.Sub_005F616C: Integer;
begin
  Result := FTabs.Count;
end;

{ 0x5F6178 }
function TXGuiListBox.Sub_005F6178(Index: Cardinal): TXGuiListTab;
begin
  if Int64(Index) < Int64(FTabs.Count) then
    Result := TXGuiListTab(FTabs.Sub_0089DF30(Integer(Index)))
  else
    Result := nil;
end;

{ ---------------------------------------------------------------- TXGuiComboBox }

{ 0x5F61B4 }
constructor TXGuiComboBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEvents := FEvents + [ceMouse];
  FListBox := TXGuiListBox(Sub_004C9EE4(TXGuiListBox));
  FListBox.FNoScreenRect := True;
  FListBox.SetVisible(False);
  FListBox.FVAlign := valParentBottom;
  FListBox.FHAlign := halParentMiddle;
  FListBox.FPositionX := 0;
  FListBox.FPositionY := 0;
  FListBox.FOnChange := Sub_005F64A8;
  FListBox.FComboBox := Self;
end;

{ 0x5F6268 }
destructor TXGuiComboBox.Destroy;
begin
  if Self = G009043D4 then G009043D4 := nil;
  inherited Destroy;
end;

{ 0x5F629C }
procedure TXGuiComboBox.Sub_005F629C;
begin
  if Sub_005F6390 then
  begin
    FListBox.SetVisible(False);
    G009043D4 := nil;
  end;
end;

{ 0x5F62C0 }
procedure TXGuiComboBox.Sub_005F62C0;
begin
  if not Sub_005F6390 then
  begin
    if G009043D4 <> nil then G009043D4.Sub_005F629C;
    G009043D4 := Self;
    FListBox.SetVisible(True);
    if FListBox.Sub_005F5AE4 - FListBox.FField1010 > 0 then
    begin
      if FListBox.FItemIndex >= 0 then
        FListBox.Sub_005F5674(FListBox.FItemIndex - FListBox.FField1010 div 2)
      else
        FListBox.Sub_005F5674(-1);
      FListBox.FScrollBar.Sub_005A8C70(FListBox.FTopIndex / (FListBox.Sub_005F5AE4 - FListBox.FField1010));
    end
    else
      FListBox.FScrollBar.Sub_005A8C70(0);
  end;
end;

{ 0x5F6390 }
function TXGuiComboBox.Sub_005F6390: Boolean;
begin
  Result := Self = G009043D4;
end;

{ 0x5F639C }
procedure TXGuiComboBox.Sub_005F639C(var rci: TRenderContextInfo);
begin
  FListBox.FNoScreenRect := False;
  FListBox.Sub_004CBF58(rci, True, True);
  FListBox.FNoScreenRect := True;
end;

{ 0x5F63D0 }
procedure TXGuiComboBox.Sub_00869254(var rci: TRenderContextInfo);
begin
  if FListBox.FField1018 then
    Sub_0086BF68(FListBox.Sub_005F5A04(FListBox.FItemIndex))
  else
    Sub_0086BF48(FListBox.Sub_005F5968(FListBox.FItemIndex));
  inherited Sub_00869254(rci);
end;

{ 0x5F6470: no inherited call }
procedure TXGuiComboBox.Sub_00869F38(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer);
begin
  if Sub_005F6390 then
    Sub_005F629C
  else
    Sub_005F62C0;
  Sub_00867DA4(Self, 1);
end;

{ 0x5F64A0: empty }
procedure TXGuiComboBox.Sub_0086A018(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer);
begin
end;

{ 0x5F64A8 }
procedure TXGuiComboBox.Sub_005F64A8(Sender: TObject);
begin
  if Assigned(FOnChange) then FOnChange(Self);
end;

{ 0x5F64C8 }
procedure TXGuiComboBox.Sub_0086BF38(Value: TOSWUpdateAbleComponent);
begin
  inherited Sub_0086BF38(Value);
  FListBox.Sub_0086BF38(Value);
end;

{ 0x5F64EC }
procedure TXGuiComboBox.Sub_0086BF40(Value: TOSWSpaceText);
begin
  inherited Sub_0086BF40(Value);
  FListBox.Sub_0086BF40(Value);
end;

{ 0x5F6510 }
procedure TXGuiComboBox.Sub_0086C830(Value: TOSWMaterialLibrary);
begin
  inherited Sub_0086C830(Value);
  FListBox.Sub_0086C830(Value);
end;

initialization
  { 0x5F657C }
  Sub_00867F3C(TXGuiListBox);
  Sub_00867F3C(TXGuiComboBox);

end.
