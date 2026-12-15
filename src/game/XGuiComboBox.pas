unit XGuiComboBox;

interface

uses OSWVectorTypes, Classes, Controls, OSWGui, XGuiScroll, OSWPersistentClasses, OSWTexture, OSWBitmapFont, OSWSpaceText, XWideStrUtils, OSWState, OSWGeometry, OSWScene, OSWMisc;

type
  TXGuiListBoxTabStyle = (tsText, tsImage); // @size $01
  TXMouseTrackStyle = (mtsNone, mtsColor, mtsBrush, mtsColorBrush); // @size $01
  TXGuiListBox = class;

  TXGuiComboBox = class;

  TXGuiListTab = class(TObject) // @size $1C
  public
    FColor: TVector4f; // @offset $04
    FWidth: Integer; // @offset $14
    FStyle: TXGuiListBoxTabStyle; // @offset $18
  end;

  TXGuiListBox = class(TOSWImageGuiControl) // @size $2B8
  public
    FSelectionMaterial: TOSWMaterial; // @offset $268
    FHoverMaterial: TOSWMaterial; // @offset $26C
    FItems: TObject; // @offset $270
    FVisibleRows: Integer; // @offset $274
    FTopIndex: Integer; // @offset $278
    FRowHeight: Integer; // @offset $27C
    FItemIndex: Integer; // @offset $280
    FOnChange: TNotifyEvent; // @offset $288
    FMouseTrack: TXMouseTrackStyle; // @offset $290
    FHoverItem: Integer; // @offset $294
    FHoverFontColor: TVector4f; // @offset $298
    FScrollBar: TXGuiScroll; // @offset $2A8
    FComboBox: TXGuiComboBox; // @offset $2AC
    FTabs: TPersistentObjectList; // @offset $2B0
    FWideMode: Boolean; // @offset $2B4
    constructor Create(AOwner: TComponent); override; // @addr $5F4874 @slot $2C
    destructor Destroy; override; // @addr $5F49A8
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); override; // @addr $5F4A00 @slot $168
    procedure SetLogicHeight(Value: Integer); override; // @addr $5F4A3C @slot $B4
    procedure OnScroll(Sender: TObject); // @addr $5F4A6C
    procedure InternalMouseDown(Shift: TShiftState; Button: TMouseButton; X, Y: Integer); override; // @addr $5F4AB8 @slot $E8
    procedure InternalMouseEnter(Shift: TShiftState; X, Y: Integer); override; // @addr $5F4B24 @slot $F4
    procedure InternalMouseMove(Shift: TShiftState; X, Y: Integer); override; // @addr $5F4B5C @slot $F0
    procedure InternalMouseLeave(Shift: TShiftState; X, Y: Integer); override; // @addr $5F4B94 @slot $F8
    function PositionToItemIndex(Y: Integer): Integer; // @addr $5F4BB8
    procedure DrawTextA(var RCI: TRenderContextInfo; X, Y: Single; Color: TVector4f; Text: AnsiString); // @addr $5F4C34 @ida "void __userpurge $name(TXGuiListBox *Self@<eax>, TRenderContextInfo *RCI@<edx>, const TVector4f *Color@<ecx>, float X@<^8>, float Y@<^4>, char *Text@<^0>);"
    procedure DrawTextW(var RCI: TRenderContextInfo; X, Y: Single; Color: TVector4f; Text: WideString); // @addr $5F4E54 @ida "void __userpurge $name(TXGuiListBox *Self@<eax>, TRenderContextInfo *RCI@<edx>, const TVector4f *Color@<ecx>, float X@<^8>, float Y@<^4>, wchar_t *Text@<^0>);"
    procedure DrawItemLine(var RCI: TRenderContextInfo; Material: TOSWMaterial; Index: Integer); // @addr $5F5088
    procedure InternalRender(var RCI: TRenderContextInfo); override; // @addr $5F5258 @slot $C8
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $5F55A4 @slot $98
    procedure SetVisibleRows(VisibleRows: Integer); // @addr $5F5608
    procedure SetRowHeight(RowHeight: Integer); // @addr $5F565C
    procedure SetTopRow(ItemIndex: Integer); // @addr $5F5674
    procedure SetSelected(Index: Integer); // @addr $5F56B8
    procedure DoSelect(Index: Integer); // @addr $5F56FC
    procedure AddItemA(const Value: AnsiString; Tag: Integer); // @addr $5F5728
    procedure AddItemW(const Value: WideString; Tag: Integer); // @addr $5F57B8
    procedure ClearItems; // @addr $5F5848
    procedure DeleteItem(ItemIndex: Integer); // @addr $5F5898
    function GetItemAByIndex(Index: Integer): AnsiString; // @addr $5F5968
    function GetItemWByIndex(Index: Integer): WideString; // @addr $5F5A04
    function GetItemTagByIndex(Index: Integer): Integer; // @addr $5F5AA0
    function GetItemsCount: Integer; // @addr $5F5AE4
    procedure InsertItemA(const Value: AnsiString; Tag, Index: Integer); // @addr $5F5B08
    procedure InsertItemW(const Value: WideString; Tag, Index: Integer); // @addr $5F5BD8
    function IndexOfValueA(const Value: AnsiString): Integer; // @addr $5F5CA8
    function IndexOfValueW(const Value: WideString): Integer; // @addr $5F5D1C
    function IndexOfTag(Tag: Integer): Integer; // @addr $5F5D90
    procedure SetItemAByIndex(ItemIndex: Integer; const ItemValue: AnsiString); // @addr $5F5DB4
    procedure SetItemWByIndex(Index: Integer; const Value: WideString); // @addr $5F5E38
    procedure SetItemTagByIndex(ItemIndex, ItemTag: Integer); // @addr $5F5EBC
    procedure SetIsWideList(Mode: Boolean); // @addr $5F5F04
    function AddTab(const Color: TVector4f; Width: Integer; Style: TXGuiListBoxTabStyle): TXGuiListTab; // @addr $5F606C
    procedure PrepareLoad; override; // @addr $5F60B8 @slot $E4
    procedure ClearTabs; // @addr $5F6128
    procedure DeleteTab(TabIndex: Integer); // @addr $5F6134
    function GetCount: Integer; // @addr $5F616C
    function GetTabsByIndex(Index: Integer): TXGuiListTab; // @addr $5F6178
    procedure ScrollDown; // @unbound
    procedure ScrollUp; // @unbound
  end;

  TXGuiComboBox = class(TOSWImageGuiControl) // @size $278
  public
    constructor Create(AOwner: TComponent); override; // @addr $5F61B4 @slot $2C
    destructor Destroy; override; // @addr $5F6268
    procedure CloseUp; // @addr $5F629C
    procedure DropDown; // @addr $5F62C0
    function GetIsDropped: Boolean; // @addr $5F6390
    procedure InternalRender(var RCI: TRenderContextInfo); override; // @addr $5F63D0
    procedure InternalMouseDown(Shift: TShiftState; Button: TMouseButton; X, Y: Integer); override; // @addr $5F6470 @slot $E8
    procedure InternalMouseUp(Shift: TShiftState; Button: TMouseButton; X, Y: Integer); override; // @addr $5F64A0 @slot $EC
    procedure OnItemSelect(Sender: TObject); // @addr $5F64A8
    procedure SetBitmapFont(Value: TOSWCustomBitmapFont); override; // @addr $5F64C8 @slot $138
    procedure SetVectorFont(Value: TOSWSpaceText2D); override; // @addr $5F64EC @slot $13C
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); override; // @addr $5F6510 @slot $168
  public
    FListBox: TXGuiListBox; // @offset $268
    FOnChange: TNotifyEvent; // @offset $270
    procedure RenderComboBox(var RCI: TRenderContextInfo); virtual; // @addr $5F639C @slot $170
  end;

