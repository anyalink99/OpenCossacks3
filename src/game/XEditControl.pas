unit XEditControl;

interface

uses OSWState, Classes, OSWGui, OSWSerializer, OSWMisc, OSWScene, OSWBitmapFont, OSWGeometry, OSWTexture;

type
  TXEditControl = class(TOSWImageGuiControl) // @size $290
  public
    FStateNormalMaterial: AnsiString; // @offset $268
    FStateHoverMaterial: AnsiString; // @offset $26C
    FReserved270: array[0..1] of Cardinal; // @offset $270
    FSelStart: Integer; // @offset $278
    FCaretChar: Char; // @offset $27C
    FMaxTextLength: Integer; // @offset $280
    FEditFilter: AnsiString; // @offset $284
    FHorizontalOffset: Single; // @offset $288
    FEditMultiLineMode: Boolean; // @offset $28C
    procedure SetSelStart(SelStart: Integer); // @addr $5A7A04
    procedure SetMaxLength(MaxLen: Integer); // @addr $5A7ACC
    constructor Create(AOwner: TComponent); override; // @addr $5A6ECC
    destructor Destroy; override; // @addr $5A6F30
    procedure Assign(Source: TPersistent); override; // @addr $5A7524
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $5A75C4
    procedure SaveToBinStream(Stream: TStream); override; // @addr $5A780C
    procedure LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean); override; // @addr $5A7624
    procedure SaveToStruct(Parser: TOSWParserStruct); override; // @addr $5A7858
    procedure SetCaption(const Value: AnsiString); override; // @addr $5A7994
    procedure InternalMouseEnter(Shift: TShiftState; X, Y: Integer); override; // @addr $5A7BB4
    procedure InternalMouseLeave(Shift: TShiftState; X, Y: Integer); override; // @addr $5A7BE4
    procedure SetHoverMat(const Value: AnsiString); // @addr $5A7C14
    procedure SetNormalMat(const Value: AnsiString); // @addr $5A7C44
    procedure InternalFocusEnter; override; // @addr $5A7A5C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $5A7A74
    procedure InternalKeyPress(var Key: Char); override; // @addr $5A7228
    procedure InternalKeyRepeat(var Key: Word; Shift: TShiftState); override; // @addr $5A6F58
    procedure OnRenderChar(Font: TOSWCustomBitmapFont; Index: Integer;
      Info: POSWCharInfo; var Position: TVector); // @addr $5A7B14
    procedure InternalRender(var RCI: TRenderContextInfo); override; // @addr $5A730C @slot $C8
  end;

implementation

uses {$IFDEF LINUX}LCLType, Types{$ELSE}Windows{$ENDIF}, Clipbrd{$IFDEF FPC}{$IFNDEF LINUX}, OSWApplicationFileIO{$ENDIF}{$ENDIF};

var
  CaretBlinkTime: Single; // @addr $903F94
  CaretVisible: Boolean; // @addr $903F98

{ @routine $5A6ECC TXEditControl_Create }
constructor TXEditControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FInputOptions := FInputOptions + [ceMouse, ceKeyboard, ceFocuseAble];
  FCaretChar := '|';
  FEditFilter := '';
  FEditMultiLineMode := False;
end;
{ @end $5A6ECC }

{ @routine $5A6F30 TXEditControl_Destroy }
destructor TXEditControl.Destroy;
begin
  inherited Destroy;
end;
{ @end $5A6F30 }

{ @routine $5A6F58 TXEditControl_InternalKeyRepeat }
procedure TXEditControl.InternalKeyRepeat(var Key: Word; Shift: TShiftState);
var
  I: Integer;
  Found: Boolean;
  {$IFDEF FPC}{$IFNDEF LINUX}
  PasteText: AnsiString;
  {$ENDIF}{$ENDIF}
