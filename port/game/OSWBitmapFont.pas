unit OSWBitmapFont;
{$I oc3.inc}

{ Bitmap fonts with %tag(arg)% markup (style, color, href/h links) and the flat text scene object. Ported from this
  repository's decomp/ recovery (port/decl layout of TFontFamily / TFontFamilyMember) and the disassembly of the
  game binary (image base $400000): class layouts from the native VMTs/RTTI (TOSWCustomBitmapFont $54,
  TOSWFlatText $BC), every routine checked against its code.
  PORT: TODO not yet compile-checked (save point); see .local/port/handoff/q3.md. }

interface

uses Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWTexture, OSWScene, OSWVectorLists;

type
  TOSWCustomBitmapFont = class;

  TFontFamily = class(TObject)
  private
    FFont: TOSWUpdateAbleComponent;              { 04 TOSWCustomBitmapFont }
    FMembers: TPersistentObjectList;             { 08 }
  public
    constructor Create(AFont: TOSWUpdateAbleComponent);                  { 0x53C10C }
    destructor Destroy; override;                                         { 0x53C14C }
    procedure Sub_0053C180(Source: TFontFamily);                          { Assign }
    function Sub_0053C1F8(Index: Integer): TObject;                       { member at Index }
    function Sub_0053C20C: Integer;                                       { member count }
    function Sub_0053C214: TObject;                                       { adds a member }
    procedure Sub_0053C244;                                               { clears (Clean) }
  end;

  TFontFamilyMember = class(TObject)
  private
    FFontName: string;                           { 04 }
    FStyleName: string;                          { 08 }
    FFont: TOSWUpdateAbleComponent;              { 0C TOSWCustomBitmapFont }
  public
    property FontName: string read FFontName write FFontName;
    property StyleName: string read FStyleName write FStyleName;
    property Font: TOSWUpdateAbleComponent read FFont write FFont;
  end;

  TTexPoint = record
    S, T: Single;
  end;

  { one glyph of the font (36 bytes, dynamic array typeinfo 0x53AD40) }
  TBitmapFontGlyph = record
    Width: Integer;                              { 00 advance }
    TexA: TTexPoint;                             { 04 }
    TexB: TTexPoint;                             { 0C }
    QuadWidth: Integer;                          { 14 }
    QuadHeight: Integer;                         { 18 }
    OffsetX: Integer;                            { 1C }
    OffsetY: Integer;                            { 20 }
  end;
  PBitmapFontGlyph = ^TBitmapFontGlyph;
  TBitmapFontGlyphs = array of TBitmapFontGlyph;

  TBitmapFontCharEvent = procedure(Sender: TOSWCustomBitmapFont; Index: Integer; var Pos: TVector) of object;

  TOSWCustomBitmapFont = class(TOSWUpdateAbleComponent)
  private
    FMaterial: TOSWMaterial;                     { 30 }
    FHSpace: Integer;                            { 34 }
    FVSpace: Integer;                            { 38 }
    FUsers: TList;                               { 3C }
    FGlyphs: TBitmapFontGlyphs;                  { 40 }
    FGlyphCount: Integer;                        { 44 }
    FCharHeight: Integer;                        { 48 }
    FFamily: TFontFamily;                        { 4C }
    F50: AnsiString;                             { 50 (copied by Assign only) }
  public
    constructor Create(AOwner: TComponent); override;                     { 0x53C250 }
    destructor Destroy; override;                                         { 0x53C2D8 }
    procedure Assign(Source: TPersistent); override;                      { 0x53CF88 }
    procedure Sub_0053CF70(AObject: TObject); virtual;                    { slot $38 RegisterUser }
    procedure Sub_0053CF7C(AObject: TObject); virtual;                    { slot $3C UnRegisterUser }
    function Sub_0053C318(Index: Integer): Integer;
    procedure Sub_0053C32C(Index, Value: Integer);
    function Sub_0053C340(Index: Integer): Integer;
    procedure Sub_0053C354(Index, Value: Integer);
    function Sub_0053C368(const S: AnsiString; ParseTags: Boolean): Integer;
    procedure Sub_0053C558(const S: AnsiString; var W, H: Integer; ParseTags: Boolean);
    function Sub_0053C774(const S: AnsiString; I: Integer; Alignment: Byte; ParseTags: Boolean): Integer;
    function Sub_0053C850(const S: AnsiString; Layout: Byte; ParseTags: Boolean): Integer;
    procedure Sub_0053C8E0(const S: AnsiString; Len: Integer; var X, Y, FontIndex: Integer; var Color: TVector;
      ParseTags: Boolean; const DefColor, C1, C2, C3, C4: TVector; Alignment, Layout: Byte);
    procedure Sub_0053CBAC(const S: AnsiString; MaxW: Integer; ParseTags: Boolean; var Res: AnsiString);
    procedure Sub_0053CF08(N: Integer);
    function Sub_0053CF38(Index: Integer): PBitmapFontGlyph;
    procedure Sub_0053CF50(Value: Integer);
    procedure Sub_0053CF60(Value: Integer);
    procedure Sub_0053CFF8(Index: Integer; var S: AnsiString);
    procedure Sub_0053D040(Index: Integer; var S: AnsiString);
    function Sub_0053D098(const Style: AnsiString): TOSWCustomBitmapFont;
    function Sub_0053D0F0(const Style: AnsiString): Integer;
    procedure Sub_0053D13C(const Style: AnsiString; var S: AnsiString);
    procedure Sub_0053D1A0(const Style: AnsiString; var Index: Integer; var Font: TOSWCustomBitmapFont);
    procedure Sub_0053D3B8(var rci: TRenderContextInfo; const Text: AnsiString; Alignment, Layout: Byte;
      const Color: TVector; ParseTags: Boolean; const C1, C2, C3, C4: TVector; Position: PVector;
      OnChar: TBitmapFontCharEvent); overload;
    procedure Sub_0053D3B8(var rci: TRenderContextInfo; const Text: AnsiString; Alignment, Layout: Byte;
      const Color: TVector; ParseTags: Boolean; const C1, C2, C3, C4: TVector; const Position: TVector;
      A, B: Single); overload;
    procedure Sub_0053D8D8(C: Byte; var R1, R2: TTexPoint);
    procedure Sub_0053D928;
    property Material: TOSWMaterial read FMaterial;
    property HSpace: Integer read FHSpace write Sub_0053CF50 default 1;
    property VSpace: Integer read FVSpace write Sub_0053CF60 default 1;
    property GlyphCount: Integer read FGlyphCount write Sub_0053CF08;
    property CharHeight: Integer read FCharHeight write FCharHeight;
    property Family: TFontFamily read FFamily;
    property Glyphs: TBitmapFontGlyphs read FGlyphs;
  end;

  TOSWBitmapFont = class(TOSWCustomBitmapFont)
  public
    constructor Create(AOwner: TComponent); override;
    procedure Assign(Source: TPersistent); override;
  published
    property HSpace;
    property VSpace;
  end;

  TOSWTextLayout = (tlTop, tlCenter, tlBottom);
  TOSWFlatTextOption = (ftoTwoSided);
  TOSWFlatTextOptions = set of TOSWFlatTextOption;

  TOSWFlatText = class(TOSWImmaterialSceneObject)
  private
    FBitmapFont: TOSWCustomBitmapFont;           { A8 }
    FText: AnsiString;                           { AC }
    FAlignment: TAlignment;                      { B0 }
    FLayout: TOSWTextLayout;                     { B1 }
    FModulateColor: TOSWColor;                   { B4 }
    FOptions: TOSWFlatTextOptions;               { B8 }
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override;
    procedure SetBitmapFont(Value: TOSWCustomBitmapFont);
    procedure SetText(const Value: AnsiString);
    procedure SetAlignment(Value: TAlignment);
    procedure SetLayout(Value: TOSWTextLayout);
    procedure SetModulateColor(Value: TOSWColor);
    procedure SetOptions(Value: TOSWFlatTextOptions);
  published
    property BitmapFont: TOSWCustomBitmapFont read FBitmapFont write SetBitmapFont;
    property Text: AnsiString read FText write SetText;
    property Alignment: TAlignment read FAlignment write SetAlignment;
    property Layout: TOSWTextLayout read FLayout write SetLayout;
    property ModulateColor: TOSWColor read FModulateColor write SetModulateColor;
    property Options: TOSWFlatTextOptions read FOptions write SetOptions;
  end;

