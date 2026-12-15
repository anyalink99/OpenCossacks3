unit OSWSpaceText;

interface
uses OSWState, OSWScene, OSWGeometry, OSWContext, OSWPersistentClasses, SysUtils, Classes, Graphics,
  {$IFDEF LINUX}LCLType{$ELSE}Windows{$ENDIF}, OSWTexture;

type
  {$IFDEF LINUX}
  _GLYPHMETRICSFLOAT = record
    gmfBlackBoxX, gmfBlackBoxY: Single;
    gmfptGlyphOrigin: record X, Y: Single end;
    gmfCellIncX, gmfCellIncY: Single;
  end;
  TGlyphMetricsFloat = _GLYPHMETRICSFLOAT;
  {$ENDIF}
  TSpaceTextCharRange = (stcrAlphaNum, stcrNumbers, stcrAll, stcrUnicode); // @size $01
  TOSWTextHorzAdjust = (haLeft, haCenter, haRight); // @size $01
  TOSWTextVertAdjust = (vaTop, vaCenter, vaBottom); // @size $01

  TOSWTextAdjust = class(TPersistent) // @size $10
  public
    FAdjustH: TOSWTextHorzAdjust; // @offset $04
    FAdjustV: TOSWTextVertAdjust; // @offset $05
    FOnChange: TNotifyEvent; // @offset $08
    constructor Create; // @addr $53EC54
    procedure Assign(Source: TPersistent); override; // @addr $53EC94
    procedure SetHorz(Value: TOSWTextHorzAdjust); // @addr $53ECD8
    procedure SetVert(Value: TOSWTextVertAdjust); // @addr $53ECF4
  published
    property Horz: TOSWTextHorzAdjust read FAdjustH write SetHorz default haLeft;
    property Vert: TOSWTextVertAdjust read FAdjustV write SetVert default vaTop;
  end;

  TFontEntry = record // @size $30
    Name: AnsiString; // @offset $00
    VirtualHandle: TOSWVirtualHandle; // @offset $04
    Styles: TFontStyles; // @offset $08
    Extrusion: Single; // @offset $0C
    Height: Single; // @offset $10
    RefCount: Integer; // @offset $14
    AllowedDeviation: Single; // @offset $18
    FirstChar: Integer; // @offset $1C
    LastChar: Integer; // @offset $20
    GlyphMetrics: array of TGlyphMetricsFloat; // @offset $24
    GlyphHandles: TPersistentObjectList; // @offset $28
    Clients: TList; // @offset $2C
  end;
  PFontEntry = ^TFontEntry;

  TOSWSpaceText = class(TOSWSceneObject) // @size $100
  public
    procedure NotifyChange(Sender: TObject); override; // @addr $5411EC @slot $34
    procedure DefaultHandler(var Message); override; // @addr $54121C @slot -16
    procedure NotifyFontChanged; // @addr $5411DC
  public
    FFont: TFont; // @offset $A8
    FText: AnsiString; // @offset $AC
    FWideText: WideString; // @offset $B0
    FExtrusion: Single; // @offset $B4
    FAllowedDeviation: Single; // @offset $B8
    FCharacterRange: TSpaceTextCharRange; // @offset $BC
    FCharacterRangeFirst: Integer; // @offset $C0
    FCharacterRangeLast: Integer; // @offset $C4
    FAdjust: TOSWTextAdjust; // @offset $C8
    FAspectRatio: Single; // @offset $CC
    FOblique: Single; // @offset $D0
    FFontHeight: Single; // @offset $D4
    FTextColor: TVector; // @offset $D8
    FScreenSpace: Boolean; // @offset $E8
    FFontChanged: Boolean; // @offset $E9
    FTextFontEntry: PFontEntry; // @offset $EC
    FHSpace: Single; // @offset $F0
    FVSpace: Single; // @offset $F4
    FCharOffsetY: Single; // @offset $F8
    FCharOffsetX: Single; // @offset $FC
    procedure WTextMetrics(const Text: WideString; var Width, Height: Single); // @addr $53EEDC
    procedure TextMetrics(const Text: AnsiString; var Width, Height: Single); // @addr $53F068
    function TextWrap(const Text: AnsiString; Width: Single; LineBreak: Char): AnsiString; // @addr $53F200
    function WTextWrap(const Text: WideString; Width: Single; LineBreak: WideChar): WideString; // @addr $53F3DC
    function TextCharWidth(Character: Char): Single; // @addr $53F5B8
    procedure SetFontHeight(Value: Single); // @addr $540464
    constructor Create(AOwner: TComponent); override; // @addr $53ED10
    procedure SetExtrusion(Value: Single); // @addr $540288
    procedure SetAllowedDeviation(Value: Single); // @addr $5402B4
    procedure SetCharacterRange(Value: TSpaceTextCharRange); // @addr $5402FC
    procedure SetCharacterRangeFirst(Value: Integer); // @addr $540314
    procedure SetCharacterRangeLast(Value: Integer); // @addr $54032C
    procedure OnFontChange(Sender: TObject); // @addr $540344
    procedure SetAdjust(Value: TOSWTextAdjust); // @addr $5403F0
    procedure SetAspectRatio(Value: Single); // @addr $54040C
    procedure SetOblique(Value: Single); // @addr $540438
    function WTextCharWidth(Character: WideChar): Single; // @addr $53F620
    function WTextWidth(const Text: WideString): Single; // @unbound
    function TextWidth(const Text: AnsiString): Single; // @unbound
    procedure SetFont(Value: TFont); // @unbound
    function WTextHeight(const Text: WideString): Single; // @addr $53F688
    function TextHeight(const Text: AnsiString): Single; // @addr $53F69C
    function GetLengthText: Integer; // @addr $53F6B0
    function IsUnicode: Boolean; // @addr $53F6D4
    procedure DestroyHandle; override; // @addr $5400C4
    procedure GetFirstAndLastChar(var FirstChar, LastChar: Integer); // @addr $5400D4
    procedure SetText(Value: AnsiString); // @addr $540354
    procedure SetWideText(const Value: WideString); // @addr $5403C0
    destructor Destroy; override; // @addr $53EE7C
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $540124 @slot $98
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $53F830 @slot $90
  end;

  TOSWSpaceText2D = class(TOSWSpaceText) // @size $100
  public
    constructor Create(AOwner: TComponent); override; // @addr $541234
    procedure ATextRender2D(var RCI: TRenderContextInfo; const Text: AnsiString; const Position: TVector); // @addr $541270
    procedure WTextRender2D(var RCI: TRenderContextInfo; const Text: WideString; const Position: TVector); // @addr $541310
  end;

  TFontManager = class(TList) // @size $14
  public
    FCurrentBase: Cardinal; // @offset $10
    function GetFontBase(Name: AnsiString; Height: Integer; Styles: TFontStyles; Extrusion, Deviation: Single; FirstChar, LastChar: Integer; Client: TObject): PFontEntry; // @addr $5406D8
    procedure BuildChars(Entry: PFontEntry; Text: WideString); // @addr $540DF0
    procedure BuildGlyphInfo(Entry: PFontEntry; Text: WideString); // @addr $540B9C
    procedure Release(Entry: PFontEntry; Client: TObject); // @addr $5410D0
    constructor Create; // @addr $540490
    function IsFontEntryUnicode(Entry: PFontEntry): Boolean; // @addr $5406C0
    procedure VirtualHandleAlloc(Sender: TOSWVirtualHandle; var Handle: Integer); // @addr $5405D8
    procedure VirtualHandleDestroy(Sender: TOSWVirtualHandle; var Handle: Integer); // @addr $5405E0
    function FindFont(AName: AnsiString; AHeight: Integer; AStyles: TFontStyles; AExtrusion, ADeviation: Single; AFirstChar, ALastChar: Integer): PFontEntry; // @addr $5405F4
    procedure NotifyClients(Clients: TList); // @addr $5411A4
    destructor Destroy; override; // @addr $5404C8
  end;

