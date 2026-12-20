unit OSWSpaceText;
{$I oc3.inc}

{ 3D / 2D outline text (native unit OSWSpaceText, code 0x53EC18..0x541400). Layout from port\decl\OSWSpaceText.pas.
  PORT: TODO partial unit: text extent / wrap / glyph metrics are ported; the text mesh build (0x53F6E0..0x540124,
  0x540354) and the font entry build of the font manager (0x5405F4..0x5411EC) are not ported yet. TOSWTextAdjust setters written from the disassembly of decomp/game-g/cossacks.exe. }

interface

uses
  Classes, Graphics, Math, OSWScene, OSWVectorTypes, OSWMisc, OSWTexture, OSWPersistentClasses;

type
  TSpaceTextCharRange = (stcrAlphaNum, stcrNumbers, stcrAll, stcrUnicode);
  TOSWTextHorzAdjust = (haLeft, haCenter, haRight);
  TOSWTextVertAdjust = (vaTop, vaCenter, vaBottom);

  TOSWTextAdjust = class(TPersistent)
  public
    FHorz: TOSWTextHorzAdjust;                   { 04 }
    FVert: TOSWTextVertAdjust;                   { 05 }
    FOnChange: TNotifyEvent;                     { 08 }
    constructor Create;                                              { 0x53EC54 }
    procedure Assign(Source: TPersistent); override;                 { 0x53EC94 }
    procedure SetHorz(Value: TOSWTextHorzAdjust);                    { 0x53ECD8 }
    procedure SetVert(Value: TOSWTextVertAdjust);                    { 0x53ECF4 }
  published
    property Horz: TOSWTextHorzAdjust read FHorz write SetHorz default haLeft;
    property Vert: TOSWTextVertAdjust read FVert write SetVert default vaTop;
  end;

  { glyph metrics of a font entry (24 bytes, filled by 0x540B9C from GetGlyphOutlineW) }
  TOSWGlyphMetric = packed record
    BlackBoxX, BlackBoxY: Single;                { 00, 04 }
    OriginX, OriginY: Single;                    { 08, 0C }
    CellIncX, CellIncY: Single;                  { 10, 14 }
  end;
  TOSWGlyphMetrics = array[0..$FFFFF] of TOSWGlyphMetric;
  POSWGlyphMetrics = ^TOSWGlyphMetrics;

  { a font entry of the font manager (native record, offsets in the comments) }
  TOSWFontEntry = record
    Name: AnsiString;                            { 00 }
    F04: LongInt;                                { 04 }
    Styles: Byte;                                { 08 TFontStyles }
    F0C: Single;                                 { 0C }
    Size: Single;                                { 10 }
    F14: LongInt;                                { 14 }
    F18: Single;                                 { 18 }
    First: LongInt;                              { 1C first character }
    Last: LongInt;                               { 20 }
    Glyphs: POSWGlyphMetrics;                    { 24 }
    Lists: TPersistentObjectList;                { 28 display lists (TOSWListHandle) }
  end;
  POSWFontEntry = ^TOSWFontEntry;

  { the font manager (VMT 0x53EBAC, a TList of font entries) }
  TFontManager = class(TList)
  public
    procedure Sub_00540B9C(Entry: POSWFontEntry; const S: WideString);         { glyph metrics of S }
  end;

  TOSWSpaceText = class(TOSWSceneObject)
  public
    FFont: TFont;                                { A8 }
    FText: String;                               { AC }
    FWideText: WideString;                       { B0 }
    FExtrusion: Single;                          { B4 }
    FAllowedDeviation: Single;                   { B8 }
    FCharacterRange: TSpaceTextCharRange;        { BC }
    FCharacterRangeFirst: Integer;               { C0 }
    FCharacterRangeLast: Integer;                { C4 }
    FAdjust: TOSWTextAdjust;                     { C8 }
    FAspectRatio: Single;                        { CC }
    FOblique: Single;                            { D0 }
    FFontHeight: Single;                         { D4 }
    FTextColor: TVector;                         { D8 }
    FField0752: Boolean;                         { E8 }
    FFontChanged: Boolean;                       { E9 }
    FTextFontEntry: Pointer;                     { EC }
    FHSpace: Single;                             { F0 }
    FVSpace: Single;                             { F4 }
    FField0157: Single;                          { F8 }
    FField0156: Single;                          { FC }
    constructor Create(AOwner: TComponent); override;                              { 0x53ED10 }
    procedure Sub_00540288(Value: Single);                                         { SetExtrusion }
    procedure Sub_005402B4(Value: Single);                                         { SetAllowedDeviation }
    procedure Sub_005402FC(Value: TSpaceTextCharRange);                            { SetCharacterRange }
    procedure Sub_00540314(Value: Integer);                                        { SetCharacterRangeFirst }
    procedure Sub_0054032C(Value: Integer);                                        { SetCharacterRangeLast }
    procedure Sub_00540344(Sender: TObject);                                       { OnFontChange }
    procedure Sub_005403F0(Value: TOSWTextAdjust);                                 { SetAdjust }
    procedure Sub_0054040C(Value: Single);                                         { SetAspectRatio }
    procedure Sub_00540438(Value: Single);                                         { SetOblique }
    procedure Sub_00540464(Value: Single);                                         { SetFontHeight }
    procedure Sub_005400D4(var Lo, Hi: Integer);                                   { character range }
    procedure Sub_0053EEDC(const Text: WideString; var W, H: Single);              { wide text extent }
    procedure Sub_0053F068(const Text: AnsiString; var W, H: Single);              { text extent }
    procedure Sub_0053F200(const Text: AnsiString; Sep: AnsiChar; Width: Single; var Res: AnsiString); { wrap }
    procedure Sub_0053F3DC(const Text: WideString; Sep: WideChar; Width: Single; var Res: WideString); { wide wrap }
    function Sub_0053F5B8(C: AnsiChar): Single;                                    { character width }
    function Sub_0053F620(C: WideChar): Single;                                    { wide character width }
    procedure Sub_00541270(var rci: TRenderContextInfo; const Text: AnsiString; const Position: TVector);
    procedure Sub_00541310(var rci: TRenderContextInfo; const Text: WideString; const Position: TVector);
  end;

  TOSWSpaceText2D = class(TOSWSpaceText)
  public
    constructor Create(AOwner: TComponent); override;                              { 0x541234 }
  end;

