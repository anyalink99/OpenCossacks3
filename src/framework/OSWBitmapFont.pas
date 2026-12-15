unit OSWBitmapFont;

interface
uses Graphics, OSWVectorLists, OSWCrossPlatform, OSWMisc, OSWScene, OSWState, Classes, OSWGeometry, OSWPersistentClasses, OSWTexture, SysUtils, OSWVectorTypes;


type

  TFontFamily = class;
  TFontFamilyMember = class;

  TOSWCharInfo = record // @size $24
    Width: Integer; // @offset $00
    Rect: TVector4f; // @offset $04
    PixelW: Integer; // @offset $14
    PixelH: Integer; // @offset $18
    OffsX: Integer; // @offset $1C
    OffsY: Integer; // @offset $20
  end;
  POSWCharInfo = ^TOSWCharInfo;
  TOSWCharInfoArray = array of TOSWCharInfo;

  TOSWCustomBitmapFont = class;
  TFontRenderCharCallBack = procedure(afont: TOSWCustomBitmapFont; charindex: Integer;
    pinfo: POSWCharInfo; var vpos: TVector) of object;

  TFontFamilyMember = class(TObject) // @size $10
  public
    FFontName: AnsiString; // @offset $04
    FStyleName: AnsiString; // @offset $08
    FFont: TOSWCustomBitmapFont; // @offset $0C
  end;

  TFontFamily = class(TObject) // @size $C
  public
    FOwner: TOSWCustomBitmapFont; // @offset $04
    FMembers: TPersistentObjectList; // @offset $08
    procedure Assign(Source: TFontFamily); // @addr $53C180
    function Get(Index: Integer): TFontFamilyMember; // @addr $53C1F8
    function Count: Integer; // @addr $53C20C
    function Add: TFontFamilyMember; // @addr $53C214
    procedure Clear; // @addr $53C244
    constructor Create(AOwner: TOSWCustomBitmapFont); // @addr $53C10C
    destructor Destroy; override; // @addr $53C14C
  end;

  TOSWCustomBitmapFont = class(TOSWUpdateAbleComponent) // @size $54
  public
    FMaterial: TOSWMaterial; // @offset $30
    FHSpace: Integer; // @offset $34
    FVSpace: Integer; // @offset $38
    FUsers: TList; // @offset $3C
    FCharacters: TOSWCharInfoArray; // @offset $40
    FCharCount: Integer; // @offset $44
    FFontHeight: Integer; // @offset $48
    FFamily: TFontFamily; // @offset $4C
    FFontName: AnsiString; // @offset $50
    function GetCharOffsetX(Index: Integer): Integer; // @addr $53C318
    procedure SetCharOffsetX(Index, Value: Integer); // @addr $53C32C
    function GetCharWidth(Index: Integer): Integer; // @addr $53C340
    procedure SetCharWidth(Index, Value: Integer); // @addr $53C354
    procedure CalcStringRect(const Text: AnsiString; var Width, Height: Integer; Formatted: Boolean); // @addr $53C558
    function WrapString(const Text: AnsiString; Width: Integer; Formatted: Boolean): AnsiString; // @addr $53CBAC
    procedure SetMaxChar(Value: Integer); // @addr $53CF08
    function GetCharInfo(Index: Integer): POSWCharInfo; // @addr $53CF38
    procedure SetHSpace(Value: Integer); // @addr $53CF50
    procedure SetVSpace(Value: Integer); // @addr $53CF60
    function GetFamilyNameByIndex(Index: Integer): AnsiString; // @addr $53CFF8
    function GetFamilyStyleByIndex(Index: Integer): AnsiString; // @addr $53D040
    function GetFamilyFontByStyle(const Style: AnsiString): TOSWCustomBitmapFont; // @addr $53D098
    function GetFamilyIndexByStyle(const Style: AnsiString): Integer; // @addr $53D0F0
    function GetFamilyNameByStyle(const Style: AnsiString): AnsiString; // @addr $53D13C
    procedure GetFamilyIndexAndFontByStyle(const Style: AnsiString; var Index: Integer; var Font: TOSWCustomBitmapFont); // @addr $53D1A0
    property HSpace: Integer read FHSpace write SetHSpace default 1;
    property VSpace: Integer read FVSpace write SetVSpace default 1;
    property MaxChar: Integer read FCharCount write SetMaxChar;
    property CharInfo[Index: Integer]: POSWCharInfo read GetCharInfo;
    constructor Create(AOwner: TComponent); override; // @addr $53C250 @slot $2C
    destructor Destroy; override; // @addr $53C2D8
    procedure RegisterUser(User: TOSWBaseSceneObject); virtual; // @addr $53CF70 @slot $38
    procedure UnregisterUser(User: TOSWBaseSceneObject); virtual; // @addr $53CF7C @slot $3C
    procedure Assign(Source: TPersistent); override; // @addr $53CF88 @slot $08
    procedure InvalidateUsers; // @addr $53D928
    function CalcStringWidth(const Text: AnsiString; Formatted: Boolean): Integer; // @addr $53C368
    function AlignmentAdjustement(const Text: AnsiString; Position: Integer; Alignment: TAlignment; Formatted: Boolean): Integer; // @addr $53C774
    function LayoutAdjustement(const Text: AnsiString; Layout: TOSWTextLayout; Formatted: Boolean): Integer; // @addr $53C850
    procedure CalcStringCoord(const Text: AnsiString; Position: Integer; var X, Y, StyleIndex: Integer; var Color: TVector; Formatted: Boolean; const Default, Attention, Info, ExtraInfo, Warning: TVector; Alignment: TAlignment; Layout: TOSWTextLayout); // @addr $53C8E0
    procedure GetCharTexCoords(C: Char; var TopLeft, BottomRight: TTexPoint); // @addr $53D8D8
    procedure RenderString(var RCI: TRenderContextInfo; const Text: AnsiString; Alignment: TAlignment; Layout: TOSWTextLayout; const BaseColor: TVector; Formatted: Boolean; const Attention, Info, ExtraInfo, Warning: TVector; Position: PVector; OnGlyph: TFontRenderCharCallBack); // @addr $53D3B8
    function GetTextureHeight: Integer; // @unbound
    function GetTextureWidth: Integer; // @unbound
    function GetFamilyFontByIndex(Index: Integer): TOSWCustomBitmapFont; // @unbound
    function GetFamilyIndexByFont(Font: TOSWCustomBitmapFont): Integer; // @unbound
    procedure TextOut(var RCI: TRenderContextInfo; X, Y: Single; const Text: AnsiString; const Color: TVector); overload; // @unbound @identity TextOutVector
    procedure TextOut(var RCI: TRenderContextInfo; X, Y: Single; const Text: AnsiString; Color: TColor); overload; // @unbound @identity TextOutColor
  end;

  TOSWBitmapFont = class(TOSWCustomBitmapFont) // @size $54
  public
    constructor Create(AOwner: TComponent); override; // @addr $53DC74 @slot $2C
    procedure Assign(Source: TPersistent); override; // @addr $53DCAC @slot $08
    procedure ReleaseFont; // @unbound
  published
    property HSpace: Integer read FHSpace write SetHSpace default 1;
    property VSpace: Integer read FVSpace write SetVSpace default 1;
  end;

  TOSWFlatTextOption = (ftoTwoSided); // @size $01
  TOSWFlatTextOptions = set of TOSWFlatTextOption; // @size $01
  TOSWFlatText = class(TOSWImmaterialSceneObject) // @size $BC
  private
    FBitmapFont: TOSWCustomBitmapFont; // @offset $A8
    FText: AnsiString; // @offset $AC
    FAlignment: TAlignment; // @offset $B0
    FLayout: TOSWTextLayout; // @offset $B1
    FModulateColor: TOSWColor; // @offset $B4
    FOptions: TOSWFlatTextOptions; // @offset $B8
  protected
    procedure SetBitmapFont(const Value: TOSWCustomBitmapFont); // @addr $53DA24
    procedure SetText(const Value: AnsiString); // @addr $53DA6C
    procedure SetAlignment(const Value: TAlignment); // @addr $53DA8C
    procedure SetLayout(const Value: TOSWTextLayout); // @addr $53DA9C
    procedure SetModulateColor(const Value: TOSWColor); // @addr $53DAAC
    procedure SetOptions(const Value: TOSWFlatTextOptions); // @addr $53DAB8
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $53D9F4
  public
    constructor Create(AOwner: TComponent); override; // @addr $53D954
    destructor Destroy; override; // @addr $53D9B8
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $53DAE0 @slot $98
  published
    property BitmapFont: TOSWCustomBitmapFont read FBitmapFont write SetBitmapFont;
    property Text: AnsiString read FText write SetText;
    property Alignment: TAlignment read FAlignment write SetAlignment;
    property Layout: TOSWTextLayout read FLayout write SetLayout;
    property ModulateColor: TOSWColor read FModulateColor write SetModulateColor;
    property Options: TOSWFlatTextOptions read FOptions write SetOptions;
  end;