function FontManager: TFontManager; // @addr $53EC18
procedure ReleaseFontManager; // @addr $53EC38

var
  vFontManagerMsgID: Cardinal; // @addr $903034

implementation

uses Math, Messages, {$IFDEF LINUX}LCLIntf, {$ENDIF}XWideStrUtils, OSWXOpenGL, OSWOpenGL;

var
  SharedFontManager: TFontManager; // @addr $90303C


{ @routine $53EC18 FontManager }
function FontManager: TFontManager;
begin
  if SharedFontManager = nil then SharedFontManager := TFontManager.Create;
  Result := SharedFontManager;
end;
{ @end $53EC18 }

{ @routine $53EC38 ReleaseFontManager }
procedure ReleaseFontManager;
begin
  if SharedFontManager <> nil then
  begin
    SharedFontManager.Free;
    SharedFontManager := nil;
  end;
end;
{ @end $53EC38 }

{ @routine $53EC54 TOSWTextAdjust_Create }
constructor TOSWTextAdjust.Create;
begin
  inherited Create;
  FAdjustH := haLeft;
  FAdjustV := vaTop;
end;
{ @end $53EC54 }

{ @routine $53EC94 TOSWTextAdjust_Assign }
procedure TOSWTextAdjust.Assign(Source: TPersistent);
begin
  if Source is TOSWTextAdjust then
  begin
    with TOSWTextAdjust(Source) do
    begin
      Self.FAdjustH := FAdjustH;
      Self.FAdjustV := FAdjustV;
    end;
    if Assigned(FOnChange) then
      FOnChange(Self);
  end
  else
    inherited Assign(Source);
end;
{ @end $53EC94 }

{ @routine $53ECD8 TOSWTextAdjust_SetHorz }
procedure TOSWTextAdjust.SetHorz(Value: TOSWTextHorzAdjust);
begin
  if Value <> FAdjustH then
  begin
    FAdjustH := Value;
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;
{ @end $53ECD8 }

{ @routine $53ECF4 TOSWTextAdjust_SetVert }
procedure TOSWTextAdjust.SetVert(Value: TOSWTextVertAdjust);
begin
  if Value <> FAdjustV then
  begin
    FAdjustV := Value;
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;
{ @end $53ECF4 }

{ @routine $53ED10 TOSWSpaceText_Create }
constructor TOSWSpaceText.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Material.BlendingMode := bmOpaque;
  Material.FaceCulling := fcNoCull;
  Material.MaterialOptions := [moIgnoreFog, moNoLighting];
  Material.GetTexture.SetDisabled(True);
  Material.BackProperties.Diffuse.SetColorVector(clrWhite);
  Material.FrontProperties.Diffuse.SetColorVector(clrWhite);
  FScreenSpace := True;
  FFont := TFont.Create;
  FFont.Name := 'Arial';
  FFontChanged := True;
  FTextColor := clrWhite;
  SetCharacterRange(stcrAll);
  SetCharacterRangeFirst(0);
  SetCharacterRangeLast(0);
  FFont.OnChange := OnFontChange;
  FAdjust := TOSWTextAdjust.Create;
  ObjectStyle := [osDirectDraw];
  FHSpace := 0;
  FVSpace := 1;
  FCharOffsetY := 0;
  FCharOffsetX := 0;
end;
{ @end $53ED10 }

{ @routine $53EE7C TOSWSpaceText_Destroy }
destructor TOSWSpaceText.Destroy;
begin
  FAdjust.FOnChange := nil;
  FAdjust.Free;
  FFont.OnChange := nil;
  FFont.Free;
  FontManager.Release(FTextFontEntry, Self);
  inherited;
end;
{ @end $53EE7C }

{ @routine $53EEDC TOSWSpaceText_WTextMetrics }
procedure TOSWSpaceText.WTextMetrics(const Text: WideString; var Width, Height: Single);
var
  GlyphIndex, I, FirstChar, LastChar: Integer;
  Buffer: WideString;
  Metrics: TGlyphMetricsFloat;
  Ch: WideChar;
  MaxWidth: Single;
begin
  Width := 0;
  Height := FFontHeight;
  if FTextFontEntry <> nil then
  begin
    GetFirstAndLastChar(FirstChar, LastChar);
    if Text = '' then Buffer := FWideText else Buffer := Text;
    MaxWidth := 0;
    Ch := #0;
    for I := 1 to Length(Buffer) do
    begin
      if Ch = #13 then Height := Height + FFontHeight + FVSpace;
      Ch := Buffer[I];
      case Ch of
        #10: Continue;
        #13:
          begin
            MaxWidth := Max(MaxWidth, Width);
            Width := 0;
            Continue;
          end;
      end;
      GlyphIndex := Ord(Ch) - FirstChar;
      if FTextFontEntry^.GlyphMetrics[GlyphIndex].gmfCellIncX = 0 then
        FontManager.BuildGlyphInfo(FTextFontEntry, Buffer);
      Metrics := FTextFontEntry^.GlyphMetrics[GlyphIndex];
      Width := Width + Metrics.gmfCellIncX + FHSpace;
    end;
    Width := Max(MaxWidth, Width);
  end;
