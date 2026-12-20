unit XEditControl;
{$I oc3.inc}

{ The text edit control of the game GUI, native unit XEditControl: TXEditControl (VMT 0x5A6D00, parent
  OSWGui.TOSWImageGuiControl, size 0x290; no published properties). Ported from this repository's decomp/
  recovery and the disassembly of decomp/game-g/cossacks.exe (image base 0x400000).

  Virtual slots (VMT offset: own body / introducing body; an override keeps the name of the slot's introducing
  method, see port/game/OSWGui.pas):
    $08 Assign 0x5A7524            $2C Create 0x5A6ECC            $30 DoProgress 0x5A7A74
    $C8 render 0x5A730C            $CC load from stream 0x5A75C4  $D0 save to stream 0x5A780C
    $D4 load from parser 0x5A7624  $D8 save to parser 0x5A7858
    $F4 mouse enter 0x5A7BB4       $F8 mouse leave 0x5A7BE4       $FC key press 0x5A7228
    $104 key (slot 65) 0x5A6F58    $110 focus got 0x5A7A5C        $140 caption setter 0x5A7994

  The caret (FEditChar, '|' by default) is inserted into the caption at FSelStart while the control is focused and
  the shared blink state (G00903F98, toggled every 0.5 s by DoProgress) is on.
  The control's stream data (Sub_008688B8 / Sub_00868D54: EditChar 1 byte, SelStart 4, MaxLength 4, then the
  inherited data) keeps the native byte order. Routines without a native name are Sub_<VA8>. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWScene, OSWTexture, OSWSerializer, OSWGui, OSWBitmapFont;

type
  TXEditControl = class(TOSWImageGuiControl)
  private
    FNormalMat: AnsiString;                       { 268 }
    FHoverMat: AnsiString;                        { 26C }
    F270: Integer;                                { 270 layout-only (no instruction of the unit addresses it) }
    F274: Integer;                                { 274 layout-only }
    FSelStart: Integer;                           { 278 }
    FEditChar: AnsiChar;                          { 27C }
    FMaxLength: Integer;                          { 280 }
    FEditFilter: AnsiString;                      { 284 }
    FScrollOffset: Single;                        { 288 }
    FMultiLine: Boolean;                          { 28C }
  public
    constructor Create(AOwner: TComponent); override;                            { 0x5A6ECC }
    destructor Destroy; override;                                                { 0x5A6F30 }
    procedure Assign(Source: TPersistent); override;                             { 0x5A7524 }
    procedure Sub_00890850(const progressTime: TProgressTimes); override;          { 0x5A7A74 }
    procedure Sub_00869254(var rci: TRenderContextInfo); override;               { 0x5A730C render }
    procedure Sub_008688B8(Stream: TStream); override;                           { 0x5A75C4 load from stream }
    procedure Sub_00868D54(Stream: TStream); override;                           { 0x5A780C save to stream }
    procedure Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean); override;    { 0x5A7624 load from parser }
    procedure Sub_00868E68(Data: TOSWParserStruct); override;                    { 0x5A7858 save to parser }
    procedure Sub_00869F6C(Shift: TShiftState; X, Y: Integer); override;         { 0x5A7BB4 mouse enter }
    procedure Sub_00869FBC(Shift: TShiftState; X, Y: Integer); override;         { 0x5A7BE4 mouse leave }
    procedure Sub_00869EF0(var Key: Char); override;                             { 0x5A7228 key press }
    procedure Sub_00869EC8(var Key: Word; Shift: TShiftState); override;         { 0x5A6F58 key }
    procedure Sub_0086A18C; override;                                            { 0x5A7A5C focus got }
    procedure Sub_0086BF48(const Value: AnsiString); override;                   { 0x5A7994 caption }

    procedure Sub_005A7A04(Value: Integer);                                      { set SelStart }
    procedure Sub_005A7ACC(Value: Integer);                                      { set MaxLength }
    procedure Sub_005A7B14(Font: TOSWCustomBitmapFont; Index: Integer; var CharWidth: Integer;
      var Pos: TVector);                                                            { caret scroll callback of the text drawer }
    procedure Sub_005A7C14(const Value: AnsiString);                             { set HoverMat }
    procedure Sub_005A7C44(const Value: AnsiString);                             { set NormalMat }

    property SelStart: Integer read FSelStart write Sub_005A7A04;
    property EditChar: AnsiChar read FEditChar write FEditChar;
    property MaxLength: Integer read FMaxLength write Sub_005A7ACC;
    property EditFilter: AnsiString read FEditFilter write FEditFilter;
    property NormalMat: AnsiString read FNormalMat write Sub_005A7C44;
    property HoverMat: AnsiString read FHoverMat write Sub_005A7C14;
    property ScrollOffset: Single read FScrollOffset write FScrollOffset;
    property MultiLine: Boolean read FMultiLine write FMultiLine;
    { aliases used by XDScriptGui }
    property FNormalMaterialName: AnsiString read FNormalMat write FNormalMat;
    property FHoverMaterialName: AnsiString read FHoverMat write FHoverMat;
    property FPasswordChar: AnsiChar read FEditChar write FEditChar;
    property FFilter: AnsiString read FEditFilter write FEditFilter;
  end;