function Sub_0053B2C0: AnsiString;  procedure Sub_0053B2D4(const V: AnsiString);
function Sub_0053B2E8: AnsiString;  procedure Sub_0053B2FC(const V: AnsiString);
function Sub_0053B310: AnsiString;  procedure Sub_0053B324(const V: AnsiString);
function Sub_0053B338: AnsiString;  procedure Sub_0053B34C(const V: AnsiString);
function Sub_0053B360: AnsiString;  procedure Sub_0053B374(const V: AnsiString);
function Sub_0053B388: AnsiString;  procedure Sub_0053B39C(const V: AnsiString);
function Sub_0053B3B0: AnsiString;  procedure Sub_0053B3C4(const V: AnsiString);
function Sub_0053B3D8: AnsiString;  procedure Sub_0053B3EC(const V: AnsiString);
function Sub_0053B400: AnsiString;  procedure Sub_0053B414(const V: AnsiString);
function Sub_0053B428: AnsiString;  procedure Sub_0053B43C(const V: AnsiString);
function Sub_0053B450: AnsiString;  procedure Sub_0053B464(const V: AnsiString);
function Sub_0053B478(const S: AnsiString; Len: Integer): Integer;
procedure Sub_0053B524(const S: AnsiString; Len: Integer; Font: TOSWCustomBitmapFont; ParseTags: Boolean;
  const DefColor, C1, C2, C3, C4: TVector; Alignment, Layout: Byte; var X, Y, FontIndex: Integer;
  var Color: TVector);
function Sub_0053B598(const S: AnsiString): Integer;
function Sub_0053B674(const S: AnsiString; Index: Integer; var Code: Integer; var S1, S2: AnsiString): Boolean;
function Sub_0053B7D8(const S: AnsiString; Index: Integer; Font: TOSWCustomBitmapFont;
  const DefColor, C1, C2, C3, C4: TVector; Alignment, Layout: Byte; var Code: Integer; var S1, S2: AnsiString;
  var X, Y, FontIndex: Integer; var Color: TVector): Boolean;
function Sub_0053B874(const Text: AnsiString; Index: Integer; var Name: AnsiString; var P1, P2: Integer;
  var Value: AnsiString): Boolean;
function Sub_0053BA0C(const Text: AnsiString; Index: Integer; Font: TOSWCustomBitmapFont;
  const DefColor, C1, C2, C3, C4: TVector; Alignment, Layout: Byte; var Name: AnsiString; var P1, P2: Integer;
  var Value: AnsiString; var X, Y, FontIndex: Integer; var Color: TVector): Boolean;
function Sub_0053BAAC(const S, Name: AnsiString): Integer;
function Sub_0053BBA4(const S: AnsiString; var A, B, C: Integer; var Res: AnsiString): Integer;
function Sub_0053BD54(const S: AnsiString): Integer;
function Sub_0053BD60(const S: AnsiString): Integer;
function Sub_0053BD6C(const A, B: AnsiString): AnsiString;
function Sub_0053BECC(const S: AnsiString; const Def, C1, C2, C3, C4, Cur: TVector): TVector;
procedure Sub_0053C0B0(const Cur: TVector; out Res: TVector);
procedure Sub_0053C0E0(const Cur: TVector; out Res: TVector);

var
  G00903000: AnsiString;   { 'style' }
  G00903004: AnsiString;   { 'color' }
  G00903008: AnsiString;   { 'href' }
  G0090300C: AnsiString;   { 'h' }
  G00903010: AnsiString;   { 'attention' }
  G00903014: AnsiString;   { 'info' }
  G00903018: AnsiString;   { 'extrainfo' }
  G0090301C: AnsiString;   { 'warning' }
  G00903020: AnsiString;   { 'default' }
  G00903024: AnsiString;   { 'ignore' }
  G00903028: AnsiString;   { 'restore' }
  G0090302C: TVectorList;  { colour stack of ignore/restore }

implementation

uses Windows, OSWOpenGL, OSWGeometry, OSWRegExpr, OSWState, OSWUtils;

const
  cTagExpr = '%([\w]*?)\((.*?)\)%';
  cColorWhite: TVector = (1, 1, 1, 1);   { OSWTexture 0x8F590C }

type
  TUpdateAbleAccess = class(TOSWUpdateAbleComponent);

function LocalCharLength(const S: AnsiString; Index: Integer): Integer;
begin
  Result := Integer(PtrUInt(CharNextA(@S[Index])) - PtrUInt(@S[Index]));
  if Result < 1 then
    Result := 1;
end;

