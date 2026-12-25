unit OSWBitmapFont;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWGeometry, OSWMisc, OSWPersistentClasses, OSWTexture, OSWCrossPlatform, OSWScene;

type
  TFontFamilyMember = class;
  TFontFamily = class;
  TOSWCustomBitmapFont = class;
  TOSWBitmapFont = class;
  TOSWFlatText = class;
  POSWCharInfo = ^TOSWCharInfo;
  TOSWFlatTextOption = (ftoTwoSided);
  TOSWFlatTextOptions = set of TOSWFlatTextOption;
  TOSWCharInfo = record
    Field0: Integer;
    Field1: TVector;
    Field2: Integer;
    Field3: Integer;
    Field4: Integer;
    Field5: Integer;
  end;

  { InstanceSize 16 }
  TFontFamilyMember = class(TObject)
  public
    FFontName: string; // +4
    FStyleName: string; // +8
    FFont: TOSWUpdateAbleComponent; // +C
    property Font: TOSWUpdateAbleComponent read FFont write FFont;
    property FontName: string read FFontName write FFontName;
    property StyleName: string read FStyleName write FStyleName;
  end;

  { InstanceSize 12 }
  TFontFamily = class(TObject)
  public
    FFont: TOSWUpdateAbleComponent; // +4
    FMembers: TPersistentObjectList; // +8
    constructor Create(ACustomBitmapFont: TOSWCustomBitmapFont); // @0054EF30
    destructor Destroy; override; // @0054EF70
    procedure Assign(Source: TFontFamily); // @0054EFA4
    function Get(Index: Integer): TFontFamilyMember; // @0054F01C
    function Count: Integer; // @0054F030
    function Add: TFontFamilyMember; // @0054F038
    procedure Clear; // @0054F068
    property Items[Index: Integer]: TFontFamilyMember read Get; default;
    property Font: TOSWUpdateAbleComponent read FFont write FFont; // ?
    property Members: TPersistentObjectList read FMembers write FMembers; // ?
  end;

  { InstanceSize 84 }
  TOSWCustomBitmapFont = class(TOSWUpdateAbleComponent)
  public
    FMaterial: TOSWMaterial; // +30
    FHSpace: Integer; // +34
    FVSpace: Integer; // +38
    FUsers: TList; // +3C
    FGlyphs: Pointer; // +40
    FGlyphCount: Integer; // +44
    FCharHeight: Integer; // +48
    FFamily: TFontFamily; // +4C
    F50: string; // +50
    constructor Create(AOwner: TComponent); override; // @0054F074
    destructor Destroy; override; // @0054F0FC
    function GetCharOffsetx(Index: Integer): Integer; // @0054F13C
    procedure SetCharOffsetx(Index, Value: Integer); // @0054F150
    function GetCharWidth(Index: Integer): Integer; // @0054F164
    procedure SetCharWidth(Index, Value: Integer); // @0054F178
    function CalcStringWidth(const S: string; ParseTags: Boolean): Integer; // @0054F18C
    procedure CalcStringRect(const S: string; var Index, Index2: Integer; ParseTags: Boolean); // @0054F37C
    function AlignmentAdjustemEnt(const S: string; Index: Integer; Alignment: TAlignment; ParseTags: Boolean): Integer; // @0054F598
    function LayoutAdjustemEnt(const S: string; Layout: TOSWTextLayout; ParseTags: Boolean): Integer; // @0054F674
    procedure CalcStringCoord(const AValue: string; Len: Integer; var AValue2, AValue3, FontIndex: Integer; var Color: TRect; ParseTags: Boolean; const DefColor: TRect; AValue4, P18, P14, P10: Integer; Alignment, Layout: Boolean); // @0054F704
    function WrapString(const S: string; Index: Integer; Value: Boolean): string; // @0054F9D0
    procedure SetMaxChar(Value: Integer); // @0054FD2C
    function GetCharInfo(Index: Integer): POSWCharInfo; // @0054FD5C
    procedure SethSpace(Value: Integer); // @0054FD74
    procedure SetvSpace(Value: Integer); // @0054FD84
    procedure RegisterUser(AObject: TOSWBaseSceneObject); virtual; // @0054FD94
    procedure UnRegisterUser(AObject: TOSWBaseSceneObject); virtual; // @0054FDA0
    procedure Assign(Source: TPersistent); override; // @0054FDAC
    function GetTextureHeight: Integer;
    function GetTextureWidth: Integer;
    function GetFamilyFontByIndex(Index: Integer): TOSWCustomBitmapFont;
    function GetFamilyNameByIndex(Index: Integer): string; // @0054FE1C
    function GetFamilyStyleByIndex(Index: Integer): string; // @0054FE64
    function GetFamilyFontByStyle(const Style: string): TOSWCustomBitmapFont; // @0054FEBC
    function GetFamilyIndexByStyle(const Style: string): Integer; // @0054FF14
    function GetFamilyNameByStyle(const Style: string): string; // @0054FF60
    function GetFamilyIndexByFont(ACustomBitmapFont: TOSWCustomBitmapFont): Integer;
    procedure GetFamilyIndexAndFontByStyle(const Style: string; var Index: Integer; var Font: TOSWCustomBitmapFont); // @0054FFC4
    procedure TextOut(const AValue: TRenderContextInfo; Value, Value2: Single; const S: string; const V: TVector);
    procedure GetCharTexCoords(AValue: Char; var R1, R2: TTexPoint); // @005506FC
    procedure InvalidateUsers; // @0055074C
    property MaxChar: Integer read FGlyphCount write SetMaxChar;
    property CharOffsetx[Index: Integer]: Integer read GetCharOffsetx write SetCharOffsetx;
    property CharWidth[Index: Integer]: Integer read GetCharWidth write SetCharWidth;
    property GlyphRecord[Index: Integer]: POSWCharInfo read GetCharInfo; // ?
    property FamilyNameByIndex[Index: Integer]: string read GetFamilyNameByIndex; // ?
    property FamilyStyleByIndex[Index: Integer]: string read GetFamilyStyleByIndex; // ?
    property FamilyFontByStyle[const Style: string]: TOSWCustomBitmapFont read GetFamilyFontByStyle; // ?
    property FamilyIndexByStyle[const Style: string]: Integer read GetFamilyIndexByStyle; // ?
    property FamilyNameByStyle[const Style: string]: string read GetFamilyNameByStyle; // ?
    property CharHeight: Integer read FCharHeight write FCharHeight;
    property Family: TFontFamily read FFamily write FFamily;
    property FamilyList: TFontFamily read FFamily write FFamily;
    property Field50: string read F50 write F50;
    property GlyphCount: Integer read FGlyphCount write SetMaxChar;
    property Glyphs: Pointer read FGlyphs write FGlyphs;
    property HSpace: Integer read FHSpace write SethSpace;
    property Material: TOSWMaterial read FMaterial write FMaterial;
    property Users: TList read FUsers write FUsers; // ?
    property VSpace: Integer read FVSpace write SetvSpace;
  end;

  { InstanceSize 84 }
  TOSWBitmapFont = class(TOSWCustomBitmapFont)
  public
    procedure SetHSpace(Value: Integer); // @0054FD74
    procedure SetVSpace(Value: Integer); // @0054FD84
    constructor Create(AOwner: TComponent); override; // @00550A98
    procedure Assign(Source: TPersistent); override; // @00550AD0
    procedure ReleaseFont;
  end;

  { InstanceSize 188 }
  TOSWFlatText = class(TOSWImmaterialSceneObject)
  public
    FBitmapFont: TOSWBitmapFont; // +A8
    FText: string; // +AC
    FAlignment: TAlignment; // +B0
    FLayout: TOSWTextLayout; // +B1
    FModulateColor: TOSWColor; // +B4
    FOptions: TOSWFlatTextOptions; // +B8
    constructor Create(AOwner: TComponent); override; // @00550778
    destructor Destroy; override; // @005507DC
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @00550818
    procedure SetBitmapFont(Value: TOSWCustomBitmapFont); // @00550848
    procedure SetText(const Value: string); // @00550890
    procedure SetAlignment(Value: TAlignment); // @005508B0
    procedure SetLayout(Value: TOSWTextLayout); // @005508C0
    procedure SetModulateColor(Value: TOSWColor); // @005508D0
    procedure SetOptions(Value: TOSWFlatTextOptions); // @005508DC
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @00550904
    property BitmapFont: TOSWCustomBitmapFont write SetBitmapFont;
    property Text: string read FText write SetText;
    property Alignment: TAlignment read FAlignment write SetAlignment;
    property Layout: TOSWTextLayout read FLayout write SetLayout;
    property ModulateColor: TOSWColor read FModulateColor write SetModulateColor;
    property Options: TOSWFlatTextOptions read FOptions write SetOptions;
  end;