begin
  inherited InternalKeyRepeat(Key, Shift);
  CaretVisible := True;
  CaretBlinkTime := 0.25;
  case Key of
    VK_DELETE:
      if FSelStart <= Length(FText) then
        Delete(FText, FSelStart, 1);
    VK_LEFT:
      if FSelStart > 1 then
        Dec(FSelStart);
    VK_RIGHT:
      if Length(FText) + 1 > FSelStart then
        Inc(FSelStart);
    VK_HOME:
      if FSelStart > 1 then
        FSelStart := 1;
    VK_END:
      if Length(FText) + 1 > FSelStart then
        FSelStart := Length(FText) + 1;
    VK_BACK:
      if FSelStart > 1 then
      begin
        Delete(FText, FSelStart - 1, 1);
        Dec(FSelStart);
      end;
    VK_UP:
      begin
        Found := False;
        if Length(FText) > 0 then
          for I := FSelStart downto 0 do
            if FText[I] = #13 then
            begin
              Found := True;
              FSelStart := I - 1;
              if FSelStart < 0 then
                FSelStart := 0;
              Break;
            end;
        if not Found then
          FSelStart := 1;
      end;
    VK_DOWN:
      begin
        Found := False;
        if Length(FText) > 0 then
          for I := FSelStart to Length(FText) do
            if FText[I] = #13 then
            begin
              Found := True;
              FSelStart := I + 1;
              if Length(FText) < FSelStart then
                FSelStart := Length(FText);
              Break;
            end;
        if not Found then
          FSelStart := Length(FText) + 1;
      end;
    Ord('V'):
      if ssCtrl in Shift then
      begin
        {$IFDEF FPC}{$IFNDEF LINUX}
        PasteText := OSWUtf8ToAcp(Clipboard.AsText);
        if (FMaxTextLength > 0) and (Length(FText) + Length(PasteText) > FMaxTextLength) then
          SetLength(PasteText, FMaxTextLength - Length(FText));
        if PasteText <> '' then
        begin
          System.Insert(PasteText, FText, FSelStart);
          FSelStart := FSelStart + Length(PasteText);
        end;
        {$ELSE}
        System.Insert(Clipboard.AsText, FText, FSelStart);
        FSelStart := FSelStart + Length(Clipboard.AsText);
        {$ENDIF}{$ELSE}
        System.Insert(Clipboard.AsText, FText, FSelStart);
        FSelStart := FSelStart + Length(Clipboard.AsText);
        {$ENDIF}
      end;
  end;
  if FSelStart <= 1 then
    FHorizontalOffset := 0;
end;
{ @end $5A6F58 }

