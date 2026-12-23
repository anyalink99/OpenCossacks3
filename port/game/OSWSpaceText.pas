unit OSWSpaceText;
{$I oc3.inc}

{ 3D / 2D outline text (native unit OSWSpaceText, code 0x53EC18..0x541400). Layout from port\decl\OSWSpaceText.pas.
  Text mesh build (BuildList 0x53F830), font manager (0x540490..0x5411A4) and the direct draw entries
  (0x541270/0x541310) written from the bundle and the disassembly of decomp/game-g/cossacks.exe. }

interface

uses
  Classes, Graphics, Math, OSWScene, OSWVectorTypes, OSWMisc, OSWTexture, OSWPersistentClasses, OSWContext;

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
  TOSWGlyphMetricArray = array of TOSWGlyphMetric;  { dynamic array (TypeInfo 0x53E8D0); same layout as GLYPHMETRICSFLOAT }

  { a font entry of the font manager (native record of 0x30 bytes, TypeInfo 0x53E8F8; offsets in the comments) }
  TOSWFontEntry = record
    Name: AnsiString;                            { 00 }
    Handle: TOSWVirtualHandle;                   { 04 display lists of the whole range (non-Unicode) }
    Styles: Byte;                                { 08 TFontStyles }
    Extrusion: Single;                           { 0C }
    Size: Single;                                { 10 font height in pixels (0 = outlines) }
    RefCount: LongInt;                           { 14 }
    Deviation: Single;                           { 18 }
    First: LongInt;                              { 1C first character }
    Last: LongInt;                               { 20 }
    Glyphs: TOSWGlyphMetricArray;                { 24 }
    Lists: TPersistentObjectList;                { 28 display lists per character (TOSWListHandle) }
    Clients: TList;                              { 2C objects using the entry }
  end;
  POSWFontEntry = ^TOSWFontEntry;

  { the font manager (VMT 0x53EBAC, a TList of font entries) }
  TFontManager = class(TList)
  public
    FListBase: Cardinal;                         { 10 }
    destructor Destroy; override;                                                { 0x5404C8 }
    procedure Sub_005405D8(Sender: TOSWVirtualHandle; var Handle: Integer);      { VirtualHandleAlloc }
    procedure Sub_005405E0(Sender: TOSWVirtualHandle; var Handle: Integer);      { VirtualHandleDestroy }
    function Sub_005405F4(const Name: AnsiString; Size: Integer; Style: Byte; Extrusion, Deviation: Single;
      First, Last: Integer): POSWFontEntry;                                      { FindFont }
    function Sub_005406C0(Entry: POSWFontEntry): Boolean;                        { IsUnicode range }
    function Sub_005406D8(const Name: AnsiString; Size: Integer; Style: Byte; Extrusion, Deviation: Single;
      First, Last: Integer; Client: TObject): POSWFontEntry;                     { GetFontBase }
    procedure Sub_00540B9C(Entry: POSWFontEntry; const S: WideString);         { glyph metrics of S }
    procedure Sub_00540DF0(Entry: POSWFontEntry; const S: WideString);         { display lists of the characters of S }
    procedure Sub_005410D0(Entry: POSWFontEntry; Client: TObject);              { Release }
    procedure Sub_005411A4(Clients: TList);                                      { NotifyClients }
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
    destructor Destroy; override;                                                  { 0x53EE7C }
    procedure DefaultHandler(var Message); override;                               { 0x54121C }
    procedure Sub_00890854(Sender: TObject); override;                             { 0x5411EC NotifyChange }
    procedure Sub_004C99A8; override;                                              { 0x5400C4 DestroyHandle }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;                 { 0x53F830 BuildList }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x540124 }
    procedure Sub_00540124(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); { DoRender body }
    function Sub_0053F688(const Text: WideString): Single;                         { wide text height }
    function Sub_0053F69C(const Text: AnsiString): Single;                         { text height }
    function Sub_0053F6B0: Integer;                                                { text length }
    function Sub_0053F6D4: Boolean;                                                { Unicode range }
    procedure Sub_00540354(const Value: AnsiString);                               { SetText }
    procedure Sub_005403C0(const Value: WideString);                               { SetWideText }
    procedure Sub_005411DC;                                                        { font entry lost }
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
procedure Sub_0053EC38;                                                            { frees the font manager }