function ActiveDropDownComboBox: TXGuiComboBox; // @addr $5F486C

const
  cTXGUIListBoxTabStyle: array[TXGuiListBoxTabStyle] of AnsiString = ('tsText', 'tsImage'); // @addr $8F7964

implementation

uses SysUtils, Math, StrUtils, Types, OSWOpenGL;

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

var
  OpenComboBox: TXGuiComboBox; // @addr $9043D4

{ @routine $5F486C ActiveDropDownComboBox }
function ActiveDropDownComboBox: TXGuiComboBox;
begin
  Result := OpenComboBox;
end;
{ @end $5F486C }

{ @routine $5F4874 TXGuiListBox_Create }
constructor TXGuiListBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTabs := TPersistentObjectList.Create;
  FSelectionMaterial := TOSWMaterial.Create(nil);
  FSelectionMaterial.RegUserEnabled := False;
  FSelectionMaterial.NotifyTexEnabled := False;
  FHoverMaterial := TOSWMaterial.Create(nil);
  FHoverMaterial.RegUserEnabled := False;
  FHoverMaterial.NotifyTexEnabled := False;
  FInputOptions := FInputOptions + [ceMouse];
  FWideMode := False;
  FItems := TStringList.Create;
  FVisibleRows := 8;
  FTopIndex := 0;
  FRowHeight := 13;
  FItemIndex := -1;
  FHoverItem := -1;
  FScrollBar := TXGuiScroll(AddNewChild(TXGuiVScroll));
  FScrollBar.SetVisible(False);
  FScrollBar.FRenderDisabled := True;
  FScrollBar.FOnChange := OnScroll;
  FScrollBar.FHorizontalAlignment := halParentRightWidth;
  FScrollBar.FVerticalAlignment := valParentTop;
end;
{ @end $5F4874 }

{ @routine $5F49A8 TXGuiListBox_Destroy }
destructor TXGuiListBox.Destroy;
begin
  ClearTabs;
  FTabs.Free;
  FItems.Free;
  FSelectionMaterial.Free;
  FHoverMaterial.Free;
  inherited Destroy;
end;
{ @end $5F49A8 }

{ @routine $5F4A00 TXGuiListBox_SetMaterialLibrary }
procedure TXGuiListBox.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  inherited SetMaterialLibrary(Value);
  FSelectionMaterial.SetMaterialLibrary(Value);
  FHoverMaterial.SetMaterialLibrary(Value);
  FScrollBar.SetMaterialLibrary(Value);