function GetFormatSyntaxTagStyle: AnsiString; // @addr $53B2C0

procedure SetFormatSyntaxTagStyle(const Value: AnsiString); // @addr $53B2D4

function GetFormatSyntaxTagColor: AnsiString; // @addr $53B2E8

procedure SetFormatSyntaxTagColor(const Value: AnsiString); // @addr $53B2FC

function GetFormatSyntaxTagRefOpen: AnsiString; // @addr $53B310

procedure SetFormatSyntaxTagRefOpen(const Value: AnsiString); // @addr $53B324

function GetFormatSyntaxTagRefClose: AnsiString; // @addr $53B338

procedure SetFormatSyntaxTagRefClose(const Value: AnsiString); // @addr $53B34C

function GetFormatSyntaxArgAttention: AnsiString; // @addr $53B360

procedure SetFormatSyntaxArgAttention(const Value: AnsiString); // @addr $53B374

function GetFormatSyntaxArgInfo: AnsiString; // @addr $53B388

procedure SetFormatSyntaxArgInfo(const Value: AnsiString); // @addr $53B39C

function GetFormatSyntaxArgExtraInfo: AnsiString; // @addr $53B3B0

procedure SetFormatSyntaxArgExtraInfo(const Value: AnsiString); // @addr $53B3C4

function GetFormatSyntaxArgWarning: AnsiString; // @addr $53B3D8

procedure SetFormatSyntaxArgWarning(const Value: AnsiString); // @addr $53B3EC

function GetFormatSyntaxArgDefault: AnsiString; // @addr $53B400

procedure SetFormatSyntaxArgDefault(const Value: AnsiString); // @addr $53B414

function GetFormatSyntaxArgIgnore: AnsiString; // @addr $53B428

procedure SetFormatSyntaxArgIgnore(const Value: AnsiString); // @addr $53B43C

function GetFormatSyntaxArgRestore: AnsiString; // @addr $53B450

procedure SetFormatSyntaxArgRestore(const Value: AnsiString); // @addr $53B464

function FormatPosToTextPos(const Text: AnsiString; Last: Integer): Integer; // @addr $53B478

function FormatRefCount(const Text: AnsiString): Integer; // @addr $53B598

function FormatTagCount(const Text: AnsiString; Name: AnsiString): Integer; overload; // @addr $53BAAC @identity CountFormatTags

function FormatStyleTagCount(const Text: AnsiString): Integer; // @addr $53BD54

function FormatColorTagCount(const Text: AnsiString): Integer; // @addr $53BD60

function FormatRefData(const Text: AnsiString; Index: Integer; var Position: Integer; var Target, Caption: AnsiString): Boolean; overload; // @addr $53B674 @identity FindFormattedLink

function FormatTagData(const Text: AnsiString; Index: Integer; var Name: AnsiString; var Position, Size: Integer; var Argument: AnsiString): Boolean; overload; // @addr $53B874 @identity FindFormatTag

function FormatTagCount(const Text: AnsiString; var ColorCount, StyleCount, LinkCount: Integer; var Plain: AnsiString): Integer; overload; // @addr $53BBA4 @identity StripAndCountFormatTags

function FormatGetJustTextWithoutTags(const Text: AnsiString; Name: AnsiString): AnsiString; // @addr $53BD6C

function FormatIgnoreColor(const Current: TVector): TVector; // @addr $53C0B0 @ida "void __usercall $name(const TVector *Current@<eax>, TVector *Result@<edx>);"

function FormatRestoreColor(const Current: TVector): TVector; // @addr $53C0E0 @ida "void __usercall $name(const TVector *Current@<eax>, TVector *Result@<edx>);"

function FormatHexToColor(const Name: AnsiString; const Default, Attention, Info, ExtraInfo, Warning, Current: TVector): TVector; // @addr $53BECC @ida "void __userpurge $name(char *Name@<eax>, const TVector *Default@<edx>, const TVector *Attention@<ecx>, const TVector *Info@<^16.4>, const TVector *ExtraInfo@<^12.4>, const TVector *Warning@<^8.4>, const TVector *Current@<^4.4>, TVector *Result@<^0.4>);"

procedure FormatPosData(const Text: AnsiString; Position: Integer; Font: TOSWCustomBitmapFont; Formatted: Boolean; const Default, Attention, Info, ExtraInfo, Warning: TVector; Alignment: TAlignment; Layout: TOSWTextLayout; var X, Y, StyleIndex: Integer; var Color: TVector); // @addr $53B524

function FormatRefData(const Text: AnsiString; Index: Integer; Font: TOSWCustomBitmapFont; const Default, Attention, Info, ExtraInfo, Warning: TVector; Alignment: TAlignment; Layout: TOSWTextLayout; var Position: Integer; var Target, Caption: AnsiString; var X, Y, StyleIndex: Integer; var Color: TVector): Boolean; overload; // @addr $53B7D8 @identity MeasureFormattedLink

function FormatTagData(const Text: AnsiString; Index: Integer; Font: TOSWCustomBitmapFont; const Default, Attention, Info, ExtraInfo, Warning: TVector; Alignment: TAlignment; Layout: TOSWTextLayout; var Name: AnsiString; var Position, Size: Integer; var Argument: AnsiString; var X, Y, StyleIndex: Integer; var Color: TVector): Boolean; overload; // @addr $53BA0C @identity MeasureFormatTag

procedure FormatSetupColorList(const Text: AnsiString; Colors: TVectorList; const Default, Attention, Info, ExtraInfo, Warning: TVector); // @unbound
procedure FormatSetupFontList(const Text: AnsiString; Font: TOSWCustomBitmapFont; Fonts: TIntegerList); // @unbound
procedure FormatSetupDataList(const Text: AnsiString; Font: TOSWCustomBitmapFont; Fonts: TIntegerList; Colors: TVectorList; const Default, Attention, Info, ExtraInfo, Warning: TVector); // @unbound

implementation
// @unit-initialization $53DD68
// @unit-finalization $53DCC0

uses OSWRegExpr, OSWUtils, OSWOpenGL, OSWXOpenGL;

const
  FormatTagPattern = '%([\w]*?)\((.*?)\)%';

var
  StyleTagName: AnsiString; // @addr $903000
  ColorTagName: AnsiString; // @addr $903004
  HrefTagName: AnsiString; // @addr $903008
  EndHrefTagName: AnsiString; // @addr $90300C
  AttentionTagName: AnsiString; // @addr $903010
  InfoTagName: AnsiString; // @addr $903014
  ExtraInfoTagName: AnsiString; // @addr $903018
  WarningTagName: AnsiString; // @addr $90301C
  DefaultTagName: AnsiString; // @addr $903020
  IgnoreTagName: AnsiString; // @addr $903024
  RestoreTagName: AnsiString; // @addr $903028
  ColorStack: TVectorList; // @addr $90302C

{ Fast zero-allocation matcher for FormatTagPattern = '%([\w]*?)\((.*?)\)%'
  (with Sorokin TRegExpr default ModifierS = True, where '.' matches newlines). }
function MatchFormatTagAt(const Text: AnsiString; StartPos: Integer;
  out MatchLen: Integer; out TagName, TagArg: AnsiString): Boolean;
var
  Len, P, Q: Integer;
begin
  Result := False;
  Len := Length(Text);
  if (StartPos < 1) or (StartPos > Len) or (Text[StartPos] <> '%') then Exit;
  P := StartPos + 1;
  while (P <= Len) and (Text[P] in ['0'..'9', 'A'..'Z', 'a'..'z', '_']) do
    Inc(P);
  if (P > Len) or (Text[P] <> '(') then Exit;
  Q := P + 1;
  while Q < Len do
  begin
    if (Text[Q] = ')') and (Text[Q + 1] = '%') then
    begin
      TagName := Copy(Text, StartPos + 1, P - StartPos - 1);
      TagArg := Copy(Text, P + 1, Q - P - 1);
      MatchLen := (Q + 2) - StartPos;
      Result := True;
      Exit;
    end;
    Inc(Q);
  end;
end;

{ @routine $53B2C0 GetFormatSyntaxTagStyle }
function GetFormatSyntaxTagStyle: AnsiString;
begin
  Result := StyleTagName;
end;
{ @end $53B2C0 }