var
  G_0090303C: TFontManager = nil;                { the font manager }
  G_00903034: Cardinal = 0;                      { registered window message 'Font Manager Message' }
  { 0x8F613C: the word separators of the wide wrap }
  G_008F613C: WideString = ' .,'#9':;<>?/\|+-*~`''"{}[]()!@#$%^&';

implementation

uses
  D7Compare, Windows, SysUtils, OSWGeometry, OSWOpenGL, OSWState;

const
  GL_MODELVIEW_MATRIX_ = $0BA6;
  WGL_FONT_POLYGONS_ = 1;

function wglUseFontBitmapsA(DC: HDC; First, Count, ListBase: DWORD): BOOL; stdcall; external 'OpenGL32.dll';
function wglUseFontBitmapsW(DC: HDC; First, Count, ListBase: DWORD): BOOL; stdcall; external 'OpenGL32.dll';
function wglUseFontOutlinesA(DC: HDC; First, Count, ListBase: DWORD; Deviation, Extrusion: Single; Format: Integer;
  lpgmf: Pointer): BOOL; stdcall; external 'OpenGL32.dll';
function wglUseFontOutlinesW(DC: HDC; First, Count, ListBase: DWORD; Deviation, Extrusion: Single; Format: Integer;
  lpgmf: Pointer): BOOL; stdcall; external 'OpenGL32.dll';

type
  { the message sent to the clients of a font entry (TMessage-sized local; only Msg is set, like the native) }
  TOSWFontMessage = record
    Msg: Cardinal;
    W, L, R: LongInt;
  end;

function StylesToByte(const S: TFontStyles): Byte;
var
  T: TFontStyles;
begin
  T := S;
  Result := PByte(@T)^;
end;

function ByteToStyles(B: Byte): TFontStyles;
begin
  Result := [];
  PByte(@Result)^ := B;
end;

{ the glyph metric stores of 0x5406D8 / 0x540B9C / 0x540DF0 (BlackBox unsigned, CellInc 16-bit, origin 32-bit) }
procedure StoreGlyph(var G: TOSWGlyphMetric; const GM: TGlyphMetrics);
begin
  G.BlackBoxX := GM.gmBlackBoxX;
  G.BlackBoxY := GM.gmBlackBoxY;
  G.CellIncX := GM.gmCellIncX;
  G.CellIncY := GM.gmCellIncY;
  G.OriginX := GM.gmptGlyphOrigin.X;
  G.OriginY := GM.gmptGlyphOrigin.Y;
end;

procedure InitMat(var Mat: TMat2);
begin
  Mat.eM11.fract := 0;
  Mat.eM11.value := 1;
  Mat.eM12.fract := 0;
  Mat.eM12.value := 0;
  Mat.eM21.fract := 0;
  Mat.eM21.value := 0;
  Mat.eM22.fract := 0;
  Mat.eM22.value := -1;
end;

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
        (Entry^.Glyphs[C - Entry^.First].CellIncX = 0) then
      begin
        GetGlyphOutlineW(DC, C, GGO_METRICS, GM, 0, nil, Mat);
        with Entry^.Glyphs[C - Entry^.First] do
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

{ 0x53ED10 }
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
    if E^.Glyphs[K].CellIncX = 0 then
      Sub_0053EC18.Sub_00540B9C(E, S);
    W := W + E^.Glyphs[K].CellIncX + FHSpace;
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
    if E^.Glyphs[K].CellIncX = 0 then
      Sub_0053EC18.Sub_00540B9C(E, WideString(S));
    W := W + E^.Glyphs[K].CellIncX + FHSpace;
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
    if NotTrue(CW > 0) then
    begin
      Inc(I);
      Continue;
    end;
    W := W + CW + FHSpace;
    if W >= Width then                            { 53F2DE, 53F4D9, jb: not with NaN }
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
    if NotTrue(CW > 0) then
    begin
      Inc(I);
      Continue;
    end;
    W := W + CW + FHSpace;
    if W >= Width then                            { 53F2DE, 53F4D9, jb: not with NaN }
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