end;
{ @end $5F4A00 }

{ @routine $5F4A3C TXGuiListBox_SetLogicHeight }
procedure TXGuiListBox.SetLogicHeight(Value: Integer);
begin
  inherited SetLogicHeight(Value);
  FScrollBar.SetLogicHeight(Value);
  FScrollBar.FHeight := Value;
end;
{ @end $5F4A3C }

{ @routine $5F4A6C TXGuiListBox_OnScroll }
procedure TXGuiListBox.OnScroll(Sender: TObject);
begin
  SetTopRow(OSWGeometry.Round(TXGuiScroll(Sender).GetScrollPosition * (GetItemsCount - FVisibleRows)));
end;
{ @end $5F4A6C }

{ @routine $5F4AB8 TXGuiListBox_InternalMouseDown }
procedure TXGuiListBox.InternalMouseDown(Shift: TShiftState; Button: TMouseButton; X, Y: Integer);
begin
  FItemIndex := PositionToItemIndex(Y);
  if Assigned(FOnChange) then
    FOnChange(Self);
  if Assigned(FComboBox) then
    FComboBox.CloseUp;
  DoGuiHookEvent(Self, geSelect);
  inherited InternalMouseDown(Shift, Button, X, Y);
end;
{ @end $5F4AB8 }

{ @routine $5F4B24 TXGuiListBox_InternalMouseEnter }
procedure TXGuiListBox.InternalMouseEnter(Shift: TShiftState; X, Y: Integer);
begin
  FHoverItem := PositionToItemIndex(Y);
  inherited InternalMouseEnter(Shift, X, Y);
end;
{ @end $5F4B24 }

{ @routine $5F4B5C TXGuiListBox_InternalMouseMove }
procedure TXGuiListBox.InternalMouseMove(Shift: TShiftState; X, Y: Integer);
begin
  FHoverItem := PositionToItemIndex(Y);
  inherited InternalMouseMove(Shift, X, Y);
end;
{ @end $5F4B5C }

{ @routine $5F4B94 TXGuiListBox_InternalMouseLeave }
procedure TXGuiListBox.InternalMouseLeave(Shift: TShiftState; X, Y: Integer);
begin
  FHoverItem := -1;
  inherited InternalMouseLeave(Shift, X, Y);
end;
{ @end $5F4B94 }

{ @routine $5F4BB8 TXGuiListBox_PositionToItemIndex }
function TXGuiListBox.PositionToItemIndex(Y: Integer): Integer;
begin
  Result := FTopIndex + OSWGeometry.Trunc((Y + FTextOffsetY - FPosition.FCoords[1]) /
    (FRowHeight * FScreenScaleY));
  if Result < FTopIndex then
    Result := FTopIndex
  else if Result > FTopIndex + FVisibleRows - 1 then
    Result := FTopIndex + FVisibleRows - 1;
  if Result < 0 then
    Result := -1
  else if Result >= GetItemsCount then
    Result := GetItemsCount - 1;
end;
{ @end $5F4BB8 }

{ @routine $5F4C34 TXGuiListBox_DrawTextA }
procedure TXGuiListBox.DrawTextA(var RCI: TRenderContextInfo; X, Y: Single;
  Color: TVector4f; Text: AnsiString);
var
  TabIndex, SegmentEnd, SegmentStart: Integer;
  Tab: TXGuiListTab;
  TabColor: TVector4f;
  Material: TOSWLibMaterial;