{ @routine $53B2D4 SetFormatSyntaxTagStyle }
procedure SetFormatSyntaxTagStyle(const Value: AnsiString);
begin
  StyleTagName := Value;
end;
{ @end $53B2D4 }

{ @routine $53B2E8 GetFormatSyntaxTagColor }
function GetFormatSyntaxTagColor: AnsiString;
begin
  Result := ColorTagName;
end;
{ @end $53B2E8 }

{ @routine $53B2FC SetFormatSyntaxTagColor }
procedure SetFormatSyntaxTagColor(const Value: AnsiString);
begin
  ColorTagName := Value;
end;
{ @end $53B2FC }

{ @routine $53B310 GetFormatSyntaxTagRefOpen }
function GetFormatSyntaxTagRefOpen: AnsiString;
begin
  Result := HrefTagName;
end;
{ @end $53B310 }

{ @routine $53B324 SetFormatSyntaxTagRefOpen }
procedure SetFormatSyntaxTagRefOpen(const Value: AnsiString);
begin
  HrefTagName := Value;
end;
{ @end $53B324 }

{ @routine $53B338 GetFormatSyntaxTagRefClose }
function GetFormatSyntaxTagRefClose: AnsiString;
begin
  Result := EndHrefTagName;
end;
{ @end $53B338 }

{ @routine $53B34C SetFormatSyntaxTagRefClose }
procedure SetFormatSyntaxTagRefClose(const Value: AnsiString);
begin
  EndHrefTagName := Value;
end;
{ @end $53B34C }

{ @routine $53B360 GetFormatSyntaxArgAttention }
function GetFormatSyntaxArgAttention: AnsiString;
begin
  Result := AttentionTagName;
end;
{ @end $53B360 }

{ @routine $53B374 SetFormatSyntaxArgAttention }
procedure SetFormatSyntaxArgAttention(const Value: AnsiString);
begin
  AttentionTagName := Value;
end;
{ @end $53B374 }

{ @routine $53B388 GetFormatSyntaxArgInfo }
function GetFormatSyntaxArgInfo: AnsiString;
begin
  Result := InfoTagName;
end;
{ @end $53B388 }

{ @routine $53B39C SetFormatSyntaxArgInfo }
procedure SetFormatSyntaxArgInfo(const Value: AnsiString);
begin
  InfoTagName := Value;
end;
{ @end $53B39C }

{ @routine $53B3B0 GetFormatSyntaxArgExtraInfo }
function GetFormatSyntaxArgExtraInfo: AnsiString;
begin
  Result := ExtraInfoTagName;
end;
{ @end $53B3B0 }

{ @routine $53B3C4 SetFormatSyntaxArgExtraInfo }
procedure SetFormatSyntaxArgExtraInfo(const Value: AnsiString);
begin
  ExtraInfoTagName := Value;
end;
{ @end $53B3C4 }

{ @routine $53B3D8 GetFormatSyntaxArgWarning }
function GetFormatSyntaxArgWarning: AnsiString;
begin
  Result := WarningTagName;
end;
{ @end $53B3D8 }

{ @routine $53B3EC SetFormatSyntaxArgWarning }
procedure SetFormatSyntaxArgWarning(const Value: AnsiString);
begin
  WarningTagName := Value;
end;
{ @end $53B3EC }

{ @routine $53B400 GetFormatSyntaxArgDefault }
function GetFormatSyntaxArgDefault: AnsiString;
begin
  Result := DefaultTagName;
end;
{ @end $53B400 }

{ @routine $53B414 SetFormatSyntaxArgDefault }
procedure SetFormatSyntaxArgDefault(const Value: AnsiString);
begin
  DefaultTagName := Value;
end;
{ @end $53B414 }

{ @routine $53B428 GetFormatSyntaxArgIgnore }
function GetFormatSyntaxArgIgnore: AnsiString;
begin
  Result := IgnoreTagName;
end;
{ @end $53B428 }

{ @routine $53B43C SetFormatSyntaxArgIgnore }
procedure SetFormatSyntaxArgIgnore(const Value: AnsiString);
begin
  IgnoreTagName := Value;
end;
{ @end $53B43C }

{ @routine $53B450 GetFormatSyntaxArgRestore }
function GetFormatSyntaxArgRestore: AnsiString;
begin
  Result := RestoreTagName;
end;
{ @end $53B450 }

{ @routine $53B464 SetFormatSyntaxArgRestore }
procedure SetFormatSyntaxArgRestore(const Value: AnsiString);
begin
  RestoreTagName := Value;
end;
{ @end $53B464 }

{ @routine $53B478 FormatPosToTextPos }
function FormatPosToTextPos(const Text: AnsiString; Last: Integer): Integer;
var
  I, Len, MatchLen: Integer;
  TagName, TagArg: AnsiString;
begin
  Result := 0;
  Len := Length(Text);
  if Last > Len then Last := Len;
  I := 1;
  while I <= Last do
  begin
    if (Text[I] = '%') and MatchFormatTagAt(Text, I, MatchLen, TagName, TagArg) then
    begin
      Inc(I, MatchLen);
      Continue;
    end;
    Inc(I);
    Inc(Result);
  end;
end;
{ @end $53B478 }

{ @routine $53B524 FormatPosData }
procedure FormatPosData(const Text: AnsiString; Position: Integer; Font: TOSWCustomBitmapFont; Formatted: Boolean; const Default, Attention, Info, ExtraInfo, Warning: TVector; Alignment: TAlignment; Layout: TOSWTextLayout; var X, Y, StyleIndex: Integer; var Color: TVector);
begin
  if Assigned(Font) then
    Font.CalcStringCoord(Text, Position, X, Y, StyleIndex, Color, Formatted,
      Default, Attention, Info, ExtraInfo, Warning, Alignment, Layout)
  else
  begin
    X := 0;
    Y := 0;
    StyleIndex := -1;
    Color := Default;
  end;
end;
{ @end $53B524 }

{ @routine $53B598 FormatRefCount }
function FormatRefCount(const Text: AnsiString): Integer;
var
  Expr: TRegExpr;
begin
  Result := 0;
  Expr := TRegExpr.Create;
  Expr.Expression := '%' + HrefTagName + '\((.*?)\)%(.*?)%' + EndHrefTagName + '\((.*?)\)%';
  if Expr.Exec(Text) then
    repeat
      Result := Result + 1;
    until not Expr.ExecNext;
  Expr.Free;
end;
{ @end $53B598 }

{ @routine $53B674 FindFormattedLink }
function FormatRefData(const Text: AnsiString; Index: Integer; var Position: Integer; var Target, Caption: AnsiString): Boolean; // @identity FindFormattedLink
var
  Expr: TRegExpr;
  I: Integer;
begin
  Result := False;
  I := 0;
  Position := 0;
  Target := '';
  Caption := '';
  Expr := TRegExpr.Create;
  Expr.Expression := '%' + HrefTagName + '\((.*?)\)%(.*?)%' + EndHrefTagName + '\((.*?)\)%';
  if Expr.Exec(Text) then
    repeat
      if Index = I then
      begin
        Position := Expr.MatchPos[2];
        Target := Expr.Match[1];
        Caption := Expr.Match[2];
        Result := True;
        Break;
      end;
      I := I + 1;
    until not Expr.ExecNext;
  Expr.Free;
end;
{ @end $53B674 }

{ @routine $53B7D8 MeasureFormattedLink }
function FormatRefData(const Text: AnsiString; Index: Integer; Font: TOSWCustomBitmapFont; const Default, Attention, Info, ExtraInfo, Warning: TVector; Alignment: TAlignment; Layout: TOSWTextLayout; var Position: Integer; var Target, Caption: AnsiString; var X, Y, StyleIndex: Integer; var Color: TVector): Boolean; // @identity MeasureFormattedLink
begin
  Result := FormatRefData(Text, Index, Position, Target, Caption);
  if Result and Assigned(Font) then
    Font.CalcStringCoord(Text, Position, X, Y, StyleIndex, Color, True,
      Default, Attention, Info, ExtraInfo, Warning, Alignment, Layout)
  else
  begin
    X := 0;
    Y := 0;
    StyleIndex := -1;
    Color := Default;
  end;
end;
{ @end $53B7D8 }

{ @routine $53B874 FindFormatTag }
function FormatTagData(const Text: AnsiString; Index: Integer; var Name: AnsiString; var Position, Size: Integer; var Argument: AnsiString): Boolean; // @identity FindFormatTag
var
  Expr: TRegExpr;
  I: Integer;