function Sub_0053EC18: TFontManager;                                               { the font manager }

var
  G_0090303C: TFontManager = nil;                { the font manager }
  { 0x8F613C: the word separators of the wide wrap }
  G_008F613C: WideString = ' .,'#9':;<>?/\|+-*~`''"{}[]()!@#$%^&';

implementation

uses
  Windows, OSWGeometry, OSWContext;

{ 0x53EC18 }
function Sub_0053EC18: TFontManager;
begin
  if G_0090303C = nil then
    G_0090303C := TFontManager.Create;
  Result := G_0090303C;
end;

{ 0x540B9C: fills the metrics of the characters of S that have none yet (cell increment 0) }
procedure TFontManager.Sub_00540B9C(Entry: POSWFontEntry; const S: WideString);
var
  Font: TFont;
  DC: HDC;
  Old: HGDIOBJ;
  I, C: Integer;
  GM: TGlyphMetrics;
  Mat: TMat2;
  St: TFontStyles;
begin
  if Entry^.Size = 0 then Exit;
  Font := TFont.Create;
  DC := CreateCompatibleDC(0);
  try
    Font.Name := Entry^.Name;
    St := [];
    PByte(@St)^ := Entry^.Styles;
    Font.Style := St;
    Font.Height := -Sub_004A6A5C(Entry^.Size);
    FillChar(Mat, SizeOf(Mat), 0);
    Mat.eM11.value := 1;
    Mat.eM22.value := -1;
    Old := SelectObject(DC, Font.Handle);
    for I := 1 to Length(S) do
    begin
      C := Ord(S[I]);
      if Entry^.Lists.Sub_0089DF30(C - Entry^.First) = nil then
        Entry^.Lists.Sub_0089E030(C - Entry^.First, TOSWListHandle.Create);
      if (TOSWListHandle(Entry^.Lists.Sub_0089DF30(C - Entry^.First)).Handle = 0) and
        (Entry^.Glyphs^[C - Entry^.First].CellIncX = 0) then
      begin
        GetGlyphOutlineW(DC, C, GGO_METRICS, GM, 0, nil, Mat);
        with Entry^.Glyphs^[C - Entry^.First] do
        begin
          BlackBoxX := GM.gmBlackBoxX;
          BlackBoxY := GM.gmBlackBoxY;
          CellIncX := GM.gmCellIncX;
          CellIncY := GM.gmCellIncY;
          OriginX := GM.gmptGlyphOrigin.X;
          OriginY := GM.gmptGlyphOrigin.Y;
        end;
      end;
    end;
  finally
    SelectObject(DC, Old);
    Font.Free;
    DeleteDC(DC);
  end;