begin
  if FTabs.Count > 0 then
  begin
    TabIndex := 0;
    SegmentStart := 1;
    SegmentEnd := PosEx(#9, Text, 1);
    while (SegmentEnd <= Length(Text)) and (SegmentStart < Length(Text)) do
    begin
      if SegmentEnd < 1 then
        SegmentEnd := Length(Text) + 1;
      Tab := GetTabsByIndex(TabIndex);
      TabColor[0] := Tab.FColor[0] * Color[0];
      TabColor[1] := Tab.FColor[1] * Color[1];
      TabColor[2] := Tab.FColor[2] * Color[2];
      TabColor[3] := Tab.FColor[3] * Color[3];
      if Tab.FStyle = tsText then
        DoRenderTextA(RCI, X, Y, TabColor, Copy(Text, SegmentStart, SegmentEnd - SegmentStart),
          Tab.FWidth, FRowHeight, nil)
      else
      begin
        Material := GetMaterialLibrary.Materials.GetLibMaterialByName(Copy(Text, SegmentStart, SegmentEnd - SegmentStart));
        if Material <> nil then
          DrawImageRect(RCI, Material, TabColor, FTextOffsetX + X, FTextOffsetY + Y,
            Tab.FWidth, FRowHeight);
      end;
      X := Tab.FWidth + X;
      SegmentStart := SegmentEnd + 1;
      SegmentEnd := PosEx(#9, Text, SegmentStart);
      TabIndex := TabIndex + 1;
      if TabIndex >= FTabs.Count then
        TabIndex := FTabs.Count - 1;
    end;
  end
  else
    DoRenderTextA(RCI, X, Y, Color, Text, -1, FRowHeight, nil);
end;
{ @end $5F4C34 }

{ @routine $5F4E54 TXGuiListBox_DrawTextW }
procedure TXGuiListBox.DrawTextW(var RCI: TRenderContextInfo; X, Y: Single;
  Color: TVector4f; Text: WideString);
var
  TabIndex, SegmentEnd, SegmentStart: Integer;
  Tab: TXGuiListTab;
  TabColor: TVector4f;
  Material: TOSWLibMaterial;
begin
  if FTabs.Count > 0 then
  begin
    TabIndex := 0;
    SegmentStart := 1;
    SegmentEnd := WPosEx(#9, Text, 1);
    while (SegmentEnd <= Length(Text)) and (SegmentStart < Length(Text)) do
    begin
      if SegmentEnd < 1 then
        SegmentEnd := Length(Text) + 1;
      Tab := GetTabsByIndex(TabIndex);
      TabColor[0] := Tab.FColor[0] * Color[0];
      TabColor[1] := Tab.FColor[1] * Color[1];
      TabColor[2] := Tab.FColor[2] * Color[2];
      TabColor[3] := Tab.FColor[3] * Color[3];
      if Tab.FStyle = tsText then
        DoRenderTextW(RCI, X, Y, TabColor, WCopy(Text, SegmentStart, SegmentEnd - SegmentStart),
          Tab.FWidth, FRowHeight, nil)
      else
      begin
        Material := GetMaterialLibrary.Materials.GetLibMaterialByName(AnsiString(WCopy(Text, SegmentStart, SegmentEnd - SegmentStart)));
        if Material <> nil then
          DrawImageRect(RCI, Material, TabColor, FTextOffsetX + X, FTextOffsetY + Y,
            Tab.FWidth, FRowHeight);
      end;
      X := Tab.FWidth + X;
      SegmentStart := SegmentEnd + 1;
      SegmentEnd := WPosEx(#9, Text, SegmentStart);
      TabIndex := TabIndex + 1;
      if TabIndex >= FTabs.Count then
        TabIndex := FTabs.Count - 1;
    end;
  end
  else
    DoRenderTextW(RCI, X, Y, Color, Text, -1, FRowHeight, nil);
end;
{ @end $5F4E54 }

{ @routine $5F5088 TXGuiListBox_DrawItemLine }
procedure TXGuiListBox.DrawItemLine(var RCI: TRenderContextInfo;
  Material: TOSWMaterial; Index: Integer);
const
  GL_FRONT_AND_BACK = $0408;
  GL_AMBIENT_AND_DIFFUSE = $1602;
  GL_QUADS = $0007;
var
  Color: TVector4f;
  Y: Integer;
begin
  if (Index < FTopIndex) or (Index > Min(FTopIndex + FVisibleRows - 1, GetItemsCount - 1)) then Exit;
  Y := -(Index - FTopIndex) * FRowHeight + FTextOffsetY;
  Material.Apply(RCI);
  if FEffectiveBlend < 1 - EPSILON then
  begin
    RCI.States.SetGLState(stBlend);
    RCI.States.SetGLState(stAlphaTest);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
    RCI.States.SetGLColorMaterial(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
    if Material.LibMaterial <> nil then
      Color := Material.LibMaterial.Material.FrontProperties.Diffuse.Channels
    else
      Color := Material.FrontProperties.Diffuse.Channels;
    Color[3] := Color[3] * FEffectiveBlend;
    glColor4fv(@Color);
  end;
  glBegin(GL_QUADS);
  glTexCoord2f(0, 0);
  glVertex2f(0, Y);
  glTexCoord2f(0, -1);
  glVertex2f(0, Y - FRowHeight);
  glTexCoord2f(1, -1);
  glVertex2f(FWidth, Y - FRowHeight);
  glTexCoord2f(1, 0);
  glVertex2f(FWidth, Y);
  glEnd;
  Material.UnApply(RCI);
end;
{ @end $5F5088 }

{ @routine $5F5258 TXGuiListBox_InternalRender }
procedure TXGuiListBox.InternalRender(var RCI: TRenderContextInfo);
var
  X, Y: Integer;
  ClipText: Boolean;
  Index, LastIndex: Integer;
  Color: TVector4f;
  Bounds, PreviousClip: TRect;
begin
  inherited InternalRender(RCI);
  if (FBitmapFont <> nil) or (FWideFont <> nil) then
  begin
    if (gbmText in FBlinkOptions) and (gbmBlinkOn in FBlinkOptions) and GetIsBlinked then
      Color := FBlinkColor
    else
      Color := FColor;
    X := 0;
    Y := 0;
    DrawItemLine(RCI, FSelectionMaterial, FItemIndex);
    if (FHoverItem >= 0) and (FMouseTrack in [mtsBrush, mtsColorBrush]) then
      DrawItemLine(RCI, FHoverMaterial, FHoverItem);
    ClipText := (FLogicWidth > 0) and (FLogicHeight > 0);
    if ClipText then
    begin
      Bounds.Left := OSWGeometry.Round(FPosition.FCoords[0]);
      Bounds.Top := OSWGeometry.Round(FPosition.FCoords[1]);
      Bounds.Right := OSWGeometry.Round(FLogicWidth * FScreenScaleX + Bounds.Left);
      Bounds.Bottom := OSWGeometry.Round(FLogicHeight * FScreenScaleY + Bounds.Top);
      if ScissorModeCounter > 0 then
      begin
        PreviousClip := ScissorRect;
        if not Types.IntersectRect(Bounds, Bounds, PreviousClip) then Exit;
      end;
      PreviousClip := EnterScissorMode(Bounds, Scene);
    end;
    LastIndex := Min(FTopIndex + FVisibleRows - 1, GetItemsCount - 1);
    if FWideMode then
    begin
      for Index := FTopIndex to LastIndex do
      begin
        if (Index = FHoverItem) and (FMouseTrack in [mtsColor, mtsColorBrush]) then
          DrawTextW(RCI, X, Y, FHoverFontColor, TWideStrings(FItems).GetString(Index))
        else
          DrawTextW(RCI, X, Y, Color, TWideStrings(FItems).GetString(Index));
        Y := Y - FRowHeight;
      end;
    end
    else
    begin
      for Index := FTopIndex to LastIndex do
      begin
        if (Index = FHoverItem) and (FMouseTrack in [mtsColor, mtsColorBrush]) then
          DrawTextA(RCI, X, Y, FHoverFontColor, TStrings(FItems)[Index])
        else
          DrawTextA(RCI, X, Y, Color, TStrings(FItems)[Index]);
        Y := Y - FRowHeight;
      end;
    end;
    if ClipText then ExitScissorMode(PreviousClip, Scene);
  end;
end;
{ @end $5F5258 }

{ @routine $5F55A4 TXGuiListBox_DoRender }
procedure TXGuiListBox.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  inherited DoRender(RCI, False, True);
  inherited DoRender(RCI, True, False);
  if not FRenderDisabled then
    if FScrollBar.FVisible then
    begin
      FScrollBar.FRenderDisabled := False;
      FScrollBar.DoRender(RCI, True, RenderChildren);
      FScrollBar.FRenderDisabled := True;
    end;
end;
{ @end $5F55A4 }

{ @routine $5F5608 TXGuiListBox_SetVisibleRows }
procedure TXGuiListBox.SetVisibleRows(VisibleRows: Integer);
begin
  FVisibleRows := VisibleRows;
  if FVisibleRows < 1 then
  begin
    FVisibleRows := (FLogicHeight + FTextOffsetY) div FRowHeight;
    if FVisibleRows < 1 then
      FVisibleRows := 1;
  end;
  FScrollBar.SetVisible(GetItemsCount > FVisibleRows);
end;
{ @end $5F5608 }

{ @routine $5F565C TXGuiListBox_SetRowHeight }
procedure TXGuiListBox.SetRowHeight(RowHeight: Integer);
begin
  FRowHeight := RowHeight;
  if FRowHeight < 1 then
    FRowHeight := 1;
end;
{ @end $5F565C }

{ @routine $5F5674 TXGuiListBox_SetTopRow }
procedure TXGuiListBox.SetTopRow(ItemIndex: Integer);
begin
  FTopIndex := ItemIndex;
  if FTopIndex > GetItemsCount - FVisibleRows then
    FTopIndex := GetItemsCount - FVisibleRows;
  if FTopIndex < 0 then
    FTopIndex := 0;
end;
{ @end $5F5674 }

{ @routine $5F56B8 TXGuiListBox_SetSelected }
procedure TXGuiListBox.SetSelected(Index: Integer);
begin
  if Index < 0 then
    DoSelect(-1)
  else if Index < GetItemsCount then
    DoSelect(Index)
  else
    DoSelect(GetItemsCount - 1);
end;
{ @end $5F56B8 }

{ @routine $5F56FC TXGuiListBox_DoSelect }
procedure TXGuiListBox.DoSelect(Index: Integer);
begin
  if Index <> FItemIndex then
  begin
    FItemIndex := Index;
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;
{ @end $5F56FC }

{ @routine $5F5728 TXGuiListBox_AddItemA }
procedure TXGuiListBox.AddItemA(const Value: AnsiString; Tag: Integer);
begin
  if FWideMode then
    TWideStrings(FItems).AddObject(Value, TObject(PtrInt(Tag)))
  else
    TStrings(FItems).AddObject(Value, TObject(PtrInt(Tag)));
  FScrollBar.SetVisible(GetItemsCount > FVisibleRows);
end;
{ @end $5F5728 }

{ @routine $5F57B8 TXGuiListBox_AddItemW }
procedure TXGuiListBox.AddItemW(const Value: WideString; Tag: Integer);
begin
  if FWideMode then
    TWideStrings(FItems).AddObject(Value, TObject(PtrInt(Tag)))
  else
    TStrings(FItems).AddObject(Value, TObject(PtrInt(Tag)));
  FScrollBar.SetVisible(GetItemsCount > FVisibleRows);
end;
{ @end $5F57B8 }

{ @routine $5F5848 TXGuiListBox_ClearItems }
procedure TXGuiListBox.ClearItems;
begin
  if FWideMode then
    TWideStrings(FItems).Clear
  else
    TStrings(FItems).Clear;
  FHoverItem := -1;
  FTopIndex := 0;
  DoSelect(-1);
  FScrollBar.SetVisible(False);
end;
{ @end $5F5848 }

{ @routine $5F5898 TXGuiListBox_DeleteItem }
procedure TXGuiListBox.DeleteItem(ItemIndex: Integer);
begin
  if Cardinal(ItemIndex) < GetItemsCount then
  begin
    if FWideMode then
      TWideStrings(FItems).Delete(ItemIndex)
    else
      TStrings(FItems).Delete(ItemIndex);
  end;
  if GetItemsCount <= FItemIndex then
    DoSelect(GetItemsCount - 1);
  if GetItemsCount <= FTopIndex then
    FTopIndex := Max(0, GetItemsCount - FVisibleRows);
  if GetItemsCount <= FHoverItem then
    FHoverItem := -1;
  FScrollBar.SetVisible(GetItemsCount > FVisibleRows);
end;
{ @end $5F5898 }

{ @routine $5F5968 TXGuiListBox_GetItemAByIndex }
function TXGuiListBox.GetItemAByIndex(Index: Integer): AnsiString;
begin
  if (Index < GetItemsCount) and (Index >= 0) then
  begin
    if FWideMode then
      Result := AnsiString(TWideStrings(FItems).GetString(Index))
    else
      Result := TStrings(FItems)[Index];
  end
  else
    Result := SysUtils.EmptyStr;
end;
{ @end $5F5968 }

{ @routine $5F5A04 TXGuiListBox_GetItemWByIndex }
function TXGuiListBox.GetItemWByIndex(Index: Integer): WideString;
begin
  if (Index < GetItemsCount) and (Index >= 0) then
  begin
    if FWideMode then
      Result := TWideStrings(FItems).GetString(Index)
    else
      Result := WideString(TStrings(FItems)[Index]);
  end
  else
    Result := SysUtils.EmptyWideStr;
end;
{ @end $5F5A04 }

{ @routine $5F5AA0 TXGuiListBox_GetItemTagByIndex }
function TXGuiListBox.GetItemTagByIndex(Index: Integer): Integer;
begin
  if (Index < GetItemsCount) and (Index >= 0) then
  begin
    if FWideMode then
      Result := PtrInt(TWideStrings(FItems).GetTag(Index))
    else
      Result := PtrInt(TStrings(FItems).Objects[Index]);
  end
  else
    Result := 0;
end;
{ @end $5F5AA0 }

{ @routine $5F5AE4 TXGuiListBox_GetItemsCount }
function TXGuiListBox.GetItemsCount: Integer;
begin
  if FWideMode then
    Result := TWideStrings(FItems).Count
  else
    Result := TStrings(FItems).Count;
end;
{ @end $5F5AE4 }

{ @routine $5F5B08 TXGuiListBox_InsertItemA }
procedure TXGuiListBox.InsertItemA(const Value: AnsiString; Tag, Index: Integer);
begin
  if (Index <= GetItemsCount) and (Index >= 0) then
  begin
    if FWideMode then
    begin
      TWideStrings(FItems).Insert(Index, Value);
      TWideStrings(FItems).PutTag(Index, TObject(PtrInt(Tag)));
    end
    else
    begin
      TStrings(FItems).Insert(Index, Value);
      TStrings(FItems).Objects[Index] := TObject(PtrInt(Tag));
    end;
    FScrollBar.SetVisible(GetItemsCount > FVisibleRows);
  end;
end;
{ @end $5F5B08 }

{ @routine $5F5BD8 TXGuiListBox_InsertItemW }
procedure TXGuiListBox.InsertItemW(const Value: WideString; Tag, Index: Integer);
begin
  if (Index <= GetItemsCount) and (Index >= 0) then
  begin
    if FWideMode then
    begin
      TWideStrings(FItems).Insert(Index, Value);
      TWideStrings(FItems).PutTag(Index, TObject(PtrInt(Tag)));
    end
    else
    begin
      TStrings(FItems).Insert(Index, Value);
      TStrings(FItems).Objects[Index] := TObject(PtrInt(Tag));
    end;
    FScrollBar.SetVisible(GetItemsCount > FVisibleRows);
  end;
end;
{ @end $5F5BD8 }

{ @routine $5F5CA8 TXGuiListBox_IndexOfValueA }
function TXGuiListBox.IndexOfValueA(const Value: AnsiString): Integer;
begin
  if FWideMode then
    Result := TWideStrings(FItems).IndexOf(Value)
  else
    Result := TStrings(FItems).IndexOf(Value);
end;
{ @end $5F5CA8 }

{ @routine $5F5D1C TXGuiListBox_IndexOfValueW }
function TXGuiListBox.IndexOfValueW(const Value: WideString): Integer;
begin
  if FWideMode then
    Result := TWideStrings(FItems).IndexOf(Value)
  else
    Result := TStrings(FItems).IndexOf(Value);
end;
{ @end $5F5D1C }

{ @routine $5F5D90 TXGuiListBox_IndexOfTag }
function TXGuiListBox.IndexOfTag(Tag: Integer): Integer;
begin
  if FWideMode then
    Result := TWideStrings(FItems).IndexOfObject(TObject(PtrInt(Tag)))
  else
    Result := TStrings(FItems).IndexOfObject(TObject(PtrInt(Tag)));
end;
{ @end $5F5D90 }

{ @routine $5F5DB4 TXGuiListBox_SetItemAByIndex }
procedure TXGuiListBox.SetItemAByIndex(ItemIndex: Integer; const ItemValue: AnsiString);
begin
  if (ItemIndex < GetItemsCount) and (ItemIndex >= 0) then
  begin
    if FWideMode then
      TWideStrings(FItems).PutString(ItemIndex, ItemValue)
    else
      TStrings(FItems)[ItemIndex] := ItemValue;
  end;
end;
{ @end $5F5DB4 }

{ @routine $5F5E38 TXGuiListBox_SetItemWByIndex }
procedure TXGuiListBox.SetItemWByIndex(Index: Integer; const Value: WideString);
begin
  if (Index < GetItemsCount) and (Index >= 0) then
  begin
    if FWideMode then
      TWideStrings(FItems).PutString(Index, Value)
    else
      TStrings(FItems)[Index] := Value;
  end;
end;
{ @end $5F5E38 }

{ @routine $5F5EBC TXGuiListBox_SetItemTagByIndex }
procedure TXGuiListBox.SetItemTagByIndex(ItemIndex, ItemTag: Integer);
begin
  if (ItemIndex < GetItemsCount) and (ItemIndex >= 0) then
  begin
    if FWideMode then
      TWideStrings(FItems).PutTag(ItemIndex, TObject(PtrInt(ItemTag)))
    else
      TStrings(FItems).Objects[ItemIndex] := TObject(PtrInt(ItemTag));
  end;
end;
{ @end $5F5EBC }

{ @routine $5F5F04 TXGuiListBox_SetIsWideList }
procedure TXGuiListBox.SetIsWideList(Mode: Boolean);
var
  Narrow: TStrings;
  Wide: TWideStrings;
  Index: Integer;
begin
  if Mode <> FWideMode then
  begin
    FWideMode := Mode;
    if FWideMode then
    begin
      Narrow := TStrings(FItems);
      Wide := TWideStrings.Create;
      for Index := 0 to Narrow.Count - 1 do
        Wide.AddObject(WideString(Narrow[Index]), Narrow.Objects[Index]);
      Narrow.Free;
      FItems := Wide;
    end
    else
    begin
      Narrow := TStringList.Create;
      Wide := TWideStrings(FItems);
      for Index := 0 to Wide.Count - 1 do
        Narrow.AddObject(AnsiString(Wide.GetString(Index)), Wide.GetTag(Index));
      Wide.Free;
      FItems := Narrow;
    end;
  end;
end;
{ @end $5F5F04 }

procedure TXGuiListBox.ScrollDown;
begin
  if FTopIndex < GetItemsCount - FVisibleRows then Inc(FTopIndex);
end;

procedure TXGuiListBox.ScrollUp;
begin
  if FTopIndex > 0 then Dec(FTopIndex);
end;

{ @routine $5F606C TXGuiListBox_AddTab }
function TXGuiListBox.AddTab(const Color: TVector4f; Width: Integer; Style: TXGuiListBoxTabStyle): TXGuiListTab;
begin
  Result := TXGuiListTab.Create;
  Result.FColor := Color;
  Result.FWidth := Width;
  Result.FStyle := Style;
  FTabs.Push(Result);
end;
{ @end $5F606C }

{ @routine $5F60B8 TXGuiListBox_PrepareLoad }
procedure TXGuiListBox.PrepareLoad;
begin
  if Assigned(FSelectionMaterial.LibMaterial) and
    not FSelectionMaterial.LibMaterial.Material.GetTexture.Disabled then
    FSelectionMaterial.LibMaterial.Material.GetTexture.GetHandle;
  if Assigned(FHoverMaterial.LibMaterial) and
    not FHoverMaterial.LibMaterial.Material.GetTexture.Disabled then
    FHoverMaterial.LibMaterial.Material.GetTexture.GetHandle;
  inherited PrepareLoad;
end;
{ @end $5F60B8 }

{ @routine $5F6128 TXGuiListBox_ClearTabs }
procedure TXGuiListBox.ClearTabs;
begin
  FTabs.Clean;
end;
{ @end $5F6128 }

{ @routine $5F6134 TXGuiListBox_DeleteTab }
procedure TXGuiListBox.DeleteTab(TabIndex: Integer);
begin
  if Cardinal(TabIndex) < FTabs.Count then
    FTabs.DeleteAndFree(TabIndex);
end;
{ @end $5F6134 }

{ @routine $5F616C TXGuiListBox_GetCount }
function TXGuiListBox.GetCount: Integer;
begin
  Result := FTabs.Count;
end;
{ @end $5F616C }

{ @routine $5F6178 TXGuiListBox_GetTabsByIndex }
function TXGuiListBox.GetTabsByIndex(Index: Integer): TXGuiListTab;
begin
  if Cardinal(Index) < FTabs.Count then
    Result := TXGuiListTab(FTabs.Get(Index))
  else
    Result := nil;
end;
{ @end $5F6178 }

{ @routine $5F61B4 TXGuiComboBox_Create }
constructor TXGuiComboBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FInputOptions := FInputOptions + [ceMouse];
  FListBox := TXGuiListBox(AddNewChild(TXGuiListBox));
  FListBox.FRenderDisabled := True;
  FListBox.SetVisible(False);
  FListBox.FVerticalAlignment := valParentBottom;
  FListBox.FHorizontalAlignment := halParentMiddle;
  FListBox.FPositionX := 0;
  FListBox.FPositionY := 0;
  FListBox.FOnChange := OnItemSelect;
  FListBox.FComboBox := Self;
end;
{ @end $5F61B4 }

{ @routine $5F6268 TXGuiComboBox_Destroy }
destructor TXGuiComboBox.Destroy;
begin
  if OpenComboBox = Self then
    OpenComboBox := nil;
  inherited Destroy;
end;
{ @end $5F6268 }

{ @routine $5F629C TXGuiComboBox_CloseUp }
procedure TXGuiComboBox.CloseUp;
begin
  if GetIsDropped then
  begin
    FListBox.SetVisible(False);
    OpenComboBox := nil;
  end;
end;
{ @end $5F629C }

{ @routine $5F62C0 TXGuiComboBox_DropDown }
procedure TXGuiComboBox.DropDown;
begin
  if not GetIsDropped then
  begin
    if Assigned(OpenComboBox) then
      OpenComboBox.CloseUp;
    OpenComboBox := Self;
    FListBox.SetVisible(True);
    if FListBox.GetItemsCount - FListBox.FVisibleRows > 0 then
    begin
      if FListBox.FItemIndex >= 0 then
        FListBox.SetTopRow(FListBox.FItemIndex - FListBox.FVisibleRows div 2)
      else
        FListBox.SetTopRow(-1);
      FListBox.FScrollBar.SetScrollPosition(FListBox.FTopIndex /
        (FListBox.GetItemsCount - FListBox.FVisibleRows));
    end
    else
      FListBox.FScrollBar.SetScrollPosition(0);
  end;
end;
{ @end $5F62C0 }

{ @routine $5F6390 TXGuiComboBox_GetIsDropped }
function TXGuiComboBox.GetIsDropped: Boolean;
begin
  Result := OpenComboBox = Self;
end;
{ @end $5F6390 }

{ @routine $5F639C TXGuiComboBox_RenderComboBox }
procedure TXGuiComboBox.RenderComboBox(var RCI: TRenderContextInfo);
begin
  FListBox.FRenderDisabled := False;
  FListBox.DoRender(RCI, True, True);
  FListBox.FRenderDisabled := True;
end;
{ @end $5F639C }

{ @routine $5F63D0 TXGuiComboBox_InternalRender }
procedure TXGuiComboBox.InternalRender(var RCI: TRenderContextInfo);
begin
  if FListBox.FWideMode then
    SetWideCaption(FListBox.GetItemWByIndex(FListBox.FItemIndex))
  else
    SetCaption(FListBox.GetItemAByIndex(FListBox.FItemIndex));
  inherited InternalRender(RCI);
end;
{ @end $5F63D0 }

{ @routine $5F6470 TXGuiComboBox_InternalMouseDown }
procedure TXGuiComboBox.InternalMouseDown(Shift: TShiftState; Button: TMouseButton; X, Y: Integer);
begin
  if GetIsDropped then
    CloseUp
  else
    DropDown;
  DoGuiHookEvent(Self, geMouseDown);
end;
{ @end $5F6470 }

{ @routine $5F64A0 TXGuiComboBox_InternalMouseUp }
procedure TXGuiComboBox.InternalMouseUp(Shift: TShiftState; Button: TMouseButton; X, Y: Integer);
begin
end;
{ @end $5F64A0 }

{ @routine $5F64A8 TXGuiComboBox_OnItemSelect }
procedure TXGuiComboBox.OnItemSelect(Sender: TObject);
begin
  if Assigned(FOnChange) then
    FOnChange(Self);
end;
{ @end $5F64A8 }

{ @routine $5F64C8 TXGuiComboBox_SetBitmapFont }
procedure TXGuiComboBox.SetBitmapFont(Value: TOSWCustomBitmapFont);
begin
  inherited SetBitmapFont(Value);
  FListBox.SetBitmapFont(Value);
end;
{ @end $5F64C8 }

{ @routine $5F64EC TXGuiComboBox_SetVectorFont }
procedure TXGuiComboBox.SetVectorFont(Value: TOSWSpaceText2D);
begin
  inherited SetVectorFont(Value);
  FListBox.SetVectorFont(Value);
end;
{ @end $5F64EC }

{ @routine $5F6510 TXGuiComboBox_SetMaterialLibrary }
procedure TXGuiComboBox.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  inherited SetMaterialLibrary(Value);
  FListBox.SetMaterialLibrary(Value);
end;
{ @end $5F6510 }

// @unit-initialization $5F657C
// @unit-finalization $5F6534
initialization
  RegisterGuiClass(TXGuiListBox);
  RegisterGuiClass(TXGuiComboBox);
end.