begin
  Result := False;
  I := 0;
  Position := 0;
  Size := 0;
  Argument := '';
  Expr := TRegExpr.Create;
  if Name = '' then
    Expr.Expression := FormatTagPattern
  else
    Expr.Expression := '%' + Name + '\((.*?)\)%';
  if Expr.Exec(Text) then
    repeat
      if Index = I then
      begin
        Position := Expr.MatchPos[0];
        Size := Expr.MatchLen[0];
        if Name = '' then
        begin
          Name := Expr.Match[1];
          Argument := Expr.Match[2];
        end
        else
          Argument := Expr.Match[1];
        Result := True;
        Break;
      end;
      I := I + 1;
    until not Expr.ExecNext;
  Expr.Free;
end;
{ @end $53B874 }

{ @routine $53BA0C MeasureFormatTag }
function FormatTagData(const Text: AnsiString; Index: Integer; Font: TOSWCustomBitmapFont; const Default, Attention, Info, ExtraInfo, Warning: TVector; Alignment: TAlignment; Layout: TOSWTextLayout; var Name: AnsiString; var Position, Size: Integer; var Argument: AnsiString; var X, Y, StyleIndex: Integer; var Color: TVector): Boolean; // @identity MeasureFormatTag
begin
  Result := FormatTagData(Text, Index, Name, Position, Size, Argument);
  if Result and Assigned(Font) then
    Font.CalcStringCoord(Text, Position, X, Y, StyleIndex, Color, True,
      Default, Attention, Info, ExtraInfo, Warning, Alignment, Layout)
  else
  begin
    X := 0;
    Y := 0;
    StyleIndex := -1;
    Color := Default;
  end;
end;
{ @end $53BA0C }

{ @routine $53BAAC CountFormatTags }
function FormatTagCount(const Text: AnsiString; Name: AnsiString): Integer; // @identity CountFormatTags
var
  Expr: TRegExpr;
begin
  Result := 0;
  Expr := TRegExpr.Create;
  if Name = '' then
    Expr.Expression := FormatTagPattern
  else
    Expr.Expression := '%' + Name + '\((.*?)\)%';
  if Expr.Exec(Text) then
    repeat
      Result := Result + 1;
    until not Expr.ExecNext;
  Expr.Free;
end;
{ @end $53BAAC }

{ @routine $53BBA4 StripAndCountFormatTags }
function FormatTagCount(const Text: AnsiString; var ColorCount, StyleCount, LinkCount: Integer; var Plain: AnsiString): Integer; // @identity StripAndCountFormatTags
var
  I, Len, Start, MatchLen: Integer;
  TagName, TagArg: AnsiString;
begin
  Start := 1;
  Plain := '';
  ColorCount := 0;
  StyleCount := 0;
  LinkCount := 0;
  Result := 0;
  Len := Length(Text);
  I := 1;
  while I <= Len do
  begin
    if (Text[I] = '%') and MatchFormatTagAt(Text, I, MatchLen, TagName, TagArg) then
    begin
      if I > Start then
        Plain := Plain + Copy(Text, Start, I - Start);
      if SameText(ColorTagName, TagName) then
        Inc(ColorCount)
      else if SameText(StyleTagName, TagName) then
        Inc(StyleCount)
      else if SameText(HrefTagName, TagName) then
        Inc(LinkCount);
      Inc(Result);
      Inc(I, MatchLen);
      Start := I;
    end
    else
      Inc(I);
  end;
  if Start <= Len then
    Plain := Plain + Copy(Text, Start, Len - Start + 1);
end;
{ @end $53BBA4 }

{ @routine $53BD54 FormatStyleTagCount }
function FormatStyleTagCount(const Text: AnsiString): Integer;
begin
  Result := FormatTagCount(Text, StyleTagName);
end;
{ @end $53BD54 }

{ @routine $53BD60 FormatColorTagCount }
function FormatColorTagCount(const Text: AnsiString): Integer;
begin
  Result := FormatTagCount(Text, ColorTagName);
end;
{ @end $53BD60 }

{ @routine $53BD6C FormatGetJustTextWithoutTags }
function FormatGetJustTextWithoutTags(const Text: AnsiString; Name: AnsiString): AnsiString;
var
  Expr: TRegExpr;
  Start, I, Len, MatchLen: Integer;
  TagName, TagArg: AnsiString;
begin
  Result := '';
  if Name = '' then
  begin
    Len := Length(Text);
    Start := 1;
    I := 1;
    while I <= Len do
    begin
      if (Text[I] = '%') and MatchFormatTagAt(Text, I, MatchLen, TagName, TagArg) then
      begin
        if I > Start then
          Result := Result + Copy(Text, Start, I - Start);
        Inc(I, MatchLen);
        Start := I;
      end
      else
        Inc(I);
    end;
    if Start <= Len then
      Result := Result + Copy(Text, Start, Len - Start + 1);
    Exit;
  end;
  Expr := TRegExpr.Create;
  try
    Expr.Expression := '%' + Name + '\((.*?)\)%';
    Start := 1;
    if Expr.Exec(Text) then
      repeat
        Result := Result + Copy(Text, Start, Expr.MatchPos[0] - Start);
        Start := Expr.MatchPos[0] + Expr.MatchLen[0];
      until not Expr.ExecNext;
    Result := Result + Copy(Text, Start, MaxInt);
  finally
    Expr.Free;
  end;
end;
{ @end $53BD6C }

{ @routine $53BECC FormatHexToColor }
function FormatHexToColor(const Name: AnsiString; const Default, Attention, Info, ExtraInfo, Warning, Current: TVector): TVector;
begin
  if LowerCase(Trim(Name)) = LowerCase(AttentionTagName) then
    Result := Attention
  else if LowerCase(Trim(Name)) = LowerCase(InfoTagName) then
    Result := Info
  else if LowerCase(Trim(Name)) = LowerCase(ExtraInfoTagName) then
    Result := ExtraInfo
  else if LowerCase(Trim(Name)) = LowerCase(WarningTagName) then
    Result := Warning
  else if LowerCase(Trim(Name)) = LowerCase(IgnoreTagName) then
    Result := FormatIgnoreColor(Current)
  else if LowerCase(Trim(Name)) = LowerCase(RestoreTagName) then
    Result := FormatRestoreColor(Current)
  else
    Result := HexToColor4(Name, Default);
end;
{ @end $53BECC }

procedure FormatSetupColorList(const Text: AnsiString; Colors: TVectorList; const Default, Attention, Info, ExtraInfo, Warning: TVector);
var
  Color: TVector;
  I, Len, MatchLen: Integer;
  TagName, TagArg: AnsiString;
begin
  Color := Default;
  Colors.Clear;
  Len := Length(Text);
  I := 1;
  while I <= Len do
  begin
    if (Text[I] = '%') and MatchFormatTagAt(Text, I, MatchLen, TagName, TagArg) then
    begin
      if SameText(ColorTagName, TagName) then
        Color := FormatHexToColor(TagArg, Default, Attention, Info, ExtraInfo, Warning, Color);
      Inc(I, MatchLen);
    end
    else
    begin
      Colors.Add(Color);
      Inc(I);
    end;
  end;
end;

procedure FormatSetupFontList(const Text: AnsiString; Font: TOSWCustomBitmapFont; Fonts: TIntegerList);
var
  I, Len, MatchLen, StyleIndex: Integer;
  TagName, TagArg: AnsiString;
begin
  StyleIndex := -1;
  Fonts.Clear;
  Len := Length(Text);
  I := 1;
  while I <= Len do
  begin
    if (Text[I] = '%') and MatchFormatTagAt(Text, I, MatchLen, TagName, TagArg) then
    begin
      if SameText(StyleTagName, TagName) then
        StyleIndex := Font.GetFamilyIndexByStyle(TagArg);
      Inc(I, MatchLen);
    end
    else
    begin
      Fonts.Add(StyleIndex);
      Inc(I);
    end;
  end;
end;

procedure FormatSetupDataList(const Text: AnsiString; Font: TOSWCustomBitmapFont; Fonts: TIntegerList; Colors: TVectorList; const Default, Attention, Info, ExtraInfo, Warning: TVector);
var
  Color: TVector;
  I, Len, MatchLen, StyleIndex: Integer;
  TagName, TagArg: AnsiString;
begin
  StyleIndex := -1;
  Fonts.Clear;
  Color := Default;
  Colors.Clear;
  Len := Length(Text);
  I := 1;
  while I <= Len do
  begin
    if (Text[I] = '%') and MatchFormatTagAt(Text, I, MatchLen, TagName, TagArg) then
    begin
      if SameText(StyleTagName, TagName) then
        StyleIndex := Font.GetFamilyIndexByStyle(TagArg);
      if SameText(ColorTagName, TagName) then
        Color := FormatHexToColor(TagArg, Default, Attention, Info, ExtraInfo, Warning, Color);
      Inc(I, MatchLen);
    end
    else
    begin
      Fonts.Add(StyleIndex);
      Colors.Add(Color);
      Inc(I);
    end;
  end;