end;
{ @end $53EEDC }

{ @routine $53F068 TOSWSpaceText_TextMetrics }
procedure TOSWSpaceText.TextMetrics(const Text: AnsiString; var Width, Height: Single);
var
  I, FirstChar, LastChar: Integer;
  Buffer: AnsiString;
  Metrics: TGlyphMetricsFloat;
  Ch: Char;
  MaxWidth: Single;
begin
  Width := 0;
  Height := FFontHeight;
  if FTextFontEntry <> nil then
  begin
    GetFirstAndLastChar(FirstChar, LastChar);
    if Text = '' then Buffer := FText else Buffer := Text;
    MaxWidth := 0;
    Ch := #0;
    for I := 1 to Length(Buffer) do
    begin
      if Ch = #13 then Height := Height + FFontHeight + FVSpace;
      Ch := Buffer[I];
      case Ch of
        #10: Continue;
        #13:
          begin
            MaxWidth := Max(MaxWidth, Width);
            Width := 0;
            Continue;
          end;
      end;
      if FTextFontEntry^.GlyphMetrics[Ord(Ch) - FirstChar].gmfCellIncX = 0 then
        FontManager.BuildGlyphInfo(FTextFontEntry, Buffer);
      Metrics := FTextFontEntry^.GlyphMetrics[Ord(Ch) - FirstChar];
      Width := Width + Metrics.gmfCellIncX + FHSpace;
    end;
    Width := Max(MaxWidth, Width);
  end;
end;
{ @end $53F068 }

{ @routine $53F200 TOSWSpaceText_TextWrap }
function TOSWSpaceText.TextWrap(const Text: AnsiString; Width: Single; LineBreak: Char): AnsiString;
var
  Start, Dest, WordStart, Previous: PChar;
  LineWidth, Advance: Single;
  I, WordIndex, J: Integer;
  IsBreak: Boolean;