{ @routine $5A7228 TXEditControl_InternalKeyPress }
procedure TXEditControl.InternalKeyPress(var Key: Char);
begin
  inherited InternalKeyPress(Key);
  CaretVisible := True;
  CaretBlinkTime := 0.25;
  if ((Key >= ' ') or ((Key = #13) and FEditMultiLineMode)) and
     ((FMaxTextLength = 0) or (Length(FText) < FMaxTextLength)) and
     ((FEditFilter = '') or (Pos(Key, FEditFilter) > 0) or
      ((Key = #13) and FEditMultiLineMode)) then
  begin
    System.Insert(Key, FText, FSelStart);
    Inc(FSelStart);
  end;
end;
{ @end $5A7228 }

{ @routine $5A730C TXEditControl_InternalRender }
procedure TXEditControl.InternalRender(var RCI: TRenderContextInfo);
var
  TextWithCaret: AnsiString;
  Color: TVector;
  Bounds, PreviousClip: TRect;
  ClipText: Boolean;
begin
  if GetMaterialName <> '' then InternalRenderImage(RCI);
  if (FBitmapFont <> nil) or (FWideFont <> nil) then
  begin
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
        if not {$IFDEF LINUX}Types{$ELSE}Windows{$ENDIF}.IntersectRect(Bounds, Bounds, PreviousClip) then Exit;
      end;
      PreviousClip := EnterScissorMode(Bounds, Scene);
    end;
    if (gbmText in FBlinkOptions) and (gbmBlinkOn in FBlinkOptions) and GetIsBlinked then Color := FBlinkColor
    else Color := FColor;
    if GetFocused and CaretVisible then
    begin
      TextWithCaret := FText;
      System.Insert(FCaretChar, TextWithCaret, FSelStart);
      DoRenderTextA(RCI, FHorizontalOffset, 0, Color, TextWithCaret, -1, -1, OnRenderChar);
    end
    else
      DoRenderTextA(RCI, FHorizontalOffset, 0, Color, FText, -1, -1, OnRenderChar);
    if ClipText then ExitScissorMode(PreviousClip, Scene);
  end;
end;
{ @end $5A730C }

{ @routine $5A7524 TXEditControl_Assign }
procedure TXEditControl.Assign(Source: TPersistent);
begin
  if Source is TXEditControl then
  begin
    BeginUpdate;
    with TXEditControl(Source) do
    begin
      Self.FSelStart := FSelStart;
      Self.FCaretChar := FCaretChar;
      Self.FMaxTextLength := FMaxTextLength;
      Self.FEditFilter := FEditFilter;
      Self.FStateNormalMaterial := FStateNormalMaterial;
      Self.FStateHoverMaterial := FStateHoverMaterial;
    end;
    inherited Assign(Source);
    EndUpdate;
  end
  else
    inherited Assign(Source);
end;
{ @end $5A7524 }

{ @routine $5A75C4 TXEditControl_LoadFromBinStream }
procedure TXEditControl.LoadFromBinStream(Stream: TStream);
begin
  BeginUpdate;
  Stream.Read(FCaretChar, SizeOf(FCaretChar));
  Stream.Read(FSelStart, SizeOf(FSelStart));
  Stream.Read(FMaxTextLength, SizeOf(FMaxTextLength));
  inherited LoadFromBinStream(Stream);
  EndUpdate;
end;
{ @end $5A75C4 }

{ @routine $5A7624 TXEditControl_LoadFromStruct }
procedure TXEditControl.LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean);
var
  Caret: AnsiString;
begin
  if Assigned(Parser) then
  begin
    BeginUpdate;
    if Reset then
    begin
      FSelStart := 0;
      FCaretChar := '|';
      FMaxTextLength := 0;
      FEditFilter := '';
    end;
    FSelStart := Parser.ReadAsInteger('SelStart', FSelStart);
    Caret := Parser.ReadAsString('EditChar', FCaretChar);
    if Length(Caret) > 0 then
      FCaretChar := Caret[1];
    FMaxTextLength := Parser.ReadAsInteger('MaxLength', FMaxTextLength);
    FEditFilter := Parser.ReadAsString('EditFilter', FEditFilter);
    FStateNormalMaterial := Parser.ReadAsString('NormalMat', FStateNormalMaterial);
    FStateHoverMaterial := Parser.ReadAsString('HoverMat', FStateHoverMaterial);
    inherited LoadFromStruct(Parser, Reset);
    BeginUpdate;
  end;
end;
{ @end $5A7624 }

{ @routine $5A780C TXEditControl_SaveToBinStream }
procedure TXEditControl.SaveToBinStream(Stream: TStream);
begin
  Stream.Write(FCaretChar, SizeOf(FCaretChar));
  Stream.Write(FSelStart, SizeOf(FSelStart));
  Stream.Write(FMaxTextLength, SizeOf(FMaxTextLength));
  inherited SaveToBinStream(Stream);
end;
{ @end $5A780C }

{ @routine $5A7858 TXEditControl_SaveToStruct }
procedure TXEditControl.SaveToStruct(Parser: TOSWParserStruct);
begin
  if Assigned(Parser) then
  begin
    Parser.WriteAsInteger('SelStart', FSelStart);
    Parser.WriteAsString('EditChar', FCaretChar);
    Parser.WriteAsInteger('MaxLength', FMaxTextLength);
    Parser.WriteAsString('EditFilter', FEditFilter);
    Parser.WriteAsString('NormalMat', FStateNormalMaterial);
    Parser.WriteAsString('HoverMat', FStateHoverMaterial);
    inherited SaveToStruct(Parser);
  end;
end;
{ @end $5A7858 }

{ @routine $5A7994 TXEditControl_SetCaption }
procedure TXEditControl.SetCaption(const Value: AnsiString);
begin
  FText := Value;
  if (FMaxTextLength <> 0) and (Length(FText) > FMaxTextLength) then
    Delete(FText, FMaxTextLength, Length(FText));
  FSelStart := Length(FText) + 1;
  if FSelStart <= 1 then
    FHorizontalOffset := 0;
end;
{ @end $5A7994 }

{ @routine $5A7A04 TXEditControl_SetSelStart }
procedure TXEditControl.SetSelStart(SelStart: Integer);
begin
  FSelStart := SelStart;
  if FSelStart > Length(FText) + 1 then
    FSelStart := Length(FText) + 1
  else if FSelStart < 0 then
    FSelStart := 0;
  if FSelStart <= 1 then
    FHorizontalOffset := 0;
end;
{ @end $5A7A04 }

{ @routine $5A7A5C TXEditControl_InternalFocusEnter }
procedure TXEditControl.InternalFocusEnter;
begin
  inherited InternalFocusEnter;
  CaretVisible := True;
  CaretBlinkTime := 0.25;
end;
{ @end $5A7A5C }

{ @routine $5A7A74 TXEditControl_DoProgress }
procedure TXEditControl.DoProgress(const Times: TProgressTimes);
begin
  if GetFocused then
  begin
    CaretBlinkTime := CaretBlinkTime - Times.DeltaTime;
    if CaretBlinkTime <= 0 then
    begin
      CaretVisible := not CaretVisible;
      CaretBlinkTime := 0.5;
    end;
  end;
  inherited DoProgress(Times);
end;
{ @end $5A7A74 }

{ @routine $5A7ACC TXEditControl_SetMaxLength }
procedure TXEditControl.SetMaxLength(MaxLen: Integer);
begin
  FMaxTextLength := MaxLen;
  if (FMaxTextLength <> 0) and (Length(FText) > FMaxTextLength) then
    Delete(FText, FMaxTextLength, Length(FText));
end;
{ @end $5A7ACC }

{ @routine $5A7B14 TXEditControl_OnRenderChar }
procedure TXEditControl.OnRenderChar(Font: TOSWCustomBitmapFont; Index: Integer;
  Info: POSWCharInfo; var Position: TVector);
begin
  if GetFocused and (Index = FSelStart) and (FLogicWidth > 0) then
  begin
    if CaretVisible then Position[0] := Position[0] - (Info^.Width + Font.FHSpace);
    if FLogicWidth < Position[0] then
      FHorizontalOffset := FLogicWidth - (Position[0] - FHorizontalOffset)
    else if Position[0] < 0 then
      FHorizontalOffset := FHorizontalOffset - Position[0];
  end;
end;
{ @end $5A7B14 }

{ @routine $5A7BB4 TXEditControl_InternalMouseEnter }
procedure TXEditControl.InternalMouseEnter(Shift: TShiftState; X, Y: Integer);
begin
  inherited InternalMouseEnter(Shift, X, Y);
  SetMaterialName(FStateHoverMaterial);
end;
{ @end $5A7BB4 }

{ @routine $5A7BE4 TXEditControl_InternalMouseLeave }
procedure TXEditControl.InternalMouseLeave(Shift: TShiftState; X, Y: Integer);
begin
  inherited InternalMouseLeave(Shift, X, Y);
  SetMaterialName(FStateNormalMaterial);
end;
{ @end $5A7BE4 }

{ @routine $5A7C14 TXEditControl_SetHoverMat }
procedure TXEditControl.SetHoverMat(const Value: AnsiString);
begin
  FStateHoverMaterial := Value;
  if Self = GetControlUnderMouse then
    SetMaterialName(FStateHoverMaterial);
end;
{ @end $5A7C14 }

{ @routine $5A7C44 TXEditControl_SetNormalMat }
procedure TXEditControl.SetNormalMat(const Value: AnsiString);
begin
  FStateNormalMaterial := Value;
  if Self <> GetControlUnderMouse then
    SetMaterialName(FStateNormalMaterial);
end;
{ @end $5A7C44 }

// @unit-initialization $5A7CA4
// @unit-finalization $5A7C74
initialization
  CaretVisible := True;
  RegisterGuiClass(TXEditControl);
finalization
end.