end;

{ 0x53EC54 }
constructor TOSWTextAdjust.Create;
begin
  inherited Create;
  FHorz := haLeft;
  FVert := vaTop;
end;

{ 0x53EC94 }
procedure TOSWTextAdjust.Assign(Source: TPersistent);
begin
  if Source is TOSWTextAdjust then
  begin
    FHorz := TOSWTextAdjust(Source).FHorz;
    FVert := TOSWTextAdjust(Source).FVert;
    if Assigned(FOnChange) then FOnChange(Self);
  end
  else
    inherited Assign(Source);
end;

{ 0x53ED10 (added by s6 for XWideFont; the native destructor is not ported yet) }
constructor TOSWSpaceText.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Material.BlendingMode := bmOpaque;
  Material.FaceCulling := fcNoCull;
  Material.MaterialOptions := [moIgnoreFog, moNoLighting];   { byte 0x53EE64 = 3 }
  Material.Texture.Disabled := True;
  Material.BackProperties.FDiffuse.Sub_004E9A90(clrWhite);
  Material.FFrontProperties.FDiffuse.Sub_004E9A90(clrWhite);
  FField0752 := True;
  FFont := TFont.Create;
  FFont.Name := 'Arial';
  FFontChanged := True;
  FTextColor := clrWhite;
  Sub_005402FC(stcrAll);
  Sub_00540314(0);
  Sub_0054032C(0);
  FFont.OnChange := Sub_00540344;
  FAdjust := TOSWTextAdjust.Create;
  FObjectStyle := [osDirectDraw];                              { byte 0x53EE78 = 1 }
  FHSpace := 0;
  FVSpace := 1.0;
  FField0157 := 0;
  FField0156 := 0;
end;

{ 0x540288 }
procedure TOSWSpaceText.Sub_00540288(Value: Single);
begin
  if FExtrusion <> Value then
  begin
    FExtrusion := Value;
    Sub_00540344(nil);
  end;
end;

{ 0x5402B4 }
procedure TOSWSpaceText.Sub_005402B4(Value: Single);
begin
  if FAllowedDeviation <> Value then
  begin
    if Value > 0 then FAllowedDeviation := Value else FAllowedDeviation := 0;
    Sub_00540344(nil);
  end;
end;

{ 0x5402FC }
procedure TOSWSpaceText.Sub_005402FC(Value: TSpaceTextCharRange);
begin
  if Value <> FCharacterRange then
  begin
    FCharacterRange := Value;
    Sub_00540344(nil);
  end;
end;

{ 0x540314 }
procedure TOSWSpaceText.Sub_00540314(Value: Integer);
begin
  if Value <> FCharacterRangeFirst then
  begin
    FCharacterRangeFirst := Value;
    Sub_00540344(nil);
  end;
end;

{ 0x54032C }
procedure TOSWSpaceText.Sub_0054032C(Value: Integer);
begin
  if Value <> FCharacterRangeLast then
  begin
    FCharacterRangeLast := Value;
    Sub_00540344(nil);
  end;
end;

{ 0x540344 }
procedure TOSWSpaceText.Sub_00540344(Sender: TObject);
begin
  FFontChanged := True;
  Sub_004CB85C;
end;

{ 0x5403F0 }
procedure TOSWSpaceText.Sub_005403F0(Value: TOSWTextAdjust);
begin
  FAdjust.Assign(Value);
  Sub_004CB85C;
end;

{ 0x54040C }
procedure TOSWSpaceText.Sub_0054040C(Value: Single);
begin
  if FAspectRatio <> Value then
  begin
    FAspectRatio := Value;
    Sub_004CB85C;
  end;
end;

{ 0x540438 }
procedure TOSWSpaceText.Sub_00540438(Value: Single);
begin
  if FOblique <> Value then
  begin
    FOblique := Value;
    Sub_004CB85C;
  end;