function Sub_0053B2C0: AnsiString; begin Result := G00903000; end;
procedure Sub_0053B2D4(const V: AnsiString); begin G00903000 := V; end;
function Sub_0053B2E8: AnsiString; begin Result := G00903004; end;
procedure Sub_0053B2FC(const V: AnsiString); begin G00903004 := V; end;
function Sub_0053B310: AnsiString; begin Result := G00903008; end;
procedure Sub_0053B324(const V: AnsiString); begin G00903008 := V; end;
function Sub_0053B338: AnsiString; begin Result := G0090300C; end;
procedure Sub_0053B34C(const V: AnsiString); begin G0090300C := V; end;
function Sub_0053B360: AnsiString; begin Result := G00903010; end;
procedure Sub_0053B374(const V: AnsiString); begin G00903010 := V; end;
function Sub_0053B388: AnsiString; begin Result := G00903014; end;
procedure Sub_0053B39C(const V: AnsiString); begin G00903014 := V; end;
function Sub_0053B3B0: AnsiString; begin Result := G00903018; end;
procedure Sub_0053B3C4(const V: AnsiString); begin G00903018 := V; end;
function Sub_0053B3D8: AnsiString; begin Result := G0090301C; end;
procedure Sub_0053B3EC(const V: AnsiString); begin G0090301C := V; end;
function Sub_0053B400: AnsiString; begin Result := G00903020; end;
procedure Sub_0053B414(const V: AnsiString); begin G00903020 := V; end;
function Sub_0053B428: AnsiString; begin Result := G00903024; end;
procedure Sub_0053B43C(const V: AnsiString); begin G00903024 := V; end;
function Sub_0053B450: AnsiString; begin Result := G00903028; end;
procedure Sub_0053B464(const V: AnsiString); begin G00903028 := V; end;

function Sub_0053B478(const S: AnsiString; Len: Integer): Integer;
var
  RE: TRegExpr;
  I: Integer;
begin
  Result := 0;
  RE := TRegExpr.Create;
  RE.Expression := cTagExpr;
  RE.InputString := S;
  I := 1;
  if (Pointer(S) <> nil) and (I <= Len) then
    repeat
      if (S[I] = '%') and RE.ExecPos(I) and (RE.MatchPos[0] = I) then
        I := I + RE.MatchLen[0];
      Inc(I);
      Inc(Result);
    until I > Len;
  RE.Free;
end;

procedure Sub_0053B524(const S: AnsiString; Len: Integer; Font: TOSWCustomBitmapFont; ParseTags: Boolean;
  const DefColor, C1, C2, C3, C4: TVector; Alignment, Layout: Byte; var X, Y, FontIndex: Integer;
  var Color: TVector);
begin
  if Font <> nil then
    Font.Sub_0053C8E0(S, Len, X, Y, FontIndex, Color, ParseTags, DefColor, C1, C2, C3, C4, Alignment, Layout)
  else
  begin
    X := 0;
    Y := 0;
    FontIndex := -1;
    Color := DefColor;
  end;
end;

function Sub_0053B598(const S: AnsiString): Integer;
var
  RE: TRegExpr;
begin
  Result := 0;
  RE := TRegExpr.Create;
  RE.Expression := '%' + G00903008 + '\((.*?)\)%(.*?)%' + G0090300C + '\((.*?)\)%';
  if RE.Exec(S) then
    repeat
      Inc(Result);
    until not RE.ExecNext;
  RE.Free;
end;

function Sub_0053B674(const S: AnsiString; Index: Integer; var Code: Integer; var S1, S2: AnsiString): Boolean;
var
  I: Integer;
  RE: TRegExpr;
begin
  Result := False;
  I := 0;
  Code := 0;
  S1 := '';
  S2 := '';
  RE := TRegExpr.Create;
  RE.Expression := '%' + G00903008 + '\((.*?)\)%(.*?)%' + G0090300C + '\((.*?)\)%';
  if RE.Exec(S) then
    repeat
      if Index = I then
      begin
        Code := RE.MatchPos[2];
        S1 := RE.Match[1];
        S2 := RE.Match[2];
        Result := True;
        Break;
      end;
      Inc(I);
    until not RE.ExecNext;
  RE.Free;
end;

function Sub_0053B7D8(const S: AnsiString; Index: Integer; Font: TOSWCustomBitmapFont;
  const DefColor, C1, C2, C3, C4: TVector; Alignment, Layout: Byte; var Code: Integer; var S1, S2: AnsiString;
  var X, Y, FontIndex: Integer; var Color: TVector): Boolean;
begin
  Result := Sub_0053B674(S, Index, Code, S1, S2);
  if Result and (Font <> nil) then
    Font.Sub_0053C8E0(S, Code, X, Y, FontIndex, Color, True, DefColor, C1, C2, C3, C4, Alignment, Layout)
  else
  begin
    X := 0;
    Y := 0;
    FontIndex := -1;
    Color := DefColor;
  end;
end;

function Sub_0053B874(const Text: AnsiString; Index: Integer; var Name: AnsiString; var P1, P2: Integer;
  var Value: AnsiString): Boolean;
var
  I: Integer;
  RE: TRegExpr;
begin
  Result := False;
  I := 0;
  P1 := 0;
  P2 := 0;
  Value := '';
  RE := TRegExpr.Create;
  if Name = '' then
    RE.Expression := cTagExpr
  else
    RE.Expression := '%' + Name + '\((.*?)\)%';
  if RE.Exec(Text) then
    repeat
      if I = Index then
      begin
        P1 := RE.MatchPos[0];
        P2 := RE.MatchLen[0];
        if Name = '' then
        begin
          Name := RE.Match[1];
          Value := RE.Match[2];
        end
        else
          Value := RE.Match[1];
        Result := True;
        Break;
      end;
      Inc(I);
    until not RE.ExecNext;
  RE.Free;
end;

function Sub_0053BA0C(const Text: AnsiString; Index: Integer; Font: TOSWCustomBitmapFont;
  const DefColor, C1, C2, C3, C4: TVector; Alignment, Layout: Byte; var Name: AnsiString; var P1, P2: Integer;
  var Value: AnsiString; var X, Y, FontIndex: Integer; var Color: TVector): Boolean;
begin
  Result := Sub_0053B874(Text, Index, Name, P1, P2, Value);
  if Result and (Font <> nil) then
    Font.Sub_0053C8E0(Text, P1, X, Y, FontIndex, Color, True, DefColor, C1, C2, C3, C4, Alignment, Layout)
  else
  begin
    X := 0;
    Y := 0;
    FontIndex := -1;
    Color := DefColor;
  end;
end;