end;

{ @routine $53C0B0 FormatIgnoreColor }
function FormatIgnoreColor(const Current: TVector): TVector;
begin
  if ColorStack <> nil then ColorStack.Push(Current);
  Result := VectorMake(1, 1, 1, Current[3]);
end;
{ @end $53C0B0 }

{ @routine $53C0E0 FormatRestoreColor }
function FormatRestoreColor(const Current: TVector): TVector;
begin
  if (ColorStack <> nil) and (ColorStack.Count > 0) then
    Result := ColorStack.Pop
  else
    Result := Current;
end;
{ @end $53C0E0 }

{ @routine $53C10C TFontFamily_Create }
constructor TFontFamily.Create(AOwner: TOSWCustomBitmapFont);
begin
  FOwner := AOwner;
  FMembers := TPersistentObjectList.Create;
end;
{ @end $53C10C }

{ @routine $53C14C TFontFamily_Destroy }
destructor TFontFamily.Destroy;
begin
  Clear;
  FMembers.Free;
  inherited Destroy;
end;
{ @end $53C14C }

{ @routine $53C180 TFontFamily_Assign }
procedure TFontFamily.Assign(Source: TFontFamily);
var
  I: Integer;
  Member: TFontFamilyMember;
begin
  if Source is TFontFamily then
  begin
    Clear;
    for I := 0 to Source.Count - 1 do
    begin
      Member := Add;
      Member.FFontName := TFontFamilyMember(Source.FMembers.Get(I)).FFontName;
      Member.FStyleName := TFontFamilyMember(Source.FMembers.Get(I)).FStyleName;
      Member.FFont := TFontFamilyMember(Source.FMembers.Get(I)).FFont;
    end;
  end;
end;
{ @end $53C180 }

{ @routine $53C1F8 TFontFamily_Get }
function TFontFamily.Get(Index: Integer): TFontFamilyMember;
begin
  Result := TFontFamilyMember(FMembers.Get(Index));
end;
{ @end $53C1F8 }

{ @routine $53C20C TFontFamily_Count }
function TFontFamily.Count: Integer;
begin
  Result := FMembers.Count;
end;
{ @end $53C20C }

{ @routine $53C214 TFontFamily_Add }
function TFontFamily.Add: TFontFamilyMember;
begin
  Result := TFontFamilyMember.Create;
  Result.FStyleName := '';
  Result.FFont := FOwner;
  FMembers.Add(Result);
end;
{ @end $53C214 }

{ @routine $53C244 TFontFamily_Clear }
procedure TFontFamily.Clear;
begin
  FMembers.Clean;
end;
{ @end $53C244 }

{ @routine $53C250 TOSWCustomBitmapFont_Create }
constructor TOSWCustomBitmapFont.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FMaterial := TOSWMaterial.Create(nil);
  FHSpace := 1;
  FVSpace := 1;
  FUsers := TList.Create;
  SetMaxChar(256);
  FFamily := TFontFamily.Create(Self);
  FFontName := '';
end;
{ @end $53C250 }

{ @routine $53C2D8 TOSWCustomBitmapFont_Destroy }
destructor TOSWCustomBitmapFont.Destroy;
begin
  inherited Destroy;
  FMaterial.Free;
  FUsers.Free;
  FFamily.Free;
end;
{ @end $53C2D8 }

{ @routine $53C318 TOSWCustomBitmapFont_GetCharOffsetX }
function TOSWCustomBitmapFont.GetCharOffsetX(Index: Integer): Integer;
begin
  if (Index >= 0) and (Index < FCharCount) then
    Result := FCharacters[Index].OffsX
  else
    Result := 0;
end;
{ @end $53C318 }

{ @routine $53C32C TOSWCustomBitmapFont_SetCharOffsetX }
procedure TOSWCustomBitmapFont.SetCharOffsetX(Index, Value: Integer);
begin
  if (Index >= 0) and (Index < FCharCount) then
    FCharacters[Index].OffsX := Value;
end;
{ @end $53C32C }

{ @routine $53C340 TOSWCustomBitmapFont_GetCharWidth }
function TOSWCustomBitmapFont.GetCharWidth(Index: Integer): Integer;
begin
  if (Index >= 0) and (Index < FCharCount) then
    Result := FCharacters[Index].Width
  else
    Result := 0;
end;
{ @end $53C340 }

{ @routine $53C354 TOSWCustomBitmapFont_SetCharWidth }
procedure TOSWCustomBitmapFont.SetCharWidth(Index, Value: Integer);
begin
  if (Index >= 0) and (Index < FCharCount) then
    FCharacters[Index].Width := Value;
end;
{ @end $53C354 }

{ @routine $53C368 TOSWCustomBitmapFont_CalcStringWidth }
function TOSWCustomBitmapFont.CalcStringWidth(const Text: AnsiString; Formatted: Boolean): Integer;
var
  I, Last, MatchLen: Integer;
  C: Char;
  Font: TOSWCustomBitmapFont;
  TagName, TagArg: AnsiString;
begin
  I := 1;
  Result := 0;
  Font := Self;
  Last := Length(Text);
  while I <= Last do
  begin
    C := Text[I];
    if Formatted and (C = '%') and MatchFormatTagAt(Text, I, MatchLen, TagName, TagArg) then
    begin
      if SameText(StyleTagName, TagName) then
        Font := GetFamilyFontByStyle(TagArg);
      Inc(I, MatchLen);
      Continue;
    end;
    case C of
      #0..#31:
        begin
          if C = #13 then Break
          else if C = #9 then
            if Font.GetCharWidth(9) > 0 then
              Result := Result + Font.GetCharWidth(9) + Font.FHSpace
            else if Font.GetCharWidth(32) > 0 then
              Result := Result + Font.GetCharWidth(32) + Font.FHSpace;
          Inc(I);
        end;
    else
      if Font.GetCharWidth(Ord(C)) > 0 then
        Result := Result + Font.GetCharWidth(Ord(C)) + Font.FHSpace;
      Inc(I);
    end;
  end;
end;
{ @end $53C368 }

{ @routine $53C558 TOSWCustomBitmapFont_CalcStringRect }
procedure TOSWCustomBitmapFont.CalcStringRect(const Text: AnsiString; var Width, Height: Integer; Formatted: Boolean);
var
  I, Last, W, MaxWidth, MatchLen: Integer;
  Font: TOSWCustomBitmapFont;
  TagName, TagArg: AnsiString;
begin
  Width := 0;
  Height := 0;
  if Text = '' then Exit;
  I := 1;
  MaxWidth := 0;
  Font := Self;
  Last := Length(Text);
  Height := Font.FFontHeight;
  while I <= Last do
  begin
    if Formatted and (Text[I] = '%') and MatchFormatTagAt(Text, I, MatchLen, TagName, TagArg) then
    begin
      if SameText(StyleTagName, TagName) then
        Font := GetFamilyFontByStyle(TagArg);
      Inc(I, MatchLen);
    end
    else
    begin
      if Text[I] = #13 then
      begin
        if Width > MaxWidth then MaxWidth := Width;
        Width := 0;
        W := 0;
        Height := Height + Font.FFontHeight + Font.FVSpace;
      end
      else if Text[I] = #9 then
      begin
        if Font.GetCharWidth(9) <= 0 then
          W := Font.GetCharWidth(32)
        else
          W := Font.GetCharWidth(9);
      end
      else if Text[I] < #32 then
        W := 0
      else
        W := Font.GetCharWidth(Ord(Text[I]));
      if W > 0 then Width := Width + W + Font.FHSpace;
      Inc(I);
    end;
  end;
  if Width < MaxWidth then Width := MaxWidth;
end;
{ @end $53C558 }

{ @routine $53C774 TOSWCustomBitmapFont_AlignmentAdjustement }
function TOSWCustomBitmapFont.AlignmentAdjustement(const Text: AnsiString; Position: Integer; Alignment: TAlignment; Formatted: Boolean): Integer;
var
  N, Last: Integer;