end;

{ 0x540464 }
procedure TOSWSpaceText.Sub_00540464(Value: Single);
begin
  if Value <> FFontHeight then
  begin
    FFontHeight := Value;
    Sub_004CB85C;
  end;
end;

{ 0x541234 }
constructor TOSWSpaceText2D.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FField0752 := True;
end;

{ 0x53ECD8 }
procedure TOSWTextAdjust.SetHorz(Value: TOSWTextHorzAdjust);
begin
  if Value <> FHorz then
  begin
    FHorz := Value;
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

{ 0x53ECF4 }
procedure TOSWTextAdjust.SetVert(Value: TOSWTextVertAdjust);
begin
  if Value <> FVert then
  begin
    FVert := Value;
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

{ 0x5400D4 }
procedure TOSWSpaceText.Sub_005400D4(var Lo, Hi: Integer);
begin
  case Ord(FCharacterRange) of
    0: begin Lo := $20; Hi := $7F; end;
    1: begin Lo := $30; Hi := $39; end;
    3: begin Lo := FCharacterRangeFirst; Hi := FCharacterRangeLast; end;
  else
    Lo := 0;
    Hi := $FF;
  end;
end;

{ 0x53EEDC: width of the longest line and height of the lines (no range check of the characters, like the native) }
procedure TOSWSpaceText.Sub_0053EEDC(const Text: WideString; var W, H: Single);
var
  E: POSWFontEntry;
  Lo, Hi, I, K: Integer;
  S: WideString;
  C: Word;
  Best: Single;
begin
  W := 0;
  H := FFontHeight;
  E := POSWFontEntry(FTextFontEntry);
  if E = nil then Exit;
  Sub_005400D4(Lo, Hi);
  if Text = '' then S := FWideText else S := Text;
  Best := 0;
  C := 0;
  for I := 1 to Length(S) do
  begin
    if C = 13 then
      H := H + FFontHeight + FVSpace;
    C := Ord(S[I]);
    if C = 10 then Continue;
    if C = 13 then
    begin
      Best := Math.Max(Best, W);
      W := 0;
      Continue;
    end;
    K := Integer(C) - Lo;
    if E^.Glyphs^[K].CellIncX = 0 then
      Sub_0053EC18.Sub_00540B9C(E, S);
    W := W + E^.Glyphs^[K].CellIncX + FHSpace;
  end;
  W := Math.Max(Best, W);
end;

{ 0x53F068 }
procedure TOSWSpaceText.Sub_0053F068(const Text: AnsiString; var W, H: Single);
var
  E: POSWFontEntry;
  Lo, Hi, I, K: Integer;
  S: AnsiString;
  C: Byte;
  Best: Single;
begin
  W := 0;
  H := FFontHeight;
  E := POSWFontEntry(FTextFontEntry);
  if E = nil then Exit;
  Sub_005400D4(Lo, Hi);
  if Text = '' then S := FText else S := Text;
  Best := 0;
  C := 0;
  for I := 1 to Length(S) do
  begin
    if C = 13 then
      H := H + FFontHeight + FVSpace;
    C := Ord(S[I]);
    if C = 10 then Continue;
    if C = 13 then
    begin
      Best := Math.Max(Best, W);
      W := 0;
      Continue;
    end;
    K := Integer(C) - Lo;
    if E^.Glyphs^[K].CellIncX = 0 then
      Sub_0053EC18.Sub_00540B9C(E, WideString(S));
    W := W + E^.Glyphs^[K].CellIncX + FHSpace;
  end;
  W := Math.Max(Best, W);
end;

{ 0x53F200: inserts Sep where the text is wider than Width (at the last word start when there is one) }
procedure TOSWSpaceText.Sub_0053F200(const Text: AnsiString; Sep: AnsiChar; Width: Single; var Res: AnsiString);
var
  P0, Q, Sp, LS: PAnsiChar;
  I, J, K: Integer;
  W, CW: Single;
  IsSp: Boolean;