function GetFormatSyntaxTagStyle: string; // @0054E0E4
procedure SetFormatSyntaxTagStyle(const Value: string); // @0054E0F8
function GetFormatSyntaxTagColor: string; // @0054E10C
procedure SetFormatSyntaxTagColor(const Value: string); // @0054E120
function GetFormatSyntaxTagRefOpen: string; // @0054E134
procedure SetFormatSyntaxTagRefOpen(const Value: string); // @0054E148
function GetFormatSyntaxTagRefClose: string; // @0054E15C
procedure SetFormatSyntaxTagRefClose(const Value: string); // @0054E170
function GetFormatSyntaxArgAttention: string; // @0054E184
procedure SetFormatSyntaxArgAttention(const Value: string); // @0054E198
function GetFormatSyntaxArgInfo: string; // @0054E1AC
procedure SetFormatSyntaxArgInfo(const Value: string); // @0054E1C0
function GetFormatSyntaxArgExtraInfo: string; // @0054E1D4
procedure SetFormatSyntaxArgExtraInfo(const Value: string); // @0054E1E8
function GetFormatSyntaxArgWarning: string; // @0054E1FC
procedure SetFormatSyntaxArgWarning(const Value: string); // @0054E210
function GetFormatSyntaxArgDefault: string; // @0054E224
procedure SetFormatSyntaxArgDefault(const Value: string); // @0054E238
function GetFormatSyntaxArgIgnore: string; // @0054E24C
procedure SetFormatSyntaxArgIgnore(const Value: string); // @0054E260
function GetFormatSyntaxArgRestore: string; // @0054E274
procedure SetFormatSyntaxArgRestore(const Value: string); // @0054E288
function FormatPosToTextPos(const S: string; Len: Integer): Integer; // @0054E29C
function FormatRefCount(const S: string): Integer; // @0054E3BC
function FormatRefData(const val: string; const refind: Integer; var refpos: Integer; var refarg, refval: string): Boolean; // @0054E498
function FormatTagData(const val: string; const tagind: Integer; var tag: string; var tagpos, taglen: Integer; var tagarg: string): Boolean; // @0054E698
function FormatTagCount(const S, Name: string): Integer; overload; // @0054E8D0 ?
function FormatTagCount(const S: string; var Index, Index2, Index3: Integer; var Res: string): Integer; overload; // @0054E9C8
function FormatStyleTagCount(const S: string): Integer; // @0054EB78
function FormatColorTagCount(const S: string): Integer; // @0054EB84
function FormatGetJustTextWithoutTags(const S, S2: string): string; // @0054EB90 ?
function FormatIgnoreColor(const Cur: TVector): TVector; // @0054EED4
function FormatRestoreColor(const Cur: TVector): TVector; // @0054EF04