begin
  if Alignment = taLeftJustify then
  begin
    Result := 0;
    Exit;
  end;
  N := 0;
  Last := Length(Text);
  while (Position <= Last) and (Text[Position] <> #13) do
  begin
    Inc(Position);
    Inc(N);
  end;
  case Alignment of
    taRightJustify: Result := CalcStringWidth(Copy(Text, Position - N, N), Formatted);
  else
    Result := OSWGeometry.Round(CalcStringWidth(Copy(Text, Position - N, N), Formatted) * 0.5);
  end;
end;
{ @end $53C774 }

{ @routine $53C850 TOSWCustomBitmapFont_LayoutAdjustement }
function TOSWCustomBitmapFont.LayoutAdjustement(const Text: AnsiString; Layout: TOSWTextLayout; Formatted: Boolean): Integer;
var
  I, N: Integer;
begin
  if Layout = tlTop then
  begin
    Result := 0;
    Exit;
  end;
  N := 1;
  for I := 1 to Length(Text) do
    if Text[I] = #13 then Inc(N);
  case Layout of
    tlBottom: Result := N * (FFontHeight + FVSpace) - FVSpace;
  else
    Result := OSWGeometry.Round((N * (FFontHeight + FVSpace) - FVSpace) * 0.5);
  end;
end;
{ @end $53C850 }

{ @routine $53C8E0 TOSWCustomBitmapFont_CalcStringCoord }
procedure TOSWCustomBitmapFont.CalcStringCoord(const Text: AnsiString; Position: Integer; var X, Y, StyleIndex: Integer; var Color: TVector; Formatted: Boolean; const Default, Attention, Info, ExtraInfo, Warning: TVector; Alignment: TAlignment; Layout: TOSWTextLayout);
var
  I, Last, W, MatchLen: Integer;
  Font: TOSWCustomBitmapFont;
  TagName, TagArg: AnsiString;
begin
  Font := Self;
  StyleIndex := -1;
  Color := Default;
  X := AlignmentAdjustement(Text, 1, Alignment, Formatted);
  Y := LayoutAdjustement(Text, Layout, Formatted);
  if Text = '' then Exit;
  I := 1;
  if Length(Text) >= Position then Last := Position else Last := Length(Text);
  while I <= Last do
  begin
    if Formatted and (Text[I] = '%') and MatchFormatTagAt(Text, I, MatchLen, TagName, TagArg) then
    begin
      if SameText(StyleTagName, TagName) then
        GetFamilyIndexAndFontByStyle(TagArg, StyleIndex, Font);
      if SameText(ColorTagName, TagName) then
        Color := FormatHexToColor(TagArg, Default, Attention, Info, ExtraInfo, Warning, Color);
      Inc(I, MatchLen);
      Continue;
    end;
    if Text[I] = #13 then
    begin
      X := Font.AlignmentAdjustement(Text, I + 1, Alignment, Formatted);
      W := 0;
      Y := Y - (Font.FFontHeight + Font.FVSpace);
    end
    else if Text[I] = #9 then
    begin
      if Font.GetCharWidth(9) <= 0 then
        W := Font.GetCharWidth(32)
      else
        W := Font.GetCharWidth(9);
    end
    else if Text[I] < #32 then
      W := 0
    else
      W := Font.GetCharWidth(Ord(Text[I]));
    if W > 0 then X := X + W + Font.FHSpace;
    Inc(I);
  end;
end;
{ @end $53C8E0 }

{ @routine $53CBAC TOSWCustomBitmapFont_WrapString }
function TOSWCustomBitmapFont.WrapString(const Text: AnsiString; Width: Integer; Formatted: Boolean): AnsiString;
var
  Font: TOSWCustomBitmapFont;
  I, LineStart, LineLength, BreakLength, BreakPosition, MatchLen: Integer;
  HardBreak: Boolean;
  LineWidth, W: Integer;
  BreakString, TagName, TagArg: AnsiString;
  C: Char;
  CharBytes: Integer;
  BreakChars: TSysCharSet;
{$IFDEF LINUX}
  function CharLength(const S: AnsiString; Index: Integer): Integer;
  begin
    Result := 1;
    if SysLocale.MBCS and (S[Index] in LeadBytes) then
      Result := StrCharLength(PChar(S) + Index - 1);
  end;
{$ENDIF}
begin
  Font := Self;
  Result := '';
  BreakString := #13#10;
  BreakChars := [#9, ' '];
  I := 1;
  LineWidth := 0;
  W := 0;
  LineStart := 1;
  BreakPosition := 0;
  HardBreak := False;
  LineLength := Length(Text);
  BreakLength := Length(BreakString);
  while I <= LineLength do
  begin
    C := Text[I];
    if Formatted and (C = '%') and MatchFormatTagAt(Text, I, MatchLen, TagName, TagArg) then
    begin
      Inc(I, MatchLen);
      if SameText(StyleTagName, TagName) then
        Font := GetFamilyFontByStyle(TagArg);
      Continue;
    end;
    if C = #9 then
    begin
      if Font.GetCharWidth(9) <= 0 then
        W := Font.GetCharWidth(32)
      else
        W := Font.GetCharWidth(9);
    end
    else if C < #32 then
      W := 0
    else
      W := Font.GetCharWidth(Ord(C));
    if W > 0 then LineWidth := LineWidth + W + Font.FHSpace;
    {$IFDEF FPC}
    if SysLocale.MBCS and (C in LeadBytes) then
    {$ELSE}
    if C in LeadBytes then
    {$ENDIF}
    begin
      {$IFDEF FPC}
      CharBytes := 1;
      {$ELSE}
      CharBytes := CharLength(Text, I) - 1;
      {$ENDIF}
      Inc(I, CharBytes);
    end
    else
    begin
      if C = BreakString[1] then
      begin
        HardBreak := StrLComp(Pointer(BreakString), @Text[I], BreakLength) = 0;
        if HardBreak then
        begin
          Inc(I, BreakLength - 1);
          BreakPosition := I;
        end;
      end;
      if not HardBreak and (C in BreakChars) then BreakPosition := I;
    end;
    Inc(I);
    if HardBreak or ((LineWidth > Width) and (BreakPosition > LineStart)) then
    begin
      LineWidth := 0;
      if HardBreak then
        Result := Result + Copy(Text, LineStart, BreakPosition - LineStart + 1)
      else
        Result := Result + Copy(Text, LineStart, BreakPosition - LineStart);
      if (LineStart <= LineLength) and not HardBreak then Result := Result + BreakString;
      Inc(BreakPosition);
      LineStart := BreakPosition;
      I := LineStart;
      HardBreak := False;
    end;
  end;
  Result := Result + Copy(Text, LineStart, MaxInt);
end;
{ @end $53CBAC }

{ @routine $53CF08 TOSWCustomBitmapFont_SetMaxChar }
procedure TOSWCustomBitmapFont.SetMaxChar(Value: Integer);
begin
  if Value < 0 then
    FCharCount := 0
  else
    FCharCount := Value;
  SetLength(FCharacters, FCharCount);
end;
{ @end $53CF08 }

{ @routine $53CF38 TOSWCustomBitmapFont_GetCharInfo }
function TOSWCustomBitmapFont.GetCharInfo(Index: Integer): POSWCharInfo;
begin
  if (Index >= 0) and (Index < FCharCount) then
    Result := @FCharacters[Index]
  else
    Result := nil;
end;
{ @end $53CF38 }

{ @routine $53CF50 TOSWCustomBitmapFont_SetHSpace }
procedure TOSWCustomBitmapFont.SetHSpace(Value: Integer);
begin
  if Value > 0 then
    FHSpace := Value
  else
    FHSpace := 0;
end;
{ @end $53CF50 }

{ @routine $53CF60 TOSWCustomBitmapFont_SetVSpace }
procedure TOSWCustomBitmapFont.SetVSpace(Value: Integer);
begin
  if Value > 0 then
    FVSpace := Value
  else
    FVSpace := 0;
end;
{ @end $53CF60 }

{ @routine $53CF70 TOSWCustomBitmapFont_RegisterUser }
procedure TOSWCustomBitmapFont.RegisterUser(User: TOSWBaseSceneObject);
begin
  FUsers.Add(User);
end;
{ @end $53CF70 }

{ @routine $53CF7C TOSWCustomBitmapFont_UnregisterUser }
procedure TOSWCustomBitmapFont.UnregisterUser(User: TOSWBaseSceneObject);
begin
  FUsers.Remove(User);
end;
{ @end $53CF7C }

{ @routine $53CF88 TOSWCustomBitmapFont_Assign }
procedure TOSWCustomBitmapFont.Assign(Source: TPersistent);
begin
  if Source is TOSWCustomBitmapFont then
    with TOSWCustomBitmapFont(Source) do
  begin
    Self.FHSpace := FHSpace;
    Self.FVSpace := FVSpace;
    Self.FCharCount := FCharCount;
    Self.FCharacters := Copy(FCharacters, 0, Self.FCharCount);
    Self.FFontHeight := FFontHeight;
    Self.FFamily.Assign(FFamily);
    Self.FFontName := FFontName;
  end
  else
    inherited Assign(Source);
end;
{ @end $53CF88 }

function TOSWCustomBitmapFont.GetTextureHeight: Integer;
begin
  Result := FMaterial.GetTexture.FTextureHeight;
end;

function TOSWCustomBitmapFont.GetTextureWidth: Integer;
begin
  Result := FMaterial.GetTexture.FTextureWidth;
end;

function TOSWCustomBitmapFont.GetFamilyFontByIndex(Index: Integer): TOSWCustomBitmapFont;
begin
  if (FFamily <> nil) and (Index >= 0) and (Index < FFamily.Count) then
    Result := FFamily.Get(Index).FFont
  else
    Result := Self;
end;

{ @routine $53CFF8 TOSWCustomBitmapFont_GetFamilyNameByIndex }
function TOSWCustomBitmapFont.GetFamilyNameByIndex(Index: Integer): AnsiString;
begin
  if (FFamily <> nil) and (Index >= 0) and (Index < FFamily.Count) then
    Result := FFamily.Get(Index).FFontName
  else
    Result := Name;
end;
{ @end $53CFF8 }

{ @routine $53D040 TOSWCustomBitmapFont_GetFamilyStyleByIndex }
function TOSWCustomBitmapFont.GetFamilyStyleByIndex(Index: Integer): AnsiString;
begin
  if (FFamily <> nil) and (Index >= 0) and (Index < FFamily.Count) then
    Result := FFamily.Get(Index).FStyleName
  else
    Result := 'default';
end;
{ @end $53D040 }

{ @routine $53D098 TOSWCustomBitmapFont_GetFamilyFontByStyle }
function TOSWCustomBitmapFont.GetFamilyFontByStyle(const Style: AnsiString): TOSWCustomBitmapFont;
var
  I: Integer;
begin
  Result := Self;
  for I := 0 to FFamily.Count - 1 do
    if SameText(Style, FFamily.Get(I).FStyleName) then
    begin
      Result := FFamily.Get(I).FFont;
      Break;
    end;
end;
{ @end $53D098 }

{ @routine $53D0F0 TOSWCustomBitmapFont_GetFamilyIndexByStyle }
function TOSWCustomBitmapFont.GetFamilyIndexByStyle(const Style: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FFamily.Count - 1 do
    if SameText(Style, FFamily.Get(I).FStyleName) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $53D0F0 }

{ @routine $53D13C TOSWCustomBitmapFont_GetFamilyNameByStyle }
function TOSWCustomBitmapFont.GetFamilyNameByStyle(const Style: AnsiString): AnsiString;
var
  I: Integer;
begin
  Result := Name;
  for I := 0 to FFamily.Count - 1 do
    if SameText(Style, FFamily.Get(I).FStyleName) then
    begin
      Result := FFamily.Get(I).FFontName;
      Break;
    end;
end;
{ @end $53D13C }

function TOSWCustomBitmapFont.GetFamilyIndexByFont(Font: TOSWCustomBitmapFont): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FFamily.Count - 1 do
    if Font = FFamily.Get(I).FFont then
    begin
      Result := I;
      Break;
    end;
end;

{ @routine $53D1A0 TOSWCustomBitmapFont_GetFamilyIndexAndFontByStyle }
procedure TOSWCustomBitmapFont.GetFamilyIndexAndFontByStyle(const Style: AnsiString; var Index: Integer; var Font: TOSWCustomBitmapFont);
var
  I: Integer;
begin
  Index := -1;
  Font := Self;
  for I := 0 to FFamily.Count - 1 do
    if SameText(Style, FFamily.Get(I).FStyleName) then
    begin
      Index := I;
      Font := FFamily.Get(I).FFont;
      Break;
    end;
end;
{ @end $53D1A0 }

{ @routine $53D3B8 TOSWCustomBitmapFont_RenderString }
procedure TOSWCustomBitmapFont.RenderString(var RCI: TRenderContextInfo; const Text: AnsiString; Alignment: TAlignment; Layout: TOSWTextLayout; const BaseColor: TVector; Formatted: Boolean; const Attention, Info, ExtraInfo, Warning: TVector; Position: PVector; OnGlyph: TFontRenderCharCallBack);
// @nested $53D210 AlignmentAdjustement
  function AlignmentAdjustement(P: Integer; Font: TOSWCustomBitmapFont): Single; // @addr $53D210
  var
    N: Integer;
  begin
    if Alignment = taLeftJustify then
    begin
      Result := 0;
      Exit;
    end;
    N := 0;
    while (P <= Length(Text)) and (Text[P] <> #13) do
    begin
      Inc(P);
      Inc(N);
    end;
    case Alignment of
      taRightJustify: Result := -Font.CalcStringWidth(Copy(Text, P - N, N), Formatted);
    else
      Result := OSWGeometry.Round(-Font.CalcStringWidth(Copy(Text, P - N, N), Formatted) * 0.5);
    end;
  end;

  // @nested $53D314 LayoutAdjustement
  function LayoutAdjustement(Font: TOSWCustomBitmapFont): Single; // @addr $53D314
  var
    I, N: Integer;
  begin
    if Layout = tlTop then
    begin
      Result := 0;
      Exit;
    end;
    N := 1;
    for I := 1 to Length(Text) do
      if Text[I] = #13 then Inc(N);
    case Layout of
      tlBottom: Result := N * (Font.FFontHeight + Font.FVSpace) - Font.FVSpace;
    else
      Result := OSWGeometry.Round((N * (Font.FFontHeight + Font.FVSpace) - Font.FVSpace) * 0.5);
    end;
  end;

var
  I, Last, MatchLen: Integer;
  TopLeft, BottomRight: TTexPoint;
  Pen, UpperLeft, LowerRight: TVector;
  DeltaV, SpaceWidth: Single;
  C: Char;
  Font, NewFont: TOSWCustomBitmapFont;
  Color: TVector;
  Glyph: POSWCharInfo;
  TagName, TagArg: AnsiString;
  ColorDirty: Boolean;
begin
  if Text = '' then Exit;
  Font := Self;
  Color := BaseColor;
  if Assigned(Position) then
    MakePoint(Pen, Position^[0] + AlignmentAdjustement(1, Font),
      Position^[1] + LayoutAdjustement(Font), 0)
  else
    MakePoint(Pen, AlignmentAdjustement(1, Font), LayoutAdjustement(Font), 0);
  DeltaV := -(Font.FFontHeight + Font.FVSpace);
  SpaceWidth := Font.GetCharWidth(32);
  if Formatted and (ColorStack <> nil) then
    ColorStack.Clear;
  Font.FMaterial.Apply(RCI);
  glColor4fv(@Color);
  ColorDirty := False;
  glBegin(7);
  I := 1;
  Last := Length(Text);
  while I <= Last do
  begin
    C := Text[I];
    if Formatted and (C = '%') and MatchFormatTagAt(Text, I, MatchLen, TagName, TagArg) then
    begin
      if SameText(StyleTagName, TagName) then
      begin
        NewFont := GetFamilyFontByStyle(TagArg);
        if Font <> NewFont then
        begin
          glEnd;
          Font.FMaterial.UnApply(RCI);
          Font := NewFont;
          DeltaV := -(Font.FFontHeight + Font.FVSpace);
          SpaceWidth := Font.GetCharWidth(32);
          Font.FMaterial.Apply(RCI);
          glColor4fv(@Color);
          ColorDirty := False;
          glBegin(7);
        end;
      end
      else if SameText(ColorTagName, TagName) then
      begin
        Color := FormatHexToColor(TagArg, BaseColor, Attention, Info, ExtraInfo, Warning, Color);
        Color[3] := BaseColor[3];
        ColorDirty := True;
      end;
      Inc(I, MatchLen);
    end
    else
    begin
      Glyph := Font.GetCharInfo(Ord(C));
      case C of
        #0..#8, #10..#12, #14..#31: ;
        #13:
          begin
            if Assigned(Position) then
              Pen[0] := Position^[0] + AlignmentAdjustement(I + 1, Font)
            else
              Pen[0] := AlignmentAdjustement(I + 1, Font);
            Pen[1] := Pen[1] + DeltaV;
          end;
        #9, ' ':
          begin
            Pen[0] := Pen[0] + SpaceWidth;
            if Assigned(OnGlyph) then OnGlyph(Self, I, Glyph, Pen);
          end;
      else
        if not Assigned(Glyph) then
        begin
          Inc(I);
          Continue;
        end;
        UpperLeft := Pen;
        UpperLeft[0] := UpperLeft[0] - Glyph.OffsX;
        UpperLeft[1] := UpperLeft[1] - Glyph.OffsY;
        LowerRight := UpperLeft;
        LowerRight[0] := LowerRight[0] + Glyph.PixelW;
        LowerRight[1] := LowerRight[1] - Glyph.PixelH;
        Font.GetCharTexCoords(C, TopLeft, BottomRight);
        if Formatted and (ColorDirty or Assigned(OnGlyph)) then
        begin
          glColor4fv(@Color);
          ColorDirty := False;
        end;
        glTexCoord2fv(@TopLeft);
        glVertex4fv(@UpperLeft);
        glTexCoord2f(TopLeft.S, BottomRight.T);
        glVertex2f(UpperLeft[0], LowerRight[1]);
        glTexCoord2fv(@BottomRight);
        glVertex4fv(@LowerRight);
        glTexCoord2f(BottomRight.S, TopLeft.T);
        glVertex2f(LowerRight[0], UpperLeft[1]);
        if Glyph.Width > 0 then Pen[0] := Pen[0] + Glyph.Width + Font.FHSpace;
        if Assigned(OnGlyph) then OnGlyph(Self, I, Glyph, Pen);
      end;
      Inc(I);
    end;
  end;
  glEnd;
  Font.FMaterial.UnApply(RCI);
end;
{ @end $53D3B8 }

procedure TOSWCustomBitmapFont.TextOut(var RCI: TRenderContextInfo; X, Y: Single;
  const Text: AnsiString; const Color: TVector); // @identity TextOutVector
var
  Position: TVector;
begin
  Position[0] := X;
  Position[1] := Y;
  Position[2] := 0;
  Position[3] := 1;
  RenderString(RCI, Text, taLeftJustify, tlTop, Color, False, Color, Color,
    Color, Color, @Position, nil);
end;

procedure TOSWCustomBitmapFont.TextOut(var RCI: TRenderContextInfo; X, Y: Single;
  const Text: AnsiString; Color: TColor); // @identity TextOutColor
begin
  TextOut(RCI, X, Y, Text, ConvertWinColor(Color, 1));
end;

{ @routine $53D8D8 TOSWCustomBitmapFont_GetCharTexCoords }
procedure TOSWCustomBitmapFont.GetCharTexCoords(C: Char; var TopLeft, BottomRight: TTexPoint);
var
  Rect: PVector;
begin
  if Ord(C) < FCharCount then
  begin
    Rect := @FCharacters[Ord(C)].Rect;
    TopLeft.S := Rect^[0];
    TopLeft.T := Rect^[1];
    BottomRight.S := Rect^[2];
    BottomRight.T := Rect^[3];
  end
  else
  begin
    TopLeft.S := 0;
    TopLeft.T := 0;
    BottomRight.S := 0;
    BottomRight.T := 0;
  end;
end;
{ @end $53D8D8 }

{ @routine $53D928 TOSWCustomBitmapFont_InvalidateUsers }
procedure TOSWCustomBitmapFont.InvalidateUsers;
var
  I: Integer;
begin
  for I := FUsers.Count - 1 downto 0 do
    TOSWBaseSceneObject(FUsers[I]).NotifyChange(Self);
end;
{ @end $53D928 }

{ @routine $53D954 TOSWFlatText_Create }
constructor TOSWFlatText.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FModulateColor := TOSWColor.CreateInitialized(Self, clrWhite, nil);
end;
{ @end $53D954 }

{ @routine $53D9B8 TOSWFlatText_Destroy }
destructor TOSWFlatText.Destroy;
begin
  ModulateColor.Free;
  SetBitmapFont(nil);
  inherited Destroy;
end;
{ @end $53D9B8 }

{ @routine $53D9F4 TOSWFlatText_Notification }
procedure TOSWFlatText.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = BitmapFont) then SetBitmapFont(nil);
  inherited Notification(AComponent, Operation);
end;
{ @end $53D9F4 }

{ @routine $53DA24 TOSWFlatText_SetBitmapFont }
procedure TOSWFlatText.SetBitmapFont(const Value: TOSWCustomBitmapFont);
begin
  if Value <> FBitmapFont then
  begin
    if FBitmapFont <> nil then FBitmapFont.UnregisterUser(Self);
    FBitmapFont := Value;
    if FBitmapFont <> nil then
    begin
      FBitmapFont.RegisterUser(Self);
      FBitmapFont.FreeNotification(Self);
    end;
    StructureChanged;
  end;
end;
{ @end $53DA24 }

{ @routine $53DA6C TOSWFlatText_SetText }
procedure TOSWFlatText.SetText(const Value: AnsiString);
begin
  FText := Value;
  StructureChanged;
end;
{ @end $53DA6C }

{ @routine $53DA8C TOSWFlatText_SetAlignment }
procedure TOSWFlatText.SetAlignment(const Value: TAlignment);
begin
  FAlignment := Value;
  StructureChanged;
end;
{ @end $53DA8C }

{ @routine $53DA9C TOSWFlatText_SetLayout }
procedure TOSWFlatText.SetLayout(const Value: TOSWTextLayout);
begin
  FLayout := Value;
  StructureChanged;
end;
{ @end $53DA9C }

{ @routine $53DAAC TOSWFlatText_SetModulateColor }
procedure TOSWFlatText.SetModulateColor(const Value: TOSWColor);
begin
  FModulateColor.Assign(Value);
end;
{ @end $53DAAC }

{ @routine $53DAB8 TOSWFlatText_SetOptions }
procedure TOSWFlatText.SetOptions(const Value: TOSWFlatTextOptions);
begin
  if Value <> FOptions then
  begin
    FOptions := Value;
    StructureChanged;
  end;
end;
{ @end $53DAB8 }

{ @routine $53DAE0 TOSWFlatText_DoRender }
procedure TOSWFlatText.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  CullEnabled, BlendEnabled: Boolean;
  FrontMode, BackMode: Cardinal;
  BlendSource: TBlendFunction;
  BlendDest: TDstBlendFunction;
begin
  if Assigned(BitmapFont) and (Text <> '') then
  begin
    FrontMode := RCI.States.FrontPolygonMode;
    BackMode := RCI.States.BackPolygonMode;
    RCI.States.SetGLPolygonMode($0408, $1B02);
    if ModulateColor.Channels[3] <> 1 then
    begin
      BlendEnabled := stBlend in RCI.States.EnabledStates;
      RCI.States.SetGLState(stBlend);
      BlendSource := RCI.States.BlendSourceAlpha;
      BlendDest := RCI.States.BlendDestinationAlpha;
      RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
    end;
    if ftoTwoSided in Options then
    begin
      CullEnabled := stCullFace in RCI.States.EnabledStates;
      RCI.States.UnSetGLState(stCullFace);
    end;
    BitmapFont.RenderString(RCI, Text, Alignment, Layout, ModulateColor.Channels,
      False, ModulateColor.Channels, ModulateColor.Channels, ModulateColor.Channels,
      ModulateColor.Channels, PVector(FPosition.AsAddress), nil);
    if ftoTwoSided in Options then RCI.States.SetGLState(stCullFace, CullEnabled);
    if ModulateColor.Channels[3] <> 1 then
    begin
      RCI.States.SetGLState(stBlend, BlendEnabled);
      RCI.States.SetBlendFunc(BlendSource, BlendDest);
    end;
    RCI.States.SetGLPolygonMode($0404, FrontMode);
    RCI.States.SetGLPolygonMode($0405, BackMode);
  end;
  if GetCount > 0 then Self.RenderChildren(0, GetCount - 1, RCI);
end;
{ @end $53DAE0 }

{ @routine $53DC74 TOSWBitmapFont_Create }
constructor TOSWBitmapFont.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;
{ @end $53DC74 }

{ @routine $53DCAC TOSWBitmapFont_Assign }
procedure TOSWBitmapFont.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  InvalidateUsers;
end;
{ @end $53DCAC }

procedure TOSWBitmapFont.ReleaseFont;
begin
  FMaterial.GetTexture.DestroyHandles;
end;

initialization
  StyleTagName := 'style';
  ColorTagName := 'color';
  HrefTagName := 'href';
  EndHrefTagName := 'h';
  AttentionTagName := 'attention';
  InfoTagName := 'info';
  ExtraInfoTagName := 'extrainfo';
  WarningTagName := 'warning';
  DefaultTagName := 'default';
  IgnoreTagName := 'ignore';
  RestoreTagName := 'restore';
  ColorStack := TVectorList.Create;
finalization
  ColorStack.Free;
end.