{ 0x541270: draws Text at Position (x, y) with the current matrix }
procedure TOSWSpaceText.Sub_00541270(var rci: TRenderContextInfo; const Text: AnsiString; const Position: TVector);
begin
  if Sub_0053F6D4 then
    Sub_00541310(rci, WideString(Text), Position)
  else
  begin
    Sub_00540354(Text);
    glPushMatrix;
    glTranslatef(Position[0], Position[1], 0);
    Sub_00540124(rci, True, False);
    glPopMatrix;
  end;
end;

{ 0x541310: the same for wide text }
procedure TOSWSpaceText.Sub_00541310(var rci: TRenderContextInfo; const Text: WideString; const Position: TVector);
begin
  if Sub_0053F6D4 then
  begin
    Sub_005403C0(Text);
    glPushMatrix;
    glTranslatef(Position[0], Position[1], 0);
    Sub_00540124(rci, True, False);
    glPopMatrix;
  end
  else
    Sub_00541270(rci, AnsiString(Text), Position);
end;

{ 0x53EC38 }
procedure Sub_0053EC38;
begin
  if G_0090303C <> nil then
  begin
    G_0090303C.Free;
    G_0090303C := nil;
  end;
end;

{ 0x53EE7C }
destructor TOSWSpaceText.Destroy;
begin
  FAdjust.FOnChange := nil;
  FAdjust.Free;
  FFont.OnChange := nil;
  FFont.Free;
  Sub_0053EC18.Sub_005410D0(POSWFontEntry(FTextFontEntry), Self);
  inherited Destroy;
end;