function Sub_0053BAAC(const S, Name: AnsiString): Integer;
var
  RE: TRegExpr;
begin
  Result := 0;
  RE := TRegExpr.Create;
  if Name = '' then
    RE.Expression := cTagExpr
  else
    RE.Expression := '%' + Name + '\((.*?)\)%';
  if RE.Exec(S) then
    repeat
      Inc(Result);
    until not RE.ExecNext;
  RE.Free;
end;

function Sub_0053BBA4(const S: AnsiString; var A, B, C: Integer; var Res: AnsiString): Integer;
var
  P: Integer;
  RE: TRegExpr;
begin
  P := 1;
  Res := '';
  A := 0;
  B := 0;
  C := 0;
  Result := 0;
  RE := TRegExpr.Create;
  RE.Expression := cTagExpr;
  if RE.Exec(S) then
    repeat
      Res := Res + Copy(S, P, RE.MatchPos[0] - P);
      if SameText(G00903004, RE.Match[1]) then
        Inc(A)
      else if SameText(G00903000, RE.Match[1]) then
        Inc(B)
      else if SameText(G00903008, RE.Match[1]) then
        Inc(C);
      Inc(Result);
      P := RE.MatchPos[0] + RE.MatchLen[0];
    until not RE.ExecNext;
  Res := Res + Copy(S, P, MaxInt);
  RE.Free;
end;

function Sub_0053BD54(const S: AnsiString): Integer;
begin
  Result := Sub_0053BAAC(S, G00903000);
end;

function Sub_0053BD60(const S: AnsiString): Integer;
begin
  Result := Sub_0053BAAC(S, G00903004);
end;

function Sub_0053BD6C(const A, B: AnsiString): AnsiString;
var
  RE: TRegExpr;
  I: Integer;
begin
  Result := '';
  RE := TRegExpr.Create;
  if B = '' then
    RE.Expression := cTagExpr
  else
    RE.Expression := '%' + B + '\((.*?)\)%';
  I := 1;
  if RE.Exec(A) then
    repeat
      Result := Result + Copy(A, I, RE.MatchPos[0] - I);
      I := RE.MatchPos[0] + RE.MatchLen[0];
    until not RE.ExecNext;
  Result := Result + Copy(A, I, MaxInt);
  RE.Free;
end;

function Sub_0053BECC(const S: AnsiString; const Def, C1, C2, C3, C4, Cur: TVector): TVector;
begin
  if LowerCase(Trim(S)) = LowerCase(G00903010) then
    Result := C1
  else if LowerCase(Trim(S)) = LowerCase(G00903014) then
    Result := C2
  else if LowerCase(Trim(S)) = LowerCase(G00903018) then
    Result := C3
  else if LowerCase(Trim(S)) = LowerCase(G0090301C) then
    Result := C4
  else if LowerCase(Trim(S)) = LowerCase(G00903024) then
    Sub_0053C0B0(Cur, Result)
  else if LowerCase(Trim(S)) = LowerCase(G00903028) then
    Sub_0053C0E0(Cur, Result)
  else
    Result := OSWUtils.Sub_0089ACB0(S, Def);
end;

procedure Sub_0053C0B0(const Cur: TVector; out Res: TVector);
begin
  G0090302C.Sub_004AA264(Cur);
  OSWGeometry.Sub_004A21E8(Res, 1, 1, 1, Cur[3]);
end;

procedure Sub_0053C0E0(const Cur: TVector; out Res: TVector);
begin
  if G0090302C.Count > 0 then
    Res := G0090302C.Sub_004AA26C
  else
    Res := Cur;
end;

{ TFontFamily }

constructor TFontFamily.Create(AFont: TOSWUpdateAbleComponent);
begin
  FFont := AFont;
  FMembers := TPersistentObjectList.Create;
end;

destructor TFontFamily.Destroy;
begin
  Sub_0053C244;
  FMembers.Free;
  inherited Destroy;
end;

procedure TFontFamily.Sub_0053C180(Source: TFontFamily);
var
  I, N: Integer;
  M: TFontFamilyMember;
begin
  if Source = nil then
    Exit;
  Sub_0053C244;
  N := Source.Sub_0053C20C;
  for I := 0 to N - 1 do
  begin
    M := TFontFamilyMember(Sub_0053C214);
    M.FFontName := TFontFamilyMember(Source.FMembers.Sub_0089DF30(I)).FFontName;
    M.FStyleName := TFontFamilyMember(Source.FMembers.Sub_0089DF30(I)).FStyleName;
    M.FFont := TFontFamilyMember(Source.FMembers.Sub_0089DF30(I)).FFont;
  end;
end;

function TFontFamily.Sub_0053C1F8(Index: Integer): TObject;
begin
  Result := FMembers.Sub_0089DF30(Index);
end;

function TFontFamily.Sub_0053C20C: Integer;
begin
  Result := FMembers.Count;
end;

function TFontFamily.Sub_0053C214: TObject;
var
  M: TFontFamilyMember;
begin
  M := TFontFamilyMember.Create;
  M.FStyleName := '';
  M.FFont := FFont;
  FMembers.Sub_0089DD90(M);
  Result := M;
end;

procedure TFontFamily.Sub_0053C244;
begin
  FMembers.Clean;
end;

{ TOSWCustomBitmapFont }

constructor TOSWCustomBitmapFont.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FMaterial := TOSWMaterial.Create(nil);
  FHSpace := 1;
  FVSpace := 1;
  FUsers := TList.Create;
  Sub_0053CF08(256);
  FFamily := TFontFamily.Create(Self);
  F50 := '';
end;

{ 0x53C2D8: inherited destructor first, then the owned objects (game order) }
destructor TOSWCustomBitmapFont.Destroy;
begin
  inherited Destroy;
  FMaterial.Free;
  FUsers.Free;
  FFamily.Free;
end;

procedure TOSWCustomBitmapFont.Assign(Source: TPersistent);
var
  Src: TOSWCustomBitmapFont;
begin
  if Source is TOSWCustomBitmapFont then
  begin
    Src := TOSWCustomBitmapFont(Source);
    FHSpace := Src.FHSpace;
    FVSpace := Src.FVSpace;
    FGlyphCount := Src.FGlyphCount;
    FGlyphs := Copy(Src.FGlyphs, 0, FGlyphCount);
    FCharHeight := Src.FCharHeight;
    FFamily.Sub_0053C180(Src.FFamily);
    F50 := Src.F50;
  end
  else
    inherited Assign(Source);
end;