var
  G00903F94: Single;          { 0x00903F94: caret blink timer (seconds) }
  G00903F98: Boolean;         { 0x00903F98: caret visible }

implementation

uses
  Windows, OSWGeometry;

{ The game reads the clipboard with VCL's Clipboard.AsText (CF_TEXT, the ANSI code page). The same data is read
  here through the Windows clipboard API, without any UTF-8 conversion. }
function ClipboardAsText: AnsiString;
var
  Data: THandle;
  P: PAnsiChar;
begin
  Result := '';
  if not OpenClipboard(0) then
    Exit;
  try
    Data := GetClipboardData(CF_TEXT);
    if Data <> 0 then
    begin
      P := GlobalLock(Data);
      try
        if P <> nil then
          Result := P;
      finally
        GlobalUnlock(Data);
      end;
    end;
  finally
    CloseClipboard;
  end;
end;

{ 0x5A6ECC }
constructor TXEditControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEvents := FEvents + [ceMouse, ceKeyPress, ceFocuseAble];
  FEditChar := '|';
  FEditFilter := '';
  FMultiLine := False;
end;

{ 0x5A6F30 }
destructor TXEditControl.Destroy;
begin
  inherited Destroy;
end;

{ 0x5A6F58: caret movement and editing keys (Delete, Left, Right, Home, End, Backspace, Up, Down, Ctrl+V) }
procedure TXEditControl.Sub_00869EC8(var Key: Word; Shift: TShiftState);
var
  I, N: Integer;
  Found: Boolean;
begin
  inherited Sub_00869EC8(Key, Shift);
  G00903F98 := True;
  G00903F94 := 0.25;
  {$PUSH}{$R-}
  case Key of
    46:
      if Length(FCaption) >= FSelStart then
        Delete(FCaption, FSelStart, 1);
    37:
      if FSelStart > 1 then
        Dec(FSelStart);
    39:
      if Length(FCaption) + 1 > FSelStart then
        Inc(FSelStart);
    36:
      if FSelStart > 1 then
        FSelStart := 1;
    35:
      if Length(FCaption) + 1 > FSelStart then
        FSelStart := Length(FCaption) + 1;
    8:
      if FSelStart > 1 then
      begin
        Delete(FCaption, FSelStart - 1, 1);
        Dec(FSelStart);
      end;
    38:
      begin
        Found := False;
        if Length(FCaption) > 0 then
          { reads FCaption[0] (the byte before the text) when no line break is found, as the game does }
          for I := FSelStart downto 0 do
            if PAnsiChar(Pointer(FCaption))[I - 1] = #13 then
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
    40:
      begin
        Found := False;
        if Length(FCaption) > 0 then
        begin
          N := Length(FCaption);
          for I := FSelStart to N do
            if PAnsiChar(Pointer(FCaption))[I - 1] = #13 then
            begin
              Found := True;
              FSelStart := I + 1;
              if Length(FCaption) < FSelStart then
                FSelStart := Length(FCaption);
              Break;
            end;
        end;
        if not Found then
          FSelStart := Length(FCaption) + 1;
      end;
    86:
      if ssCtrl in Shift then
      begin
        Insert(ClipboardAsText, FCaption, FSelStart);
        Inc(FSelStart, Length(ClipboardAsText));
      end;
  end;
  {$POP}
  if FSelStart <= 1 then
    FScrollOffset := 0;
end;