implementation

constructor TFontFamily.Create(ACustomBitmapFont: TOSWCustomBitmapFont); {@0054EF30}
begin
end;

destructor TFontFamily.Destroy; {@0054EF70}
begin
end;

procedure TFontFamily.Assign(Source: TFontFamily); {@0054EFA4}
begin
end;

function TFontFamily.Get(Index: Integer): TFontFamilyMember; {@0054F01C}
begin
end;

function TFontFamily.Count: Integer; {@0054F030}
begin
end;

function TFontFamily.Add: TFontFamilyMember; {@0054F038}
begin
end;

procedure TFontFamily.Clear; {@0054F068}
begin
end;

constructor TOSWCustomBitmapFont.Create(AOwner: TComponent); {@0054F074}
begin
end;

destructor TOSWCustomBitmapFont.Destroy; {@0054F0FC}
begin
end;

function TOSWCustomBitmapFont.GetCharOffsetx(Index: Integer): Integer; {@0054F13C}
begin
end;

procedure TOSWCustomBitmapFont.SetCharOffsetx(Index, Value: Integer); {@0054F150}
begin
end;

function TOSWCustomBitmapFont.GetCharWidth(Index: Integer): Integer; {@0054F164}
begin
end;

procedure TOSWCustomBitmapFont.SetCharWidth(Index, Value: Integer); {@0054F178}
begin
end;