procedure TOSWCustomBitmapFont.Sub_0053CF70(AObject: TObject);
begin
  FUsers.Add(AObject);
end;

procedure TOSWCustomBitmapFont.Sub_0053CF7C(AObject: TObject);
begin
  FUsers.Remove(AObject);
end;

{ no lower bound check, as in the game }
function TOSWCustomBitmapFont.Sub_0053C318(Index: Integer): Integer;
begin
  if Index < FGlyphCount then
    Result := FGlyphs[Index].OffsetX
  else
    Result := 0;
end;

procedure TOSWCustomBitmapFont.Sub_0053C32C(Index, Value: Integer);
begin
  if (Index >= 0) and (Index < FGlyphCount) then
    FGlyphs[Index].OffsetX := Value;
end;

function TOSWCustomBitmapFont.Sub_0053C340(Index: Integer): Integer;
begin
  if Index < FGlyphCount then
    Result := FGlyphs[Index].Width
  else
    Result := 0;
end;

procedure TOSWCustomBitmapFont.Sub_0053C354(Index, Value: Integer);
begin
  if (Index >= 0) and (Index < FGlyphCount) then
    FGlyphs[Index].Width := Value;
end;

function TOSWCustomBitmapFont.Sub_0053C368(const S: AnsiString; ParseTags: Boolean): Integer;
var
  RE: TRegExpr;
  I, Len: Integer;
  Font: TOSWCustomBitmapFont;
  C: AnsiChar;
begin
  RE := nil;
  if ParseTags then
  begin
    RE := TRegExpr.Create;
    RE.Expression := cTagExpr;
    RE.InputString := S;
  end;
  I := 1;
  Result := 0;
  Font := Self;
  Len := Length(S);
  while I <= Len do
  begin
    if ParseTags and (S[I] = '%') and RE.ExecPos(I) and (I = RE.MatchPos[0]) then
    begin
      if SameText(G00903000, RE.Match[1]) then
        Font := Sub_0053D098(RE.Match[2]);
      I := RE.MatchPos[0] + RE.MatchLen[0];
      Continue;
    end;
    C := S[I];
    if C < ' ' then
    begin
      if C = #13 then
        Break;
      if C = #9 then
      begin
        if Font.Sub_0053C340(9) > 0 then
          Result := Font.Sub_0053C340(9) + Result + Font.FHSpace
        else if Font.Sub_0053C340(32) > 0 then
          Result := Font.Sub_0053C340(32) + Result + Font.FHSpace;
      end;
      Inc(I);
      Continue;
    end;
    if Font.Sub_0053C340(Ord(S[I])) > 0 then
      Result := Font.Sub_0053C340(Ord(S[I])) + Result + Font.FHSpace;
    Inc(I);
  end;
  if ParseTags then
    RE.Free;
end;

procedure TOSWCustomBitmapFont.Sub_0053C558(const S: AnsiString; var W, H: Integer; ParseTags: Boolean);
var
  L, MaxW, I, R: Integer;
  F: TOSWCustomBitmapFont;
  RE: TRegExpr;
  C: AnsiChar;
begin
  W := 0;
  H := 0;
  if S <> '' then
  begin
    RE := nil;
    if ParseTags then
    begin
      RE := TRegExpr.Create;
      RE.Expression := cTagExpr;
      RE.InputString := S;
    end;
    I := 1;
    MaxW := 0;
    F := Self;
    L := Length(S);
    H := F.FCharHeight;
    while I <= L do
    begin
      if ParseTags and (S[I] = '%') and RE.ExecPos(I) and (I = RE.MatchPos[0]) then
      begin
        if SameText(G00903000, RE.Match[1]) then
          F := Sub_0053D098(RE.Match[2]);
        I := RE.MatchPos[0] + RE.MatchLen[0];
      end
      else
      begin
        C := S[I];
        if C = #13 then
        begin
          if W > MaxW then
            MaxW := W;
          W := 0;
          R := 0;
          H := H + F.FCharHeight + F.FVSpace;
        end
        else if C = #9 then
        begin
          if F.Sub_0053C340(9) <= 0 then
            R := F.Sub_0053C340(32)
          else
            R := F.Sub_0053C340(9);
        end
        else if C < ' ' then
          R := 0
        else
          R := F.Sub_0053C340(Ord(C));
        if R > 0 then
          W := R + W + F.FHSpace;
        Inc(I);
      end;
    end;
    if W < MaxW then
      W := MaxW;
    if ParseTags then
      RE.Free;
  end;
end;

function TOSWCustomBitmapFont.Sub_0053C774(const S: AnsiString; I: Integer; Alignment: Byte;
  ParseTags: Boolean): Integer;
var
  N, Len: Integer;