{ 0x53F688: height of the wide text (W goes to the second slot of the native's local pair) }
function TOSWSpaceText.Sub_0053F688(const Text: WideString): Single;
var
  W, H: Single;
begin
  Sub_0053EEDC(Text, W, H);
  Result := H;
end;

{ 0x53F69C }
function TOSWSpaceText.Sub_0053F69C(const Text: AnsiString): Single;
var
  W, H: Single;
begin
  Sub_0053F068(Text, W, H);
  Result := H;
end;

{ 0x53F6B0 }
function TOSWSpaceText.Sub_0053F6B0: Integer;
begin
  if Ord(FCharacterRange) = 3 then
    Result := Length(FWideText)
  else
    Result := Length(FText);
end;

{ 0x53F6D4 }
function TOSWSpaceText.Sub_0053F6D4: Boolean;
begin
  Result := Ord(FCharacterRange) = 3;
end;

{ 0x53F830 BuildList: material, colour, adjust, then one display list (or bitmap raster) per character }
procedure TOSWSpaceText.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  Lo, Hi: Integer;                               { -8, -0C }
  LineW: Single;                                 { -14 }
  TextH: Single;                                 { -18 }
  Sc: Single;                                    { -1C }
  LineH: Single;                                 { -20 }
  M: TMatrix;                                    { -60 }
  V: TAffineVector;                              { -6C }
  I, C: Integer;
  E: POSWFontEntry;

  { 0x53F6E0: width of the line of S that starts at From (cell increments only) }
  function Sub_0053F6E0(const S: AnsiString; From: Integer): Single;
  var
    K: Integer;
    G: TOSWGlyphMetric;
  begin
    Result := 0;
    for K := From to Length(S) do
    begin
      if S[K] = #13 then Break;
      G := POSWFontEntry(FTextFontEntry)^.Glyphs[Integer(Ord(S[K])) - Lo];
      Result := Result + G.CellIncX;
    end;
  end;

  { 0x53F788: the same for wide text }
  function Sub_0053F788(const S: WideString; From: Integer): Single;
  var
    K: Integer;
    G: TOSWGlyphMetric;
  begin
    Result := 0;
    for K := From to Length(S) do
    begin
      if Ord(S[K]) = 13 then Break;
      G := POSWFontEntry(FTextFontEntry)^.Glyphs[Integer(Ord(S[K])) - Lo];
      Result := Result + G.CellIncX;
    end;
  end;

  procedure HorzAdjust;
  begin
    case Ord(FAdjust.FHorz) of
      1: glTranslatef(-LineW * 0.5, 0, 0);
      2: glTranslatef(-LineW, 0, 0);
    end;
  end;

  { 2D: raster position at the line start; a negative x is reached with a moving empty bitmap }
  procedure RasterStart;
  begin
    glGetFloatv(GL_MODELVIEW_MATRIX_, @M);
    V := Sub_004A4910(NullVector, M);
    if V[0] < 0 then
    begin
      glRasterPos2f(-(V[0] - 1), 0);
      glBitmap(0, 0, 0, 0, V[0] + 1, 0, nil);
    end
    else
      glRasterPos2f(0, 0);
  end;

  procedure DrawChar(Wide: Boolean);
  begin
    E := POSWFontEntry(FTextFontEntry);
    if (E^.Lists.Sub_0089DF30(C - Lo) = nil) or (TOSWContextHandle(E^.Lists.Sub_0089DF30(C - Lo)).Handle = 0) then
      if Wide then
        Sub_0053EC18.Sub_00540DF0(E, FWideText)
      else
        Sub_0053EC18.Sub_00540DF0(E, WideString(FText));
    if FHSpace <> 0 then
      glBitmap(0, 0, 0, 0, FHSpace, 0, nil);
    glCallList(TOSWContextHandle(POSWFontEntry(FTextFontEntry)^.Lists.Sub_0089DF30(C - Lo)).Handle);
  end;

begin
  if Sub_0053F6B0 <= 0 then Exit;
  LineH := FFontHeight + FVSpace;
  glPushMatrix;
  Sub_005400D4(Lo, Hi);
  if FAspectRatio <> 0 then
    glScalef(FAspectRatio, 1, 1);
  if FOblique <> 0 then
    glRotatef(FOblique, 0, 0, 1);
  if (FFontHeight <> 0) and not FField0752 then
  begin
    Sc := FFontHeight * 96.0 / 72.0;
    glScalef(Sc, Sc, 1);
  end;
  Material.Sub_004EF810(rci);
  rci.GLStates.Sub_0088F0F0(2);
  rci.GLStates.Sub_0088F0F0(0);
  rci.GLStates.Sub_0088FB78(6, 7);
  rci.GLStates.Sub_0088FC8C($408, $1602);
  glColor4fv(@FTextColor);
  glTranslatef(FField0156, FField0157, 0);
  if Ord(FAdjust.FVert) <> 0 then
  begin
    if Sub_0053F6D4 then
      TextH := Sub_0053F688('')
    else
      TextH := Sub_0053F69C('');
    case Ord(FAdjust.FVert) of
      0: glTranslatef(0, -FFontHeight, 0);
      1: glTranslatef(0, -FFontHeight + TextH * 0.5, 0);
      2: glTranslatef(0, -FFontHeight + TextH, 0);
    end;
  end
  else
    glTranslatef(0, -FFontHeight, 0);
  glPushMatrix;
  if Sub_0053F6D4 then
  begin
    if Ord(FAdjust.FHorz) <> 0 then
    begin
      LineW := Sub_0053F788(FWideText, 1);
      HorzAdjust;
    end;
    if FField0752 then RasterStart;
    for I := 1 to Length(FWideText) do
    begin
      C := Ord(FWideText[I]);
      if C = 13 then
      begin
        glPopMatrix;
        glTranslatef(0, -LineH, 0);
        glPushMatrix;
        if Ord(FAdjust.FHorz) <> 0 then
        begin
          LineW := Sub_0053F788(FWideText, I + 1);
          HorzAdjust;
        end;
        if FField0752 then RasterStart;
      end
      else if C <> 10 then
        DrawChar(True);
    end;
  end
  else
  begin
    if Ord(FAdjust.FHorz) <> 0 then
    begin
      LineW := Sub_0053F6E0(FText, 1);
      HorzAdjust;
    end;
    if FField0752 then RasterStart;
    for I := 1 to Length(FText) do
    begin
      C := Ord(FText[I]);
      if C = 13 then
      begin
        glPopMatrix;
        glTranslatef(0, -LineH, 0);
        glPushMatrix;
        if Ord(FAdjust.FHorz) <> 0 then
        begin
          LineW := Sub_0053F6E0(FText, I + 1);
          HorzAdjust;
        end;
        if FField0752 then RasterStart;
      end
      else if C <> 10 then
        DrawChar(False);
    end;
  end;
  glPopMatrix;
  Material.Sub_004EFAFC(rci);
  glPopMatrix;
end;

{ 0x5400C4 DestroyHandle }
procedure TOSWSpaceText.Sub_004C99A8;
begin
  FFontChanged := True;
  inherited Sub_004C99A8;
end;

{ DoRender slot: the native slot holds 0x540124, which 0x541270/0x541310 also call directly }
procedure TOSWSpaceText.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  Sub_00540124(rci, ARenderSelf, ARenderChildren);
end;

{ 0x540124 DoRender: (re)gets the font entry when the font changed or its lists were lost }
procedure TOSWSpaceText.Sub_00540124(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  F: TFont;
  Lo, Hi: Integer;
  St: Byte;
  Sz: Integer;
  N: AnsiString;
begin
  if (Sub_0053F6B0 > 0) and (FFontChanged or ((FTextFontEntry <> nil) and
    (POSWFontEntry(FTextFontEntry)^.Handle.Handle = 0) and not Sub_0053F6D4)) then
  begin
    F := FFont;
    Sub_0053EC18.Sub_005410D0(POSWFontEntry(FTextFontEntry), Self);
    Sub_005400D4(Lo, Hi);
    if FField0752 then
    begin
      St := StylesToByte(F.Style);
      Sz := Sub_004A6A5C(FFontHeight);
      N := F.Name;
      FTextFontEntry := Sub_0053EC18.Sub_005406D8(N, Sz, St, FExtrusion, FAllowedDeviation, Lo, Hi, Self);
    end
    else
    begin
      St := StylesToByte(F.Style);
      N := F.Name;
      FTextFontEntry := Sub_0053EC18.Sub_005406D8(N, 0, St, FExtrusion, FAllowedDeviation, Lo, Hi, Self);
    end;
    FFontChanged := False;
  end;
  inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
end;

{ 0x540354 SetText }
procedure TOSWSpaceText.Sub_00540354(const Value: AnsiString);
begin
  if FText <> Value then
  begin
    FText := Value;
    Sub_004CB85C;
  end;
end;

{ 0x5403C0 SetWideText }
procedure TOSWSpaceText.Sub_005403C0(const Value: WideString);
begin
  if FWideText <> Value then
  begin
    FWideText := Value;
    Sub_004CB85C;
  end;
end;

{ 0x5411DC: the font manager dropped the entry }
procedure TOSWSpaceText.Sub_005411DC;
begin
  FTextFontEntry := nil;
  FFontChanged := True;
end;

{ 0x5411EC NotifyChange }
procedure TOSWSpaceText.Sub_00890854(Sender: TObject);
begin
  if Sender is TFontManager then
  begin
    Sub_005411DC;
    Exit;
  end;
  inherited Sub_00890854(Sender);
end;

{ 0x54121C }
procedure TOSWSpaceText.DefaultHandler(var Message);
begin
  if Cardinal(Message) = G_00903034 then
    Sub_005411DC
  else
    inherited DefaultHandler(Message);
end;

{ 0x5404C8 (the native frees neither the entry name, Lists nor Clients here) }
destructor TFontManager.Destroy;
var
  I, J, N: Integer;
  E: POSWFontEntry;
begin
  for I := 0 to Count - 1 do
  begin
    POSWFontEntry(Items[I])^.Handle.Free;
    N := POSWFontEntry(Items[I])^.Lists.Count;
    for J := 0 to N - 1 do
    begin
      E := POSWFontEntry(Items[I]);
      if E^.Lists.Sub_0089DF30(J) <> nil then
      begin
        TOSWContextHandle(POSWFontEntry(Items[I])^.Lists.Sub_0089DF30(J)).Sub_004C0710;
        POSWFontEntry(Items[I])^.Lists.Sub_0089DF30(J).Free;
        POSWFontEntry(Items[I])^.Lists.Sub_0089E030(J, nil);
      end;
    end;
    POSWFontEntry(Items[I])^.Glyphs := nil;
    Sub_005411A4(POSWFontEntry(Items[I])^.Clients);
    FreeMem(Items[I]);
  end;
  inherited Destroy;
end;

{ 0x5405D8 OnAllocate of an entry handle: the list base of the last glGenLists }
procedure TFontManager.Sub_005405D8(Sender: TOSWVirtualHandle; var Handle: Integer);
begin
  Handle := Integer(FListBase);
end;

{ 0x5405E0 OnDestroy }
procedure TFontManager.Sub_005405E0(Sender: TOSWVirtualHandle; var Handle: Integer);
begin
  if Handle <> 0 then
    glDeleteLists(Cardinal(Handle), Sender.Tag);
end;

{ 0x5405F4 }
function TFontManager.Sub_005405F4(const Name: AnsiString; Size: Integer; Style: Byte; Extrusion, Deviation: Single;
  First, Last: Integer): POSWFontEntry;
var
  I: Integer;
  E: POSWFontEntry;
begin
  Result := nil;
  for I := 0 to Count - 1 do
  begin
    E := POSWFontEntry(Items[I]);
    if (CompareText(E^.Name, Name) = 0) and (Style = E^.Styles) and (E^.Extrusion = Extrusion) and
      (E^.Deviation = Deviation) and (E^.First = First) and (E^.Last = Last) and (Size = E^.Size) then
    begin
      Result := POSWFontEntry(Items[I]);
      Exit;
    end;
  end;
end;

{ 0x5406C0 }
function TFontManager.Sub_005406C0(Entry: POSWFontEntry): Boolean;
begin
  Result := (Entry^.Last > 255) or (Entry^.First > 255);
end;

{ 0x5406D8: finds or creates the entry; non-Unicode ranges get all display lists at once }
function TFontManager.Sub_005406D8(const Name: AnsiString; Size: Integer; Style: Byte; Extrusion, Deviation: Single;
  First, Last: Integer; Client: TObject): POSWFontEntry;
var
  E, R: POSWFontEntry;
  N, I: Integer;
  Font: TFont;
  DC: HDC;
  Old: HGDIOBJ;
  GM: TGlyphMetrics;
  Mat: TMat2;
begin
  E := Sub_005405F4(Name, Size, Style, Extrusion, Deviation, First, Last);
  if E <> nil then
  begin
    Inc(E^.RefCount);
    if E^.Clients.IndexOf(Client) < 0 then
      E^.Clients.Add(Client);
    R := E;
  end
  else
    R := nil;
  if R <> nil then
    if (R^.Handle.Handle <> 0) or Sub_005406C0(R) then
    begin
      Result := R;
      Exit;
    end;
  N := Last - First + 1;
  if E = nil then
  begin
    New(E);
    E^.Name := Name;
    E^.Handle := TOSWVirtualHandle.Create;
    if not Sub_005406C0(E) then
    begin
      E^.Handle.OnAllocate := Sub_005405D8;
      E^.Handle.OnDestroy := Sub_005405E0;
      E^.Handle.Tag := N;
    end;
    E^.Styles := Style;
    E^.Extrusion := Extrusion;
    E^.RefCount := 1;
    E^.First := First;
    E^.Last := Last;
    E^.Deviation := Deviation;
    E^.Clients := TList.Create;
    E^.Clients.Add(Client);
    SetLength(E^.Glyphs, N);
    E^.Lists := TPersistentObjectList.Create;
    if Sub_005406C0(E) then
      E^.Lists.Sub_0089E0F0(N)
    else
      E^.Lists.Sub_0089E0F0(0);
    E^.Size := Size;
    Add(E);
  end;
  if not Sub_005406C0(E) then
  begin
    Font := TFont.Create;
    DC := CreateCompatibleDC(0);
    try
      Font.Name := Name;
      Font.Style := ByteToStyles(Style);
      if E^.Size > 0 then
        Font.Height := -Sub_004A6A5C(E^.Size);
      Old := SelectObject(DC, Font.Handle);
      FListBase := glGenLists(N);
      if FListBase = 0 then
        raise Exception.Create('FontManager: no more display lists available');
      E^.Handle.Sub_004C06C0;
      if E^.Size > 0 then
      begin
        InitMat(Mat);
        for I := 0 to N - 1 do
        begin
          GetGlyphOutlineA(DC, I + First, GGO_METRICS, @GM, 0, nil, @Mat);
          StoreGlyph(E^.Glyphs[I], GM);
        end;
        glGetError;
        if not wglUseFontBitmapsA(DC, First, N, FListBase) then
          raise Exception.Create('FontManager: font creation failed');
      end
      else
      begin
        glGetError;
        if not wglUseFontOutlinesA(DC, First, N, FListBase, Deviation, Extrusion, WGL_FONT_POLYGONS_,
          Pointer(E^.Glyphs)) then
          raise Exception.Create('FontManager: font creation failed');
      end;
    finally
      SelectObject(DC, Old);
      Font.Free;
      DeleteDC(DC);
    end;
  end;
  Result := E;
end;

{ 0x540DF0: creates the missing display lists (and metrics) of the characters of S, one list per character }
procedure TFontManager.Sub_00540DF0(Entry: POSWFontEntry; const S: WideString);
var
  Font: TFont;
  DC: HDC;
  Old: HGDIOBJ;
  I, Ch: Integer;
  GM: TGlyphMetrics;
  Mat: TMat2;
begin
  Font := TFont.Create;
  DC := CreateCompatibleDC(0);
  try
    Font.Name := Entry^.Name;
    Font.Style := ByteToStyles(Entry^.Styles);
    if Entry^.Size > 0 then
    begin
      Font.Height := -Sub_004A6A5C(Entry^.Size);
      InitMat(Mat);
    end;
    Old := SelectObject(DC, Font.Handle);
    for I := 1 to Length(S) do
    begin
      Ch := Ord(S[I]);
      if Entry^.Lists.Sub_0089DF30(Ch - Entry^.First) = nil then
        Entry^.Lists.Sub_0089E030(Ch - Entry^.First, TOSWListHandle.Create);
      if TOSWContextHandle(Entry^.Lists.Sub_0089DF30(Ch - Entry^.First)).Handle = 0 then
      begin
        TOSWContextHandle(Entry^.Lists.Sub_0089DF30(Ch - Entry^.First)).Sub_004C06C0;
        if Entry^.Size > 0 then
        begin
          GetGlyphOutlineW(DC, Ch, GGO_METRICS, GM, 0, nil, Mat);
          StoreGlyph(Entry^.Glyphs[Ch - Entry^.First], GM);
          glGetError;
          if not wglUseFontBitmapsW(DC, Ch, 1,
            TOSWContextHandle(Entry^.Lists.Sub_0089DF30(Ch - Entry^.First)).Handle) then
            TOSWContextHandle(Entry^.Lists.Sub_0089DF30(Ch - Entry^.First)).Sub_004C0710;
        end
        else
        begin
          glGetError;
          if not wglUseFontOutlinesW(DC, Ch, 1, TOSWContextHandle(Entry^.Lists.Sub_0089DF30(Ch - Entry^.First)).Handle,
            Entry^.Deviation, Entry^.Extrusion, WGL_FONT_POLYGONS_, @Entry^.Glyphs[Ch - Entry^.First]) then
            TOSWContextHandle(Entry^.Lists.Sub_0089DF30(Ch - Entry^.First)).Sub_004C0710;
        end;
      end;
    end;
  finally
    SelectObject(DC, Old);
    Font.Free;
    DeleteDC(DC);
  end;
end;

{ 0x5410D0: releases Client's use of Entry; the last release frees the entry (its Lists object is not freed) }
procedure TFontManager.Sub_005410D0(Entry: POSWFontEntry; Client: TObject);
var
  M: TOSWFontMessage;
  I, N: Integer;
begin
  if Entry = nil then Exit;
  Dec(Entry^.RefCount);
  if Client <> nil then
  begin
    M.Msg := G_00903034;
    Client.DefaultHandler(M);
  end;
  Entry^.Clients.Remove(Client);
  if Entry^.RefCount = 0 then
  begin
    Entry^.Handle.Free;
    N := Entry^.Lists.Count;
    for I := 0 to N - 1 do
      if Entry^.Lists.Sub_0089DF30(I) <> nil then
      begin
        TOSWContextHandle(Entry^.Lists.Sub_0089DF30(I)).Sub_004C0710;
        Entry^.Lists.Sub_0089DF30(I).Free;
        Entry^.Lists.Sub_0089E030(I, nil);
      end;
    Entry^.Glyphs := nil;
    Sub_005411A4(Entry^.Clients);
    Entry^.Clients.Free;
    Remove(Entry);
    Dispose(Entry);
  end;
end;

{ 0x5411A4: sends the font manager message to every client }
procedure TFontManager.Sub_005411A4(Clients: TList);
var
  M: TOSWFontMessage;
  I: Integer;
begin
  M.Msg := G_00903034;
  for I := 0 to Clients.Count - 1 do
    TObject(Clients[I]).DefaultHandler(M);
end;

initialization
  G_00903034 := RegisterWindowMessageA('Font Manager Message');
  Classes.RegisterClass(TOSWSpaceText);

finalization
  Sub_0053EC38;

end.