begin
  SetLength(Result, Length(Text) * 2);
  Start := PChar(Result);
  Dest := Start;
  WordStart := nil;
  Previous := nil;
  I := 1;
  WordIndex := 1;
  LineWidth := 0;
  while I <= Length(Text) do
  begin
    if Text[I] = LineBreak then
    begin
      Dest^ := LineBreak;
      Inc(Dest);
      WordStart := nil;
      Previous := nil;
      LineWidth := 0;
      I := I + 1;
      Continue;
    end;
    IsBreak := Text[I] in [#9, ' '..'/', ':'..'<', '>'..'@', '['..'^', '`', '{'..'~'];
    if IsBreak then WordStart := nil;
    Advance := TextCharWidth(Text[I]);
    if Advance <= 0 then
    begin
      I := I + 1;
      Continue;
    end;
    LineWidth := LineWidth + Advance + FHSpace;
    if LineWidth >= Width then
    begin
      if WordStart = Previous then
      begin
        Dest^ := LineBreak;
        Inc(Dest);
        WordStart := nil;
      end
      else if WordStart <> nil then
      begin
        for J := Dest - WordStart downto 1 do WordStart[J] := WordStart[J - 1];
        WordStart^ := LineBreak;
        Dest := WordStart;
        I := WordIndex;
        Inc(Dest);
      end
      else
      begin
        Dest^ := LineBreak;
        Inc(Dest);
      end;
      Previous := WordStart;
      LineWidth := 0;
    end;
    if not IsBreak and (WordStart = nil) then
    begin
      WordStart := Dest;
      WordIndex := I;
      if Previous = nil then Previous := WordStart;
    end;
    Dest^ := Text[I];
    Inc(Dest);
    I := I + 1;
  end;
  SetLength(Result, Dest - Start);
end;
{ @end $53F200 }

var
  WideBreakChars: WideString = ' .,'#9':;<>?/\|+-*~`''"{}[]()!@#$%^&'; // @addr $8F613C

{ @routine $53F3DC TOSWSpaceText_WTextWrap }
function TOSWSpaceText.WTextWrap(const Text: WideString; Width: Single; LineBreak: WideChar): WideString;
var
  Start, Dest, WordStart, Previous: PWideChar;
  LineWidth, Advance: Single;
  I, WordIndex, J: Integer;
  IsBreak: Boolean;
begin
  SetLength(Result, Length(Text) * 2);
  Start := PWideChar(Result);
  Dest := Start;
  WordStart := nil;
  Previous := nil;
  I := 1;
  WordIndex := 1;
  LineWidth := 0;
  while I <= Length(Text) do
  begin
    if Text[I] = LineBreak then
    begin
      Dest^ := LineBreak;
      Inc(Dest);
      WordStart := nil;
      Previous := nil;
      LineWidth := 0;
      I := I + 1;
      Continue;
    end;
    IsBreak := WPos(Text[I], WideBreakChars) > 0;
    if IsBreak then WordStart := nil;
    Advance := WTextCharWidth(Text[I]);
    if Advance <= 0 then
    begin
      I := I + 1;
      Continue;
    end;
    LineWidth := LineWidth + Advance + FHSpace;
    if LineWidth >= Width then
    begin
      if WordStart = Previous then
      begin
        Dest^ := LineBreak;
        Inc(Dest);
        WordStart := nil;
      end
      else if WordStart <> nil then
      begin
        for J := Dest - WordStart downto 1 do WordStart[J] := WordStart[J - 1];
        WordStart^ := LineBreak;
        Dest := WordStart;
        I := WordIndex;
        Inc(Dest);
      end
      else
      begin
        Dest^ := LineBreak;
        Inc(Dest);
      end;
      Previous := WordStart;
      LineWidth := 0;
    end;
    if not IsBreak and (WordStart = nil) then
    begin
      WordStart := Dest;
      WordIndex := I;
      if Previous = nil then Previous := WordStart;
    end;
    Dest^ := Text[I];
    Inc(Dest);
    I := I + 1;
  end;
  SetLength(Result, Dest - Start);
end;
{ @end $53F3DC }

function TOSWSpaceText.WTextWidth(const Text: WideString): Single;
var
  Height: Single;
begin
  WTextMetrics(Text, Result, Height);
end;

{ @routine $53F5B8 TOSWSpaceText_TextCharWidth }
function TOSWSpaceText.TextCharWidth(Character: Char): Single;
var
  Width, Height: Single;
begin
  TextMetrics(Character, Width, Height);
  Result := Width;
end;
{ @end $53F5B8 }

{ @routine $53F620 TOSWSpaceText_WTextCharWidth }
function TOSWSpaceText.WTextCharWidth(Character: WideChar): Single;
var
  Width, Height: Single;
begin
  WTextMetrics(Character, Width, Height);
  Result := Width;
end;
{ @end $53F620 }

function TOSWSpaceText.TextWidth(const Text: AnsiString): Single;
var
  Height: Single;
begin
  TextMetrics(Text, Result, Height);
end;

{ @routine $53F688 TOSWSpaceText_WTextHeight }
function TOSWSpaceText.WTextHeight(const Text: WideString): Single;
var
  Width: Single;
begin
  WTextMetrics(Text, Width, Result);
end;
{ @end $53F688 }

{ @routine $53F69C TOSWSpaceText_TextHeight }
function TOSWSpaceText.TextHeight(const Text: AnsiString): Single;
var
  Width: Single;
begin
  TextMetrics(Text, Width, Result);
end;
{ @end $53F69C }

{ @routine $53F6B0 TOSWSpaceText_GetLengthText }
function TOSWSpaceText.GetLengthText: Integer;
begin
  if FCharacterRange = stcrUnicode then Result := Length(FWideText) else Result := Length(FText);
end;
{ @end $53F6B0 }

{ @routine $53F6D4 TOSWSpaceText_IsUnicode }
function TOSWSpaceText.IsUnicode: Boolean;
begin
  Result := FCharacterRange = stcrUnicode;
end;
{ @end $53F6D4 }

{ @routine $53F830 TOSWSpaceText_BuildList }
procedure TOSWSpaceText.BuildList(var RCI: TRenderContextInfo);
var
  FirstChar, LastChar, I, Code: Integer;
  Width, Height, CharScale, LineStep: Single;
  ModelView: TMatrix;
  Origin: TAffineVector;

  // @nested $53F6E0 TextLineWidth
  function TextLineWidth(Text: AnsiString; Start: Integer): Single; // @addr $53F6E0
  var
    J: Integer;
    Metrics: TGlyphMetricsFloat;
  begin
    Result := 0;
    for J := Start to Length(Text) do
    begin
      if Text[J] = #13 then Break;
      Metrics := FTextFontEntry^.GlyphMetrics[Ord(Text[J]) - FirstChar];
      Result := Result + Metrics.gmfCellIncX;
    end;
  end;

  // @nested $53F788 WTextLineWidth
  function WTextLineWidth(Text: WideString; Start: Integer): Single; // @addr $53F788
  var
    J: Integer;
    Metrics: TGlyphMetricsFloat;
  begin
    Result := 0;
    for J := Start to Length(Text) do
    begin
      if Text[J] = #13 then Break;
      Metrics := FTextFontEntry^.GlyphMetrics[Ord(Text[J]) - FirstChar];
      Result := Result + Metrics.gmfCellIncX;
    end;
  end;
begin
  if GetLengthText > 0 then
  begin
    LineStep := FFontHeight + FVSpace;
    glPushMatrix;
    GetFirstAndLastChar(FirstChar, LastChar);
    if FAspectRatio <> 0 then glScalef(FAspectRatio, 1, 1);
    if FOblique <> 0 then glRotatef(FOblique, 0, 0, 1);
    if (FFontHeight <> 0) and not FScreenSpace then
    begin
      CharScale := FFontHeight * 96 / 72;
      glScalef(CharScale, CharScale, 1);
    end;
    Material.Apply(RCI);
    RCI.States.SetGLState(stBlend);
    RCI.States.SetGLState(stAlphaTest);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
    RCI.States.SetGLColorMaterial($408, $1602);
    glColor4fv(@FTextColor);
    glTranslatef(FCharOffsetX, FCharOffsetY, 0);
    if FAdjust.FAdjustV <> vaTop then
    begin
      if IsUnicode then Height := WTextHeight('') else Height := TextHeight('');
      case FAdjust.FAdjustV of
        vaTop: glTranslatef(0, -FFontHeight, 0);
        vaBottom: glTranslatef(0, -FFontHeight + Height, 0);
        vaCenter: glTranslatef(0, -FFontHeight + Height * 0.5, 0);
      end;
    end
    else glTranslatef(0, -FFontHeight, 0);
    glPushMatrix;
    if IsUnicode then
    begin
      if FAdjust.FAdjustH <> haLeft then
      begin
        Width := WTextLineWidth(FWideText, 1);
        case FAdjust.FAdjustH of
          haCenter: glTranslatef(-Width * 0.5, 0, 0);
          haRight: glTranslatef(-Width, 0, 0);
        end;
      end;
      if FScreenSpace then
      begin
        glGetFloatv($0BA6, @ModelView);
        Origin := VectorTransform(NullVector, ModelView);
        if Origin[0] < 0 then
        begin
          glRasterPos2f(-(Origin[0] - 1), 0);
          glBitmap(0, 0, 0, 0, Origin[0] + 1, 0, nil);
        end
        else glRasterPos2f(0, 0);
      end;
      for I := 1 to Length(FWideText) do
      begin
        Code := Ord(FWideText[I]);
        if Code = 13 then
        begin
          glPopMatrix;
          glTranslatef(0, -LineStep, 0);
          glPushMatrix;
          if FAdjust.FAdjustH <> haLeft then
          begin
            Width := WTextLineWidth(FWideText, I + 1);
            case FAdjust.FAdjustH of
              haCenter: glTranslatef(-Width * 0.5, 0, 0);
              haRight: glTranslatef(-Width, 0, 0);
            end;
          end;
          if FScreenSpace then
          begin
            glGetFloatv($0BA6, @ModelView);
            Origin := VectorTransform(NullVector, ModelView);
            if Origin[0] < 0 then
            begin
              glRasterPos2f(-(Origin[0] - 1), 0);
              glBitmap(0, 0, 0, 0, Origin[0] + 1, 0, nil);
            end
            else glRasterPos2f(0, 0);
          end;
        end
        else if Code <> 10 then
        begin
          if (FTextFontEntry^.GlyphHandles.Get(Code - FirstChar) = nil) or
             (TOSWListHandle(FTextFontEntry^.GlyphHandles.Get(Code - FirstChar)).Handle = 0) then
            FontManager.BuildChars(FTextFontEntry, FWideText);
          if FHSpace <> 0 then glBitmap(0, 0, 0, 0, FHSpace, 0, nil);
          glCallList(TOSWListHandle(FTextFontEntry^.GlyphHandles.Get(Code - FirstChar)).Handle);
        end;
      end;
    end
    else
    begin
      if FAdjust.FAdjustH <> haLeft then
      begin
        Width := TextLineWidth(FText, 1);
        case FAdjust.FAdjustH of
          haCenter: glTranslatef(-Width * 0.5, 0, 0);
          haRight: glTranslatef(-Width, 0, 0);
        end;
      end;
      if FScreenSpace then
      begin
        glGetFloatv($0BA6, @ModelView);
        Origin := VectorTransform(NullVector, ModelView);
        if Origin[0] < 0 then
        begin
          glRasterPos2f(-(Origin[0] - 1), 0);
          glBitmap(0, 0, 0, 0, Origin[0] + 1, 0, nil);
        end
        else glRasterPos2f(0, 0);
      end;
      for I := 1 to Length(FText) do
      begin
        Code := Ord(FText[I]);
        if Code = 13 then
        begin
          glPopMatrix;
          glTranslatef(0, -LineStep, 0);
          glPushMatrix;
          if FAdjust.FAdjustH <> haLeft then
          begin
            Width := TextLineWidth(FText, I + 1);
            case FAdjust.FAdjustH of
              haCenter: glTranslatef(-Width * 0.5, 0, 0);
              haRight: glTranslatef(-Width, 0, 0);
            end;
          end;
          if FScreenSpace then
          begin
            glGetFloatv($0BA6, @ModelView);
            Origin := VectorTransform(NullVector, ModelView);
            if Origin[0] < 0 then
            begin
              glRasterPos2f(-(Origin[0] - 1), 0);
              glBitmap(0, 0, 0, 0, Origin[0] + 1, 0, nil);
            end
            else glRasterPos2f(0, 0);
          end;
        end
        else if Code <> 10 then
        begin
          if (FTextFontEntry^.GlyphHandles.Get(Code - FirstChar) = nil) or
             (TOSWListHandle(FTextFontEntry^.GlyphHandles.Get(Code - FirstChar)).Handle = 0) then
            FontManager.BuildChars(FTextFontEntry, FText);
          if FHSpace <> 0 then glBitmap(0, 0, 0, 0, FHSpace, 0, nil);
          glCallList(TOSWListHandle(FTextFontEntry^.GlyphHandles.Get(Code - FirstChar)).Handle);
        end;
      end;
    end;
    glPopMatrix;
    Material.UnApply(RCI);
    glPopMatrix;
  end;
end;
{ @end $53F830 }

{ @routine $5400C4 TOSWSpaceText_DestroyHandle }
procedure TOSWSpaceText.DestroyHandle;
begin
  FFontChanged := True;
  inherited;
end;
{ @end $5400C4 }

{ @routine $5400D4 TOSWSpaceText_GetFirstAndLastChar }
procedure TOSWSpaceText.GetFirstAndLastChar(var FirstChar, LastChar: Integer);
begin
  case FCharacterRange of
    stcrAlphaNum: begin FirstChar := 32; LastChar := 127; end;
    stcrNumbers: begin FirstChar := 48; LastChar := 57; end;
    stcrUnicode: begin FirstChar := FCharacterRangeFirst; LastChar := FCharacterRangeLast; end;
  else
    FirstChar := 0;
    LastChar := 255;
  end;
end;
{ @end $5400D4 }

{ @routine $540124 TOSWSpaceText_DoRender }
procedure TOSWSpaceText.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  FirstChar, LastChar: Integer;
begin
  if GetLengthText > 0 then
    if FFontChanged or ((FTextFontEntry <> nil) and (FTextFontEntry^.VirtualHandle.Handle = 0) and not IsUnicode) then
      with FFont do
      begin
        FontManager.Release(FTextFontEntry, Self);
        GetFirstAndLastChar(FirstChar, LastChar);
        if FScreenSpace then
          FTextFontEntry := FontManager.GetFontBase(Name, OSWGeometry.Round(FFontHeight), Style, FExtrusion, FAllowedDeviation, FirstChar, LastChar, Self)
        else
          FTextFontEntry := FontManager.GetFontBase(Name, 0, Style, FExtrusion, FAllowedDeviation, FirstChar, LastChar, Self);
        FFontChanged := False;
      end;
  inherited DoRender(RCI, RenderSelf, RenderChildren);
end;
{ @end $540124 }

{ @routine $540288 TOSWSpaceText_SetExtrusion }
procedure TOSWSpaceText.SetExtrusion(Value: Single);
begin
  if FExtrusion <> Value then
  begin
    FExtrusion := Value;
    OnFontChange(nil);
  end;
end;
{ @end $540288 }

{ @routine $5402B4 TOSWSpaceText_SetAllowedDeviation }
procedure TOSWSpaceText.SetAllowedDeviation(Value: Single);
begin
  if FAllowedDeviation <> Value then
  begin
    if Value > 0 then
      FAllowedDeviation := Value
    else
      FAllowedDeviation := 0;
    OnFontChange(nil);
  end;
end;
{ @end $5402B4 }

{ @routine $5402FC TOSWSpaceText_SetCharacterRange }
procedure TOSWSpaceText.SetCharacterRange(Value: TSpaceTextCharRange);
begin
  if Value <> FCharacterRange then
  begin
    FCharacterRange := Value;
    OnFontChange(nil);
  end;
end;
{ @end $5402FC }

{ @routine $540314 TOSWSpaceText_SetCharacterRangeFirst }
procedure TOSWSpaceText.SetCharacterRangeFirst(Value: Integer);
begin
  if Value <> FCharacterRangeFirst then
  begin
    FCharacterRangeFirst := Value;
    OnFontChange(nil);
  end;
end;
{ @end $540314 }

{ @routine $54032C TOSWSpaceText_SetCharacterRangeLast }
procedure TOSWSpaceText.SetCharacterRangeLast(Value: Integer);
begin
  if Value <> FCharacterRangeLast then
  begin
    FCharacterRangeLast := Value;
    OnFontChange(nil);
  end;
end;
{ @end $54032C }

procedure TOSWSpaceText.SetFont(Value: TFont);
begin
  FFont.Assign(Value);
  OnFontChange(nil);
end;

{ @routine $540344 TOSWSpaceText_OnFontChange }
procedure TOSWSpaceText.OnFontChange(Sender: TObject);
begin
  FFontChanged := True;
  StructureChanged;
end;
{ @end $540344 }

{ @routine $540354 TOSWSpaceText_SetText }
procedure TOSWSpaceText.SetText(Value: AnsiString);
begin
  if FText <> Value then
  begin
    FText := Value;
    StructureChanged;
  end;
end;
{ @end $540354 }

{ @routine $5403C0 TOSWSpaceText_SetWideText }
procedure TOSWSpaceText.SetWideText(const Value: WideString);
begin
  if FWideText <> Value then
  begin
    FWideText := Value;
    StructureChanged;
  end;
end;
{ @end $5403C0 }

{ @routine $5403F0 TOSWSpaceText_SetAdjust }
procedure TOSWSpaceText.SetAdjust(Value: TOSWTextAdjust);
begin
  FAdjust.Assign(Value);
  StructureChanged;
end;
{ @end $5403F0 }

{ @routine $54040C TOSWSpaceText_SetAspectRatio }
procedure TOSWSpaceText.SetAspectRatio(Value: Single);
begin
  if FAspectRatio <> Value then
  begin
    FAspectRatio := Value;
    StructureChanged;
  end;
end;
{ @end $54040C }

{ @routine $540438 TOSWSpaceText_SetOblique }
procedure TOSWSpaceText.SetOblique(Value: Single);
begin
  if FOblique <> Value then
  begin
    FOblique := Value;
    StructureChanged;
  end;
end;
{ @end $540438 }

{ @routine $540464 TOSWSpaceText_SetFontHeight }
procedure TOSWSpaceText.SetFontHeight(Value: Single);
begin
  if Value <> FFontHeight then
  begin
    FFontHeight := Value;
    StructureChanged;
  end;
end;
{ @end $540464 }

{ @routine $540490 TFontManager_Create }
constructor TFontManager.Create;
begin
  inherited Create;
end;
{ @end $540490 }

{ @routine $5404C8 TFontManager_Destroy }
destructor TFontManager.Destroy;
var
  I, J: Integer;
begin
  for I := 0 to Count - 1 do
  begin
    PFontEntry(Items[I])^.VirtualHandle.Free;
    for J := 0 to PFontEntry(Items[I])^.GlyphHandles.Count - 1 do
      if PFontEntry(Items[I])^.GlyphHandles.Get(J) <> nil then
      begin
        TOSWContextHandle(PFontEntry(Items[I])^.GlyphHandles.Get(J)).DestroyHandle;
        TObject(PFontEntry(Items[I])^.GlyphHandles.Get(J)).Free;
        PFontEntry(Items[I])^.GlyphHandles.Put(J, nil);
      end;
    PFontEntry(Items[I])^.GlyphMetrics := nil;
    NotifyClients(PFontEntry(Items[I])^.Clients);
    FreeMem(Items[I], SizeOf(TFontEntry));
  end;
  inherited;
end;
{ @end $5404C8 }

{ @routine $5405D8 TFontManager_VirtualHandleAlloc }
procedure TFontManager.VirtualHandleAlloc(Sender: TOSWVirtualHandle; var Handle: Integer);
begin
  Handle := FCurrentBase;
end;
{ @end $5405D8 }

{ @routine $5405E0 TFontManager_VirtualHandleDestroy }
procedure TFontManager.VirtualHandleDestroy(Sender: TOSWVirtualHandle; var Handle: Integer);
begin
  if Handle <> 0 then
    glDeleteLists(Handle, Sender.Tag);
end;
{ @end $5405E0 }

{ @routine $5405F4 TFontManager_FindFont }
function TFontManager.FindFont(AName: AnsiString; AHeight: Integer; AStyles: TFontStyles; AExtrusion, ADeviation: Single; AFirstChar, ALastChar: Integer): PFontEntry;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    with PFontEntry(Items[I])^ do
      if (CompareText(Name, AName) = 0) and (Styles = AStyles) and
         (Extrusion = AExtrusion) and (AllowedDeviation = ADeviation) and
         (FirstChar = AFirstChar) and (LastChar = ALastChar) and (AHeight = Height) then
      begin
        Result := Items[I];
        Break;
      end;
end;
{ @end $5405F4 }

{ @routine $5406C0 TFontManager_IsFontEntryUnicode }
function TFontManager.IsFontEntryUnicode(Entry: PFontEntry): Boolean;
begin
  if (Entry^.LastChar > 255) or (Entry^.FirstChar > 255) then Result := True
  else Result := False;
end;
{ @end $5406C0 }

{ @routine $5406D8 TFontManager_GetFontBase }
function TFontManager.GetFontBase(Name: AnsiString; Height: Integer; Styles: TFontStyles; Extrusion, Deviation: Single; FirstChar, LastChar: Integer; Client: TObject): PFontEntry;
var
  Entry: PFontEntry;
  MemDC: {$IFDEF LINUX}LCLType{$ELSE}Windows{$ENDIF}.HDC;
  Font: TFont;
  ListCount: Integer;
  OldFont: HGDIOBJ;
  I: Integer;
  {$IFNDEF LINUX}
  Glyph: TGlyphMetrics;
  Transform: TMat2;
  {$ENDIF}
begin
  Entry := FindFont(Name, Height, Styles, Extrusion, Deviation, FirstChar, LastChar);
  if Assigned(Entry) then
  begin
    Inc(Entry^.RefCount);
    if Entry^.Clients.IndexOf(Client) < 0 then
      Entry^.Clients.Add(Client);
    Result := Entry;
  end
  else
    Result := nil;
  if (Result = nil) or ((Result <> nil) and (Result^.VirtualHandle.Handle = 0)
    and not IsFontEntryUnicode(Result)) then
  begin
    ListCount := LastChar - FirstChar + 1;
    if Entry = nil then
    begin
      New(Entry);
      Entry^.Name := Name;
      Entry^.VirtualHandle := TOSWVirtualHandle.Create;
      if not IsFontEntryUnicode(Entry) then
      begin
        Entry^.VirtualHandle.FOnAllocate := VirtualHandleAlloc;
        Entry^.VirtualHandle.FOnDestroy := VirtualHandleDestroy;
        Entry^.VirtualHandle.Tag := ListCount;
      end;
      Entry^.Styles := Styles;
      Entry^.Extrusion := Extrusion;
      Entry^.RefCount := 1;
      Entry^.FirstChar := FirstChar;
      Entry^.LastChar := LastChar;
      Entry^.AllowedDeviation := Deviation;
      Entry^.Clients := TList.Create;
      with Entry^.Clients do
        Add(Client);
      SetLength(Entry^.GlyphMetrics, ListCount);
      Entry^.GlyphHandles := TPersistentObjectList.Create;
      if IsFontEntryUnicode(Entry) then
        Entry^.GlyphHandles.Count := ListCount
      else
        Entry^.GlyphHandles.Count := 0;
      Entry^.Height := Height;
      Add(Entry);
    end;
    if not IsFontEntryUnicode(Entry) then
    begin
      Font := TFont.Create;
      MemDC := CreateCompatibleDC(0);
      try
        Font.Name := Name;
        Font.Style := Styles;
        if Entry^.Height > 0 then
          Font.Height := -OSWGeometry.Round(Entry^.Height);
        OldFont := SelectObject(MemDC, Font.Handle);
        I := glGenLists(ListCount);
        FCurrentBase := I;
        if I = 0 then
          raise Exception.Create('FontManager: no more display lists available');
        Entry^.VirtualHandle.AllocateHandle;
        // The Linux font manager allocates the lists but has no glyph-outline provider.
        {$IFNDEF LINUX}
        if Entry^.Height > 0 then
        begin
          Transform.eM11.fract := 0;
          Transform.eM11.value := 1;
          Transform.eM12.fract := 0;
          Transform.eM12.value := 0;
          Transform.eM21.fract := 0;
          Transform.eM21.value := 0;
          Transform.eM22.fract := 0;
          Transform.eM22.value := -1;
          for I := 0 to ListCount - 1 do
          begin
            GetGlyphOutlineA(MemDC, I + FirstChar, GGO_BITMAP, Glyph, 0, nil, Transform);
            Entry^.GlyphMetrics[I].gmfBlackBoxX := Glyph.gmBlackBoxX;
            Entry^.GlyphMetrics[I].gmfBlackBoxY := Glyph.gmBlackBoxY;
            Entry^.GlyphMetrics[I].gmfCellIncX := Glyph.gmCellIncX;
            Entry^.GlyphMetrics[I].gmfCellIncY := Glyph.gmCellIncY;
            Entry^.GlyphMetrics[I].gmfptGlyphOrigin.X := Glyph.gmptGlyphOrigin.X;
            Entry^.GlyphMetrics[I].gmfptGlyphOrigin.Y := Glyph.gmptGlyphOrigin.Y;
          end;
          glGetError;
          if not OSWOpenGL.wglUseFontBitmaps(MemDC, FirstChar, ListCount, FCurrentBase) then
            raise Exception.Create('FontManager: font creation failed');
        end
        else
        begin
          glGetError;
          if not OSWOpenGL.wglUseFontOutlines(MemDC, FirstChar, ListCount, FCurrentBase,
            Deviation, Extrusion, WGL_FONT_POLYGONS, @Entry^.GlyphMetrics[0]) then
            raise Exception.Create('FontManager: font creation failed');
        end;
        {$ENDIF}
      finally
        SelectObject(MemDC, OldFont);
        Font.Free;
        DeleteDC(MemDC);
      end;
    end;
    Result := Entry;
  end;
end;
{ @end $5406D8 }

{ @routine $540B9C TFontManager_BuildGlyphInfo }
procedure TFontManager.BuildGlyphInfo(Entry: PFontEntry; Text: WideString);
var
  MemDC: {$IFDEF LINUX}LCLType{$ELSE}Windows{$ENDIF}.HDC;
  Font: TFont;
  I, Character: Integer;
  OldFont: HGDIOBJ;
  {$IFNDEF LINUX}
  Glyph: TGlyphMetrics;
  Transform: TMat2;
  {$ENDIF}
begin
  if Entry^.Height <> 0 then
  begin
    Font := TFont.Create;
    MemDC := CreateCompatibleDC(0);
    try
      Font.Name := Entry^.Name;
      Font.Style := Entry^.Styles;
      Font.Height := -OSWGeometry.Round(Entry^.Height);
      {$IFNDEF LINUX}
      Transform.eM11.fract := 0;
      Transform.eM11.value := 1;
      Transform.eM12.fract := 0;
      Transform.eM12.value := 0;
      Transform.eM21.fract := 0;
      Transform.eM21.value := 0;
      Transform.eM22.fract := 0;
      Transform.eM22.value := -1;
      {$ENDIF}
      OldFont := SelectObject(MemDC, Font.Handle);
      for I := 1 to Length(Text) do
      begin
        Character := Ord(Text[I]);
        if Entry^.GlyphHandles.Get(Character - Entry^.FirstChar) = nil then
          Entry^.GlyphHandles.Put(Character - Entry^.FirstChar, TOSWListHandle.Create);
        {$IFNDEF LINUX}
        if (TOSWListHandle(Entry^.GlyphHandles.Get(Character - Entry^.FirstChar)).Handle = 0) and
          (Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfCellIncX = 0) then
        begin
          GetGlyphOutlineW(MemDC, Character, GGO_BITMAP, Glyph, 0, nil, Transform);
          Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfBlackBoxX := Glyph.gmBlackBoxX;
          Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfBlackBoxY := Glyph.gmBlackBoxY;
          Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfCellIncX := Glyph.gmCellIncX;
          Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfCellIncY := Glyph.gmCellIncY;
          Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfptGlyphOrigin.X := Glyph.gmptGlyphOrigin.X;
          Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfptGlyphOrigin.Y := Glyph.gmptGlyphOrigin.Y;
        end;
        {$ENDIF}
      end;
    finally
      SelectObject(MemDC, OldFont);
      Font.Free;
      DeleteDC(MemDC);
    end;
  end;
end;
{ @end $540B9C }

{ @routine $540DF0 TFontManager_BuildChars }
procedure TFontManager.BuildChars(Entry: PFontEntry; Text: WideString);
var
  MemDC: {$IFDEF LINUX}LCLType{$ELSE}Windows{$ENDIF}.HDC;
  Font: TFont;
  I, Character: Integer;
  OldFont: HGDIOBJ;
  {$IFNDEF LINUX}
  Glyph: TGlyphMetrics;
  Transform: TMat2;
  {$ENDIF}
begin
  Font := TFont.Create;
  MemDC := CreateCompatibleDC(0);
  try
    Font.Name := Entry^.Name;
    Font.Style := Entry^.Styles;
    if Entry^.Height > 0 then
    begin
      Font.Height := -OSWGeometry.Round(Entry^.Height);
      {$IFNDEF LINUX}
      Transform.eM11.fract := 0;
      Transform.eM11.value := 1;
      Transform.eM12.fract := 0;
      Transform.eM12.value := 0;
      Transform.eM21.fract := 0;
      Transform.eM21.value := 0;
      Transform.eM22.fract := 0;
      Transform.eM22.value := -1;
      {$ENDIF}
    end;
    OldFont := SelectObject(MemDC, Font.Handle);
    for I := 1 to Length(Text) do
    begin
      Character := Ord(Text[I]);
      if Entry^.GlyphHandles.Get(Character - Entry^.FirstChar) = nil then
        Entry^.GlyphHandles.Put(Character - Entry^.FirstChar, TOSWListHandle.Create);
      if TOSWListHandle(Entry^.GlyphHandles.Get(Character - Entry^.FirstChar)).Handle = 0 then
      begin
        TOSWListHandle(Entry^.GlyphHandles.Get(Character - Entry^.FirstChar)).AllocateHandle;
        {$IFNDEF LINUX}
        if Entry^.Height > 0 then
        begin
          GetGlyphOutlineW(MemDC, Character, GGO_BITMAP, Glyph, 0, nil, Transform);
          Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfBlackBoxX := Glyph.gmBlackBoxX;
          Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfBlackBoxY := Glyph.gmBlackBoxY;
          Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfCellIncX := Glyph.gmCellIncX;
          Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfCellIncY := Glyph.gmCellIncY;
          Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfptGlyphOrigin.X := Glyph.gmptGlyphOrigin.X;
          Entry^.GlyphMetrics[Character - Entry^.FirstChar].gmfptGlyphOrigin.Y := Glyph.gmptGlyphOrigin.Y;
          glGetError;
          if not OSWOpenGL.wglUseFontBitmapsW(MemDC, Character, 1,
            TOSWListHandle(Entry^.GlyphHandles.Get(Character - Entry^.FirstChar)).Handle) then
            TOSWListHandle(Entry^.GlyphHandles.Get(Character - Entry^.FirstChar)).DestroyHandle;
        end
        else
        begin
          glGetError;
          if not OSWOpenGL.wglUseFontOutlinesW(MemDC, Character, 1,
            TOSWListHandle(Entry^.GlyphHandles.Get(Character - Entry^.FirstChar)).Handle,
            Entry^.AllowedDeviation, Entry^.Extrusion, WGL_FONT_POLYGONS,
            @Entry^.GlyphMetrics[Character - Entry^.FirstChar]) then
            TOSWListHandle(Entry^.GlyphHandles.Get(Character - Entry^.FirstChar)).DestroyHandle;
        end;
        {$ENDIF}
      end;
    end;
  finally
    SelectObject(MemDC, OldFont);
    Font.Free;
    DeleteDC(MemDC);
  end;
end;
{ @end $540DF0 }

{ @routine $5410D0 TFontManager_Release }
procedure TFontManager.Release(Entry: PFontEntry; Client: TObject);
var
  J: Integer;
  Msg: TMessage;
begin
  if Entry <> nil then
  begin
    Dec(Entry^.RefCount);
    if Client <> nil then
    begin
      Msg.Msg := vFontManagerMsgID;
      Client.DefaultHandler(Msg);
    end;
    Entry^.Clients.Remove(Client);
    if Entry^.RefCount = 0 then
    begin
      Entry^.VirtualHandle.Free;
      for J := 0 to Entry^.GlyphHandles.Count - 1 do
        if Entry^.GlyphHandles.Get(J) <> nil then
        begin
          TOSWContextHandle(Entry^.GlyphHandles.Get(J)).DestroyHandle;
          TObject(Entry^.GlyphHandles.Get(J)).Free;
          Entry^.GlyphHandles.Put(J, nil);
        end;
      Entry^.GlyphMetrics := nil;
      NotifyClients(Entry^.Clients);
      Entry^.Clients.Free;
      Remove(Entry);
      Dispose(Entry);
    end;
  end;
end;
{ @end $5410D0 }

{ @routine $5411A4 TFontManager_NotifyClients }
procedure TFontManager.NotifyClients(Clients: TList);
var
  I: Integer;
  Msg: TMessage;
begin
  Msg.Msg := vFontManagerMsgID;
  for I := 0 to Clients.Count - 1 do
    TObject(Clients[I]).DefaultHandler(Msg);
end;
{ @end $5411A4 }

{ @routine $5411DC TOSWSpaceText_NotifyFontChanged }
procedure TOSWSpaceText.NotifyFontChanged;
begin
  FTextFontEntry := nil;
  FFontChanged := True;
end;
{ @end $5411DC }

{ @routine $5411EC TOSWSpaceText_NotifyChange }
procedure TOSWSpaceText.NotifyChange(Sender: TObject);
begin
  if Sender is TFontManager then
    NotifyFontChanged
  else
    inherited NotifyChange(Sender);
end;
{ @end $5411EC }

{ @routine $54121C TOSWSpaceText_DefaultHandler }
procedure TOSWSpaceText.DefaultHandler(var Message);
begin
  if TMessage(Message).Msg = vFontManagerMsgID then
    NotifyFontChanged
  else
    inherited DefaultHandler(Message);
end;
{ @end $54121C }

{ @routine $541234 TOSWSpaceText2D_Create }
constructor TOSWSpaceText2D.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FScreenSpace := True;
end;
{ @end $541234 }

{ @routine $541270 TOSWSpaceText2D_ATextRender2D }
procedure TOSWSpaceText2D.ATextRender2D(var RCI: TRenderContextInfo; const Text: AnsiString;
  const Position: TVector);
begin
  if IsUnicode then WTextRender2D(RCI, Text, Position)
  else
  begin
    SetText(Text);
    glPushMatrix;
    glTranslatef(Position[0], Position[1], 0);
    inherited DoRender(RCI, True, False);
    glPopMatrix;
  end;
end;
{ @end $541270 }

{ @routine $541310 TOSWSpaceText2D_WTextRender2D }
procedure TOSWSpaceText2D.WTextRender2D(var RCI: TRenderContextInfo; const Text: WideString;
  const Position: TVector);
begin
  if IsUnicode then
  begin
    SetWideText(Text);
    glPushMatrix;
    glTranslatef(Position[0], Position[1], 0);
    inherited DoRender(RCI, True, False);
    glPopMatrix;
  end
  else ATextRender2D(RCI, Text, Position);
end;
{ @end $541310 }

// @unit-initialization $5413FC
initialization
  {$IFNDEF LINUX}
  vFontManagerMsgID := RegisterWindowMessage('Font Manager Message');
  {$ENDIF}
  Classes.RegisterClass(TOSWSpaceText);
// @unit-finalization $5413BC
finalization
  ReleaseFontManager;
end.