begin
  N := 0;
  Len := Length(S);
  while (I <= Len) and (S[I] <> #13) do
  begin
    Inc(I);
    Inc(N);
  end;
  case Alignment of
    0: Result := 0;
    1: Result := Sub_0053C368(Copy(S, I - N, N), ParseTags);
  else
    Result := OSWGeometry.Sub_004A6A5C(Sub_0053C368(Copy(S, I - N, N), ParseTags) * 0.5);
  end;
end;

function TOSWCustomBitmapFont.Sub_0053C850(const S: AnsiString; Layout: Byte; ParseTags: Boolean): Integer;
var
  N, I: Integer;
begin
  N := 1;
  for I := 1 to Length(S) do
    if S[I] = #13 then
      Inc(N);
  case Layout of
    0: Result := 0;
    2: Result := (FCharHeight + FVSpace) * N - FVSpace;
  else
    Result := OSWGeometry.Sub_004A6A5C(((FCharHeight + FVSpace) * N - FVSpace) * 0.5);
  end;
end;

procedure TOSWCustomBitmapFont.Sub_0053C8E0(const S: AnsiString; Len: Integer; var X, Y, FontIndex: Integer;
  var Color: TVector; ParseTags: Boolean; const DefColor, C1, C2, C3, C4: TVector; Alignment, Layout: Byte);
var
  Cur: TOSWCustomBitmapFont;
  RE: TRegExpr;
  I, Last, W: Integer;
  Ch: AnsiChar;
begin
  Cur := Self;
  FontIndex := -1;
  Color := DefColor;
  X := Sub_0053C774(S, 1, Alignment, ParseTags);
  Y := Sub_0053C850(S, Layout, ParseTags);
  if S <> '' then
  begin
    RE := nil;
    if ParseTags then
    begin
      RE := TRegExpr.Create;
      RE.Expression := cTagExpr;
      RE.InputString := S;
    end;
    I := 1;
    if Length(S) >= Len then
      Last := Len
    else
      Last := Length(S);
    while I <= Last do
    begin
      if ParseTags and (S[I] = '%') and RE.ExecPos(I) and (I = RE.MatchPos[0]) then
      begin
        if SameText(G00903000, RE.Match[1]) then
          Sub_0053D1A0(RE.Match[2], FontIndex, Cur);
        if SameText(G00903004, RE.Match[1]) then
          Color := Sub_0053BECC(RE.Match[2], DefColor, C1, C2, C3, C4, Color);
        I := RE.MatchPos[0] + RE.MatchLen[0];
      end
      else
      begin
        Ch := S[I];
        if Ch = #13 then
        begin
          X := Cur.Sub_0053C774(S, I + 1, Alignment, ParseTags);
          W := 0;
          Y := Y - (Cur.FCharHeight + Cur.FVSpace);
        end
        else if Ch = #9 then
        begin
          if Cur.Sub_0053C340(9) <= 0 then
            W := Cur.Sub_0053C340(32)
          else
            W := Cur.Sub_0053C340(9);
        end
        else if Ch < ' ' then
          W := 0
        else
          W := Cur.Sub_0053C340(Ord(Ch));
        if W > 0 then
          X := W + X + Cur.FHSpace;
        Inc(I);
      end;
    end;
    if ParseTags then
      RE.Free;
  end;
end;

procedure TOSWCustomBitmapFont.Sub_0053CBAC(const S: AnsiString; MaxW: Integer; ParseTags: Boolean;
  var Res: AnsiString);
const
  Delims: set of AnsiChar = [#9, ' '];
var
  Font: TOSWCustomBitmapFont;
  RE: TRegExpr;
  Sep: AnsiString;
  I, W, Start, LastBreak, Len, SepLen, CW: Integer;
  Found: Boolean;
  C: AnsiChar;
begin
  RE := nil;
  if ParseTags then
  begin
    RE := TRegExpr.Create;
    RE.Expression := cTagExpr;
    RE.InputString := S;
  end;
  Font := Self;
  Res := '';
  Sep := #13#10;
  I := 1;
  W := 0;
  Start := 1;
  LastBreak := 0;
  Found := False;
  Len := Length(S);
  SepLen := Length(Sep);
  while I <= Len do
  begin
    C := S[I];
    if ParseTags and (C = '%') and RE.ExecPos(I) and (I = RE.MatchPos[0]) then
    begin
      I := RE.MatchPos[0] + RE.MatchLen[0];
      if SameText(G00903000, RE.Match[1]) then
        Font := Sub_0053D098(RE.Match[2]);
      Continue;
    end;
    if C = #9 then
    begin
      if Font.Sub_0053C340(9) <= 0 then
        CW := Font.Sub_0053C340(32)
      else
        CW := Font.Sub_0053C340(9);
    end
    else if C < ' ' then
      CW := 0
    else
      CW := Font.Sub_0053C340(Ord(C));
    if CW > 0 then
      W := CW + W + Font.FHSpace;
    if C in LeadBytes then
      Inc(I, LocalCharLength(S, I) - 1)
    else
    begin
      if C = Sep[1] then
      begin
        Found := StrLComp(PAnsiChar(Sep), @PAnsiChar(Pointer(S))[I - 1], SepLen) = 0;
        if Found then
        begin
          Inc(I, SepLen - 1);
          LastBreak := I;
        end;
      end;
      if not Found and (C in Delims) then
        LastBreak := I;
    end;
    Inc(I);
    if Found or ((W > MaxW) and (LastBreak > Start)) then
    begin
      W := 0;
      if Found then
        Res := Res + Copy(S, Start, LastBreak - Start + 1)
      else
        Res := Res + Copy(S, Start, LastBreak - Start);
      if (Start <= Len) and not Found then
        Res := Res + Sep;
      Inc(LastBreak);
      Start := LastBreak;
      I := Start;
      Found := False;
    end;
  end;
  Res := Res + Copy(S, Start, MaxInt);
  if ParseTags then
    RE.Free;
end;

procedure TOSWCustomBitmapFont.Sub_0053CF08(N: Integer);
begin
  if N < 0 then
    FGlyphCount := 0
  else
    FGlyphCount := N;
  SetLength(FGlyphs, FGlyphCount);
end;

function TOSWCustomBitmapFont.Sub_0053CF38(Index: Integer): PBitmapFontGlyph;
begin
  if (Index >= 0) and (Index < FGlyphCount) then
    Result := @FGlyphs[Index]
  else
    Result := nil;
end;

procedure TOSWCustomBitmapFont.Sub_0053CF50(Value: Integer);
begin
  if Value > 0 then FHSpace := Value else FHSpace := 0;
end;

procedure TOSWCustomBitmapFont.Sub_0053CF60(Value: Integer);
begin
  if Value > 0 then FVSpace := Value else FVSpace := 0;
end;

procedure TOSWCustomBitmapFont.Sub_0053CFF8(Index: Integer; var S: AnsiString);
begin
  if (FFamily <> nil) and (Index >= 0) and (Index < FFamily.Sub_0053C20C) then
    S := TFontFamilyMember(FFamily.Sub_0053C1F8(Index)).FFontName
  else
    S := Name;
end;

procedure TOSWCustomBitmapFont.Sub_0053D040(Index: Integer; var S: AnsiString);
begin
  if (FFamily <> nil) and (Index >= 0) and (Index < FFamily.Sub_0053C20C) then
    S := TFontFamilyMember(FFamily.Sub_0053C1F8(Index)).FStyleName
  else
    S := 'default';
end;

function TOSWCustomBitmapFont.Sub_0053D098(const Style: AnsiString): TOSWCustomBitmapFont;
var
  I, N: Integer;
begin
  Result := Self;
  N := FFamily.Sub_0053C20C;
  for I := 0 to N - 1 do
    if SameText(Style, TFontFamilyMember(FFamily.Sub_0053C1F8(I)).FStyleName) then
    begin
      Result := TOSWCustomBitmapFont(TFontFamilyMember(FFamily.Sub_0053C1F8(I)).FFont);
      Break;
    end;
end;

function TOSWCustomBitmapFont.Sub_0053D0F0(const Style: AnsiString): Integer;
var
  I, N: Integer;
begin
  Result := -1;
  N := FFamily.Sub_0053C20C;
  for I := 0 to N - 1 do
    if SameText(Style, TFontFamilyMember(FFamily.Sub_0053C1F8(I)).FStyleName) then
    begin
      Result := I;
      Break;
    end;
end;

procedure TOSWCustomBitmapFont.Sub_0053D13C(const Style: AnsiString; var S: AnsiString);
var
  I, N: Integer;
begin
  S := Name;
  N := FFamily.Sub_0053C20C;
  for I := 0 to N - 1 do
    if SameText(Style, TFontFamilyMember(FFamily.Sub_0053C1F8(I)).FStyleName) then
    begin
      S := TFontFamilyMember(FFamily.Sub_0053C1F8(I)).FFontName;
      Break;
    end;
end;

procedure TOSWCustomBitmapFont.Sub_0053D1A0(const Style: AnsiString; var Index: Integer;
  var Font: TOSWCustomBitmapFont);
var
  I, N: Integer;
begin
  Index := -1;
  Font := Self;
  N := FFamily.Sub_0053C20C;
  for I := 0 to N - 1 do
    if SameText(Style, TFontFamilyMember(FFamily.Sub_0053C1F8(I)).FStyleName) then
    begin
      Index := I;
      Font := TOSWCustomBitmapFont(TFontFamilyMember(FFamily.Sub_0053C1F8(I)).FFont);
      Break;
    end;
end;

{ 0x53D3B8 render; nested 0x53D210 / 0x53D314 }
procedure TOSWCustomBitmapFont.Sub_0053D3B8(var rci: TRenderContextInfo; const Text: AnsiString;
  Alignment, Layout: Byte; const Color: TVector; ParseTags: Boolean; const C1, C2, C3, C4: TVector;
  Position: PVector; OnChar: TBitmapFontCharEvent);
var
  CurFont, NF: TOSWCustomBitmapFont;
  CurColor, Tmp, Pos, A, B: TVector;
  LineH, SpaceW: Single;
  R1, R2: TTexPoint;
  RE: TRegExpr;
  G: PBitmapFontGlyph;
  I, Len: Integer;
  Ch: AnsiChar;

  function Sub_0053D210(Index: Integer; Font: TOSWCustomBitmapFont): Single;
  var
    N: Integer;
  begin
    N := 0;
    while (Index <= Length(Text)) and (Text[Index] <> #13) do
    begin
      Inc(Index);
      Inc(N);
    end;
    case Alignment of
      0: Result := 0;
      1: Result := -Font.Sub_0053C368(Copy(Text, Index - N, N), ParseTags);
    else
      Result := OSWGeometry.Sub_004A6A5C(-Font.Sub_0053C368(Copy(Text, Index - N, N), ParseTags) * 0.5);
    end;
  end;

  function Sub_0053D314(Font: TOSWCustomBitmapFont): Single;
  var
    N, J: Integer;
  begin
    N := 1;
    for J := 1 to Length(Text) do
      if Text[J] = #13 then
        Inc(N);
    case Layout of
      0: Result := 0;
      2: Result := (Font.FCharHeight + Font.FVSpace) * N - Font.FVSpace;
    else
      Result := OSWGeometry.Sub_004A6A5C(((Font.FCharHeight + Font.FVSpace) * N - Font.FVSpace) * 0.5);
    end;
  end;

begin
  if Text = '' then
    Exit;
  RE := nil;
  CurFont := Self;
  CurColor := Color;
  if Position <> nil then
    OSWGeometry.Sub_004A22B4(Pos, Sub_0053D210(1, CurFont) + Position^[0], Sub_0053D314(CurFont) + Position^[1], 0)
  else
    OSWGeometry.Sub_004A22B4(Pos, Sub_0053D210(1, CurFont), Sub_0053D314(CurFont), 0);
  LineH := -(CurFont.FCharHeight + CurFont.FVSpace);
  SpaceW := CurFont.Sub_0053C340(32);
  if ParseTags then
  begin
    G0090302C.Sub_004A96C4;
    RE := TRegExpr.Create;
    RE.Expression := cTagExpr;
    RE.InputString := Text;
  end;
  CurFont.FMaterial.Sub_004EF810(rci);
  if not ParseTags then
    glColor4fv(@CurColor);
  glBegin(GL_QUADS);
  I := 1;
  Len := Length(Text);
  while I <= Len do
  begin
    Ch := Text[I];
    if ParseTags and (Text[I] = '%') and RE.ExecPos(I) and (I = RE.MatchPos[0]) then
    begin
      if SameText(G00903000, RE.Match[1]) then
      begin
        NF := Sub_0053D098(RE.Match[2]);
        if NF <> CurFont then
        begin
          glEnd;
          CurFont.FMaterial.Sub_004EFAFC(rci);
          CurFont := NF;
          LineH := -(CurFont.FCharHeight + CurFont.FVSpace);
          SpaceW := CurFont.Sub_0053C340(32);
          CurFont.FMaterial.Sub_004EF810(rci);
          glBegin(GL_QUADS);
        end;
      end
      else if SameText(G00903004, RE.Match[1]) then
      begin
        Tmp := Sub_0053BECC(RE.Match[2], Color, C1, C2, C3, C4, CurColor);
        CurColor := Tmp;
        CurColor[3] := Color[3];
      end;
      I := RE.MatchPos[0] + RE.MatchLen[0];
      Continue;
    end;
    G := CurFont.Sub_0053CF38(Ord(Ch));
    case Ord(Ch) of
      13:
        begin
          if Position <> nil then
            Pos[0] := Sub_0053D210(I + 1, CurFont) + Position^[0]
          else
            Pos[0] := Sub_0053D210(I + 1, CurFont);
          Pos[1] := Pos[1] + LineH;
        end;
      9, 32:
        begin
          Pos[0] := Pos[0] + SpaceW;
          if Assigned(OnChar) then
            OnChar(Self, I, Pos);
        end;
      0..8, 10..12, 14..31: ;
    else
      { PORT: as in the game the index is not advanced when the glyph is missing }
      if G = nil then
        Continue;
      A := Pos;
      A[0] := A[0] - G^.OffsetX;
      A[1] := A[1] - G^.OffsetY;
      B := A;
      B[0] := G^.QuadWidth + B[0];
      B[1] := B[1] - G^.QuadHeight;
      CurFont.Sub_0053D8D8(Ord(Ch), R1, R2);
      if ParseTags then glColor4fv(@CurColor);
      glTexCoord2fv(@R1);
      glVertex4fv(@A);
      if ParseTags then glColor4fv(@CurColor);
      glTexCoord2f(R1.S, R2.T);
      glVertex2f(A[0], B[1]);
      if ParseTags then glColor4fv(@CurColor);
      glTexCoord2fv(@R2);
      glVertex4fv(@B);
      if ParseTags then glColor4fv(@CurColor);
      glTexCoord2f(R2.S, R1.T);
      glVertex2f(B[0], A[1]);
      if G^.Width > 0 then
        Pos[0] := G^.Width + Pos[0] + FHSpace;
      if Assigned(OnChar) then
        OnChar(Self, I, Pos);
    end;
    Inc(I);
  end;
  glEnd;
  CurFont.FMaterial.Sub_004EFAFC(rci);
  if ParseTags then
    RE.Free;
end;

{ call form for callers passing the position by value and the event as two 32-bit words }
procedure TOSWCustomBitmapFont.Sub_0053D3B8(var rci: TRenderContextInfo; const Text: AnsiString;
  Alignment, Layout: Byte; const Color: TVector; ParseTags: Boolean; const C1, C2, C3, C4: TVector;
  const Position: TVector; A, B: Single);
var
  M: TMethod;
begin
  M.Code := Pointer(PtrUInt(PLongWord(@B)^));
  M.Data := Pointer(PtrUInt(PLongWord(@A)^));
  if M.Code = nil then
    Sub_0053D3B8(rci, Text, Alignment, Layout, Color, ParseTags, C1, C2, C3, C4, @Position, nil)
  else
    Sub_0053D3B8(rci, Text, Alignment, Layout, Color, ParseTags, C1, C2, C3, C4, @Position,
      TBitmapFontCharEvent(M));
end;

procedure TOSWCustomBitmapFont.Sub_0053D8D8(C: Byte; var R1, R2: TTexPoint);
begin
  if C < FGlyphCount then
  begin
    R1 := FGlyphs[C].TexA;
    R2 := FGlyphs[C].TexB;
  end
  else
  begin
    R1.S := 0;
    R1.T := 0;
    R2.S := 0;
    R2.T := 0;
  end;
end;

procedure TOSWCustomBitmapFont.Sub_0053D928;
var
  I: Integer;
begin
  for I := FUsers.Count - 1 downto 0 do
    TUpdateAbleAccess(FUsers[I]).Sub_00890854(Self);
end;

{ TOSWBitmapFont }

constructor TOSWBitmapFont.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

procedure TOSWBitmapFont.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  Sub_0053D928;
end;

{ TOSWFlatText }

constructor TOSWFlatText.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [TOSWObjectStyle(0), TOSWObjectStyle(3)];   { or 9 }
  FModulateColor := TOSWColor.Create(Self, cColorWhite, nil);
end;

destructor TOSWFlatText.Destroy;
begin
  FModulateColor.Free;
  SetBitmapFont(nil);
  inherited Destroy;
end;

{ the game calls TOSWCadenceAbleComponent.Notification directly }
procedure TOSWFlatText.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FBitmapFont) then
    SetBitmapFont(nil);
  inherited Notification(AComponent, Operation);
end;

procedure TOSWFlatText.SetBitmapFont(Value: TOSWCustomBitmapFont);
begin
  if Value <> FBitmapFont then
  begin
    if FBitmapFont <> nil then
      FBitmapFont.Sub_0053CF7C(Self);
    FBitmapFont := Value;
    if FBitmapFont <> nil then
    begin
      FBitmapFont.Sub_0053CF70(Self);
      FBitmapFont.FreeNotification(Self);
    end;
    Sub_004CB85C;
  end;
end;

procedure TOSWFlatText.SetText(const Value: AnsiString);
begin
  FText := Value;
  Sub_004CB85C;
end;

procedure TOSWFlatText.SetAlignment(Value: TAlignment);
begin
  FAlignment := Value;
  Sub_004CB85C;
end;

procedure TOSWFlatText.SetLayout(Value: TOSWTextLayout);
begin
  FLayout := Value;
  Sub_004CB85C;
end;

procedure TOSWFlatText.SetModulateColor(Value: TOSWColor);
begin
  FModulateColor.Assign(Value);
end;

procedure TOSWFlatText.SetOptions(Value: TOSWFlatTextOptions);
begin
  if Value <> FOptions then
  begin
    FOptions := Value;
    Sub_004CB85C;
  end;
end;

{ 0x53DAE0 DoRender }
procedure TOSWFlatText.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  States: TOSWStateCache;
  FrontMode, BackMode: LongWord;
  BlendOn, CullOn: Boolean;
  SrcBlend, DstBlend: Byte;
begin
  BlendOn := False;
  CullOn := False;
  SrcBlend := 0;
  DstBlend := 0;
  if (FBitmapFont <> nil) and (FText <> '') then
  begin
    States := TOSWStateCache(rci.GLStates);
    FrontMode := States.PolygonMode;
    BackMode := States.PolygonBackMode;
    States.Sub_0088F35C($408, $1B02);
    if FModulateColor.Color[3] <> 1 then
    begin
      BlendOn := States.Sub_StateEnabled(TOSWState(2));
      States.Sub_0088F0F0(Byte(2));
      SrcBlend := Byte(States.BlendSrcAlpha);
      DstBlend := Byte(States.BlendDstAlpha);
      States.Sub_0088FB78(Byte(6), Byte(7));
    end;
    if ftoTwoSided in FOptions then
    begin
      CullOn := States.Sub_StateEnabled(TOSWState(4));
      States.Sub_0088F148(Byte(4));
    end;
    FBitmapFont.Sub_0053D3B8(rci, FText, Ord(FAlignment), Ord(FLayout), FModulateColor.Color, False,
      FModulateColor.Color, FModulateColor.Color, FModulateColor.Color, FModulateColor.Color,
      PVector(Position.Sub_00890CCC), nil);
    if ftoTwoSided in FOptions then
      States.Sub_0088F0E0(Byte(4), CullOn);
    if FModulateColor.Color[3] <> 1 then
    begin
      States.Sub_0088F0E0(Byte(2), BlendOn);
      States.Sub_0088FB78(SrcBlend, DstBlend);
    end;
    States.Sub_0088F35C($404, FrontMode);
    States.Sub_0088F35C($405, BackMode);
  end;
  if Sub_004C9D90 > 0 then
    Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
end;

initialization
  G00903000 := 'style';
  G00903004 := 'color';
  G00903008 := 'href';
  G0090300C := 'h';
  G00903010 := 'attention';
  G00903014 := 'info';
  G00903018 := 'extrainfo';
  G0090301C := 'warning';
  G00903020 := 'default';
  G00903024 := 'ignore';
  G00903028 := 'restore';
  G0090302C := TVectorList.Create;

finalization
  G0090302C.Free;

end.