function TOSWCustomBitmapFont.CalcStringWidth(const S: string; ParseTags: Boolean): Integer; {@0054F18C}
begin
end;

procedure TOSWCustomBitmapFont.CalcStringRect(const S: string; var Index, Index2: Integer; ParseTags: Boolean); {@0054F37C}
begin
end;

function TOSWCustomBitmapFont.AlignmentAdjustemEnt(const S: string; Index: Integer; Alignment: TAlignment; ParseTags: Boolean): Integer; {@0054F598}
begin
end;

function TOSWCustomBitmapFont.LayoutAdjustemEnt(const S: string; Layout: TOSWTextLayout; ParseTags: Boolean): Integer; {@0054F674}
begin
end;

procedure TOSWCustomBitmapFont.CalcStringCoord(const AValue: string; Len: Integer; var AValue2, AValue3, FontIndex: Integer; var Color: TRect; ParseTags: Boolean; const DefColor: TRect; AValue4, P18, P14, P10: Integer; Alignment, Layout: Boolean); {@0054F704}
begin
end;

function TOSWCustomBitmapFont.WrapString(const S: string; Index: Integer; Value: Boolean): string; {@0054F9D0}
begin
end;

procedure TOSWCustomBitmapFont.SetMaxChar(Value: Integer); {@0054FD2C}
begin
end;

function TOSWCustomBitmapFont.GetCharInfo(Index: Integer): POSWCharInfo; {@0054FD5C}
begin
end;

procedure TOSWCustomBitmapFont.SethSpace(Value: Integer); {@0054FD74}
begin
end;

procedure TOSWCustomBitmapFont.SetvSpace(Value: Integer); {@0054FD84}
begin
end;

procedure TOSWCustomBitmapFont.RegisterUser(AObject: TOSWBaseSceneObject); {@0054FD94}
begin
end;

procedure TOSWCustomBitmapFont.UnRegisterUser(AObject: TOSWBaseSceneObject); {@0054FDA0}
begin
end;

procedure TOSWCustomBitmapFont.Assign(Source: TPersistent); {@0054FDAC}
begin
end;

function TOSWCustomBitmapFont.GetTextureHeight: Integer;
begin
end;

function TOSWCustomBitmapFont.GetTextureWidth: Integer;
begin
end;

function TOSWCustomBitmapFont.GetFamilyFontByIndex(Index: Integer): TOSWCustomBitmapFont;
begin
end;

function TOSWCustomBitmapFont.GetFamilyNameByIndex(Index: Integer): string; {@0054FE1C}
begin
end;

function TOSWCustomBitmapFont.GetFamilyStyleByIndex(Index: Integer): string; {@0054FE64}
begin
end;

function TOSWCustomBitmapFont.GetFamilyFontByStyle(const Style: string): TOSWCustomBitmapFont; {@0054FEBC}
begin
end;

function TOSWCustomBitmapFont.GetFamilyIndexByStyle(const Style: string): Integer; {@0054FF14}
begin
end;

function TOSWCustomBitmapFont.GetFamilyNameByStyle(const Style: string): string; {@0054FF60}
begin
end;

function TOSWCustomBitmapFont.GetFamilyIndexByFont(ACustomBitmapFont: TOSWCustomBitmapFont): Integer;
begin
end;

procedure TOSWCustomBitmapFont.GetFamilyIndexAndFontByStyle(const Style: string; var Index: Integer; var Font: TOSWCustomBitmapFont); {@0054FFC4}
begin
end;

procedure TOSWCustomBitmapFont.TextOut(const AValue: TRenderContextInfo; Value, Value2: Single; const S: string; const V: TVector);
begin
end;

procedure TOSWCustomBitmapFont.GetCharTexCoords(AValue: Char; var R1, R2: TTexPoint); {@005506FC}
begin
end;

procedure TOSWCustomBitmapFont.InvalidateUsers; {@0055074C}
begin
end;

procedure TOSWBitmapFont.SetHSpace(Value: Integer); {@0054FD74}
begin
end;

procedure TOSWBitmapFont.SetVSpace(Value: Integer); {@0054FD84}
begin
end;

constructor TOSWBitmapFont.Create(AOwner: TComponent); {@00550A98}
begin
end;

procedure TOSWBitmapFont.Assign(Source: TPersistent); {@00550AD0}
begin
end;

procedure TOSWBitmapFont.ReleaseFont;
begin
  Material.Texture.DestroyHandles;