{ 0x5A7228: inserts printable characters (and #13 when multi-line), limited by MaxLength and EditFilter }
procedure TXEditControl.Sub_00869EF0(var Key: Char);
begin
  inherited Sub_00869EF0(Key);
  G00903F98 := True;
  G00903F94 := 0.25;
  if not ((Key >= #32) or ((Key = #13) and FMultiLine)) then
    Exit;
  if (FMaxLength <> 0) and (Length(FCaption) >= FMaxLength) then
    Exit;
  if (FEditFilter <> '') and not (Pos(AnsiString(Key), FEditFilter) > 0) and
    not ((Key = #13) and FMultiLine) then
    Exit;
  Insert(AnsiString(Key), FCaption, FSelStart);
  Inc(FSelStart);
end;

{ 0x5A730C: image, then the caption (with the caret while focused) clipped to the control's logic rectangle }
procedure TXEditControl.Sub_00869254(var rci: TRenderContextInfo);
var
  S: AnsiString;
  Ok: Boolean;
  R, Clip: TRect;
  C: TVector;
begin
  if Sub_0086C89C <> '' then
    Sub_0086CF5C(rci);
  if (FBitmapFont = nil) and (FSpaceText = nil) then
    Exit;
  Ok := (FLogicWidth > 0) and (FLogicHeight > 0);
  if Ok then
  begin
    R.Left := OSWGeometry.Sub_004A6A5C(Position.X);
    R.Top := OSWGeometry.Sub_004A6A5C(Position.Y);
    R.Right := OSWGeometry.Sub_004A6A5C(FLogicWidth * FAbsoluteScaleX + R.Left);
    R.Bottom := OSWGeometry.Sub_004A6A5C(FLogicHeight * FAbsoluteScaleY + R.Top);
    if OSWGui.Sub_00867DC4 > 0 then
    begin
      OSWGui.Sub_00867F14(Clip);
      if not IntersectRect(R, R, Clip) then
        Exit;
    end;
    OSWGui.Sub_00867DCC(R, Scene, Clip);
  end;
  if (gbsBlinkColor in FBlinkState) and (gbsBlinkPhase in FBlinkState) and Sub_0086914C then
    C := FTextBlinkColor
  else
    C := FTextColor;
  if Sub_0086A1CC and G00903F98 then
  begin
    S := FCaption;
    Insert(AnsiString(FEditChar), S, FSelStart);
    Sub_0086B018(rci, C, FScrollOffset, 0, S, -1, -1, Sub_005A7B14);
  end
  else
    Sub_0086B018(rci, C, FScrollOffset, 0, FCaption, -1, -1, Sub_005A7B14);
  if Ok then
    OSWGui.Sub_00867E84(Clip, Scene);
end;

{ 0x5A7524 }
procedure TXEditControl.Assign(Source: TPersistent);
begin
  if Source is TXEditControl then
  begin
    Sub_004C99F0;
    FSelStart := TXEditControl(Source).FSelStart;
    FEditChar := TXEditControl(Source).FEditChar;
    FMaxLength := TXEditControl(Source).FMaxLength;
    FEditFilter := TXEditControl(Source).FEditFilter;
    FNormalMat := TXEditControl(Source).FNormalMat;
    FHoverMat := TXEditControl(Source).FHoverMat;
    inherited Assign(Source);
    Sub_004C99F4;
  end
  else
    inherited Assign(Source);
end;

{ 0x5A75C4 }
procedure TXEditControl.Sub_008688B8(Stream: TStream);
begin
  Sub_004C99F0;
  Stream.Read(FEditChar, 1);
  Stream.Read(FSelStart, 4);
  Stream.Read(FMaxLength, 4);
  inherited Sub_008688B8(Stream);
  Sub_004C99F4;
end;

{ 0x5A7624: BeginUpdate is called a second time at the end instead of EndUpdate, as in the game }
procedure TXEditControl.Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean);
var
  S: AnsiString;
begin
  if Data = nil then
    Exit;
  Sub_004C99F0;
  if Reset then
  begin
    FSelStart := 0;
    FEditChar := '|';
    FMaxLength := 0;
    FEditFilter := '';
  end;
  FSelStart := Data.Sub_00896A8C('SelStart', FSelStart);
  S := Data.Sub_00896BAC('EditChar', AnsiString(FEditChar));
  if Length(S) > 0 then
    FEditChar := S[1];
  FMaxLength := Data.Sub_00896A8C('MaxLength', FMaxLength);
  FEditFilter := Data.Sub_00896BAC('EditFilter', FEditFilter);
  FNormalMat := Data.Sub_00896BAC('NormalMat', FNormalMat);
  FHoverMat := Data.Sub_00896BAC('HoverMat', FHoverMat);
  inherited Sub_008689D0(Data, Reset);
  Sub_004C99F0;
end;

{ 0x5A780C }
procedure TXEditControl.Sub_00868D54(Stream: TStream);
begin
  Stream.Write(FEditChar, 1);
  Stream.Write(FSelStart, 4);
  Stream.Write(FMaxLength, 4);
  inherited Sub_00868D54(Stream);
end;

{ 0x5A7858 }
procedure TXEditControl.Sub_00868E68(Data: TOSWParserStruct);
begin
  if Data = nil then
    Exit;
  Data.Sub_008970B0('SelStart', FSelStart);
  Data.Sub_008971C4('EditChar', AnsiString(FEditChar));
  Data.Sub_008970B0('MaxLength', FMaxLength);
  Data.Sub_008971C4('EditFilter', FEditFilter);
  Data.Sub_008971C4('NormalMat', FNormalMat);
  Data.Sub_008971C4('HoverMat', FHoverMat);
  inherited Sub_00868E68(Data);
end;

{ 0x5A7994: the caption is stored directly (no inherited call) and cut to MaxLength }
procedure TXEditControl.Sub_0086BF48(const Value: AnsiString);
begin
  FCaption := Value;
  if (FMaxLength <> 0) and (Length(FCaption) > FMaxLength) then
    Delete(FCaption, FMaxLength, Length(FCaption));
  FSelStart := Length(FCaption) + 1;
  if FSelStart <= 1 then
    FScrollOffset := 0;
end;

{ 0x5A7A04 }
procedure TXEditControl.Sub_005A7A04(Value: Integer);
begin
  FSelStart := Value;
  if Value > Length(FCaption) + 1 then
    FSelStart := Length(FCaption) + 1
  else if FSelStart < 0 then
    FSelStart := 0;
  if FSelStart <= 1 then
    FScrollOffset := 0;
end;

{ 0x5A7A5C }
procedure TXEditControl.Sub_0086A18C;
begin
  inherited Sub_0086A18C;
  G00903F98 := True;
  G00903F94 := 0.25;
end;

{ 0x5A7A74: the caret blinks every 0.5 s while the control is focused }
procedure TXEditControl.Sub_00890850(const progressTime: TProgressTimes);
begin
  if Sub_0086A1CC then
  begin
    G00903F94 := G00903F94 - progressTime.deltaTime;
    if G00903F94 <= 0 then
    begin
      G00903F98 := not G00903F98;
      G00903F94 := 0.5;
    end;
  end;
  inherited Sub_00890850(progressTime);
end;

{ 0x5A7ACC }
procedure TXEditControl.Sub_005A7ACC(Value: Integer);
begin
  FMaxLength := Value;
  if (FMaxLength <> 0) and (Length(FCaption) > FMaxLength) then
    Delete(FCaption, FMaxLength, Length(FCaption));
end;

{ 0x5A7B14: called by the text drawer for every character; keeps the caret inside the control by scrolling }
procedure TXEditControl.Sub_005A7B14(Font: TOSWCustomBitmapFont; Index: Integer; var CharWidth: Integer;
  var Pos: TVector);
begin
  if Sub_0086A1CC and (Index = FSelStart) and (FLogicWidth > 0) then
  begin
    if G00903F98 then
      Pos[0] := Pos[0] - (CharWidth + Font.HSpace);
    if FLogicWidth < Pos[0] then
      FScrollOffset := FLogicWidth - (Pos[0] - FScrollOffset)
    else if Pos[0] < 0 then
      FScrollOffset := FScrollOffset - Pos[0];
  end;
end;

{ 0x5A7BB4 }
procedure TXEditControl.Sub_00869F6C(Shift: TShiftState; X, Y: Integer);
begin
  inherited Sub_00869F6C(Shift, X, Y);
  Sub_0086C8B8(FHoverMat);
end;

{ 0x5A7BE4 }
procedure TXEditControl.Sub_00869FBC(Shift: TShiftState; X, Y: Integer);
begin
  inherited Sub_00869FBC(Shift, X, Y);
  Sub_0086C8B8(FNormalMat);
end;

{ 0x5A7C14 }
procedure TXEditControl.Sub_005A7C14(const Value: AnsiString);
begin
  FHoverMat := Value;
  if OSWGui.Sub_00867F2C = Self then
    Sub_0086C8B8(FHoverMat);
end;

{ 0x5A7C44 }
procedure TXEditControl.Sub_005A7C44(const Value: AnsiString);
begin
  FNormalMat := Value;
  if OSWGui.Sub_00867F2C <> Self then
    Sub_0086C8B8(FNormalMat);
end;

initialization
  { 0x5A7CA4 }
  G00903F98 := True;
  OSWGui.Sub_00867F3C(TXEditControl);

{ 0x5A7C74: the finalization only counts the unit's init counter (0x00903F90) }

end.