begin
  SetLength(Res, Length(Text) * 2);
  P0 := PAnsiChar(Res);
  Q := P0;
  Sp := nil;
  LS := nil;
  I := 1;
  J := 1;
  W := 0;
  while I <= Length(Text) do
  begin
    if Text[I] = Sep then
    begin
      Q^ := Sep;
      Inc(Q);
      Sp := nil;
      LS := nil;
      W := 0;
      Inc(I);
      Continue;
    end;
    IsSp := Text[I] in [#9, ' '..'/', ':'..'<', '>'..'@', '['..'^', '`', '{'..'~'];
    if IsSp then Sp := nil;
    CW := Sub_0053F5B8(Text[I]);
    if not (CW > 0) then
    begin
      Inc(I);
      Continue;
    end;
    W := W + CW + FHSpace;
    if not (W < Width) then
    begin
      if Sp = LS then
      begin
        Q^ := Sep;
        Inc(Q);
        Sp := nil;
      end
      else if Sp <> nil then
      begin
        K := Q - Sp;
        while K >= 1 do
        begin
          Sp[K] := Sp[K - 1];
          Dec(K);
        end;
        Sp^ := Sep;
        Q := Sp;
        I := J;
        Inc(Q);
      end
      else
      begin
        Q^ := Sep;
        Inc(Q);
      end;
      LS := Sp;
      W := 0;
    end;
    if not IsSp and (Sp = nil) then
    begin
      Sp := Q;
      J := I;
      if LS = nil then LS := Sp;
    end;
    Q^ := Text[I];
    Inc(Q);
    Inc(I);
  end;
  SetLength(Res, Q - P0);
end;

{ 0x53F3DC: the same for wide text; the separators are the characters of G_008F613C }
procedure TOSWSpaceText.Sub_0053F3DC(const Text: WideString; Sep: WideChar; Width: Single; var Res: WideString);
var
  P0, Q, Sp, LS: PWideChar;
  I, J, K: Integer;
  W, CW: Single;
  IsSp: Boolean;
begin
  SetLength(Res, Length(Text) * 2);
  P0 := PWideChar(Res);
  Q := P0;
  Sp := nil;
  LS := nil;
  I := 1;
  J := 1;
  W := 0;
  while I <= Length(Text) do
  begin
    if Text[I] = Sep then
    begin
      Q^ := Sep;
      Inc(Q);
      Sp := nil;
      LS := nil;
      W := 0;
      Inc(I);
      Continue;
    end;
    IsSp := Pos(WideString(Text[I]), G_008F613C) > 0;
    if IsSp then Sp := nil;
    CW := Sub_0053F620(Text[I]);
    if not (CW > 0) then
    begin
      Inc(I);
      Continue;
    end;
    W := W + CW + FHSpace;
    if not (W < Width) then
    begin
      if Sp = LS then
      begin
        Q^ := Sep;
        Inc(Q);
        Sp := nil;
      end
      else if Sp <> nil then
      begin
        K := Q - Sp;
        while K >= 1 do
        begin
          Sp[K] := Sp[K - 1];
          Dec(K);
        end;
        Sp^ := Sep;
        Q := Sp;
        I := J;
        Inc(Q);
      end
      else
      begin
        Q^ := Sep;
        Inc(Q);
      end;
      LS := Sp;
      W := 0;
    end;
    if not IsSp and (Sp = nil) then
    begin
      Sp := Q;
      J := I;
      if LS = nil then LS := Sp;
    end;
    Q^ := Text[I];
    Inc(Q);
    Inc(I);
  end;
  SetLength(Res, Q - P0);
end;

{ 0x53F5B8 }
function TOSWSpaceText.Sub_0053F5B8(C: AnsiChar): Single;
var
  W, H: Single;
begin
  Sub_0053F068(AnsiString(C), W, H);
  Result := W;
end;

{ 0x53F620 }
function TOSWSpaceText.Sub_0053F620(C: WideChar): Single;
var
  W, H: Single;
begin
  Sub_0053EEDC(WideString(C), W, H);
  Result := W;
end;

{ 0x541270 PORT: TODO body missing (158 bytes) }
procedure TOSWSpaceText.Sub_00541270(var rci: TRenderContextInfo; const Text: AnsiString; const Position: TVector);
begin
end;

{ 0x541310 PORT: TODO body missing (158 bytes) }
procedure TOSWSpaceText.Sub_00541310(var rci: TRenderContextInfo; const Text: WideString; const Position: TVector);
begin
end;

end.