end;

constructor TOSWFlatText.Create(AOwner: TComponent); {@00550778}
begin
end;

destructor TOSWFlatText.Destroy; {@005507DC}
begin
end;

procedure TOSWFlatText.Notification(AComponent: TComponent; Operation: TOperation); {@00550818}
begin
end;

procedure TOSWFlatText.SetBitmapFont(Value: TOSWCustomBitmapFont); {@00550848}
begin
end;

procedure TOSWFlatText.SetText(const Value: string); {@00550890}
begin
end;

procedure TOSWFlatText.SetAlignment(Value: TAlignment); {@005508B0}
begin
end;

procedure TOSWFlatText.SetLayout(Value: TOSWTextLayout); {@005508C0}
begin
end;

procedure TOSWFlatText.SetModulateColor(Value: TOSWColor); {@005508D0}
begin
end;

procedure TOSWFlatText.SetOptions(Value: TOSWFlatTextOptions); {@005508DC}
begin
end;

procedure TOSWFlatText.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@00550904}
begin
end;

function GetFormatSyntaxTagStyle: string; {@0054E0E4}
begin
end;

procedure SetFormatSyntaxTagStyle(const Value: string); {@0054E0F8}
begin
end;

function GetFormatSyntaxTagColor: string; {@0054E10C}
begin
end;

procedure SetFormatSyntaxTagColor(const Value: string); {@0054E120}
begin
end;

function GetFormatSyntaxTagRefOpen: string; {@0054E134}
begin
end;

procedure SetFormatSyntaxTagRefOpen(const Value: string); {@0054E148}
begin
end;

function GetFormatSyntaxTagRefClose: string; {@0054E15C}
begin
end;

procedure SetFormatSyntaxTagRefClose(const Value: string); {@0054E170}
begin
end;

function GetFormatSyntaxArgAttention: string; {@0054E184}
begin
end;

procedure SetFormatSyntaxArgAttention(const Value: string); {@0054E198}
begin
end;

function GetFormatSyntaxArgInfo: string; {@0054E1AC}
begin
end;

procedure SetFormatSyntaxArgInfo(const Value: string); {@0054E1C0}
begin
end;

function GetFormatSyntaxArgExtraInfo: string; {@0054E1D4}
begin
end;

procedure SetFormatSyntaxArgExtraInfo(const Value: string); {@0054E1E8}
begin
end;

function GetFormatSyntaxArgWarning: string; {@0054E1FC}
begin
end;

procedure SetFormatSyntaxArgWarning(const Value: string); {@0054E210}
begin
end;

function GetFormatSyntaxArgDefault: string; {@0054E224}
begin
end;

procedure SetFormatSyntaxArgDefault(const Value: string); {@0054E238}
begin
end;

function GetFormatSyntaxArgIgnore: string; {@0054E24C}
begin
end;

procedure SetFormatSyntaxArgIgnore(const Value: string); {@0054E260}
begin
end;

function GetFormatSyntaxArgRestore: string; {@0054E274}
begin
end;

procedure SetFormatSyntaxArgRestore(const Value: string); {@0054E288}
begin
end;

function FormatPosToTextPos(const S: string; Len: Integer): Integer; {@0054E29C}
begin
end;

function FormatRefCount(const S: string): Integer; {@0054E3BC}
begin
end;

function FormatRefData(const val: string; const refind: Integer; var refpos: Integer; var refarg, refval: string): Boolean; {@0054E498}
begin
end;

function FormatTagData(const val: string; const tagind: Integer; var tag: string; var tagpos, taglen: Integer; var tagarg: string): Boolean; {@0054E698}
begin
end;

function FormatTagCount(const S, Name: string): Integer; {@0054E8D0}
begin
end;

function FormatTagCount(const S: string; var Index, Index2, Index3: Integer; var Res: string): Integer; {@0054E9C8}
begin
end;

function FormatStyleTagCount(const S: string): Integer; {@0054EB78}
begin
end;

function FormatColorTagCount(const S: string): Integer; {@0054EB84}
begin
end;

function FormatGetJustTextWithoutTags(const S, S2: string): string; {@0054EB90}
begin
end;

function FormatIgnoreColor(const Cur: TVector): TVector; {@0054EED4}
begin
end;

function FormatRestoreColor(const Cur: TVector): TVector; {@0054EF04}
begin
end;

end.
