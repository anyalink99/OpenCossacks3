unit OSWSpaceText;
{$I oc3.inc}

{ 3D / 2D outline text (native unit OSWSpaceText, code 0x53EC18..0x541400). Layout from port\decl\OSWSpaceText.pas.
  PORT: TODO partial unit: only what OSWGui calls; the text mesh / font manager routines (0x53EEDC..0x5411EC) are
  not ported yet. TOSWTextAdjust setters written from the disassembly of decomp/game-g/cossacks.exe. }

interface

uses
  Classes, Graphics, OSWScene, OSWVectorTypes, OSWMisc, OSWTexture;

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
    procedure Sub_0053F068(const Text: AnsiString; var W, H: Single);              { text extent }
    procedure Sub_00541270(var rci: TRenderContextInfo; const Text: AnsiString; const Position: TVector);
    procedure Sub_00541310(var rci: TRenderContextInfo; const Text: WideString; const Position: TVector);
  end;

  TOSWSpaceText2D = class(TOSWSpaceText)
  public
    constructor Create(AOwner: TComponent); override;                              { 0x541234 }
  end;

implementation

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

{ 0x53F068 PORT: TODO body missing (402 bytes) }
procedure TOSWSpaceText.Sub_0053F068(const Text: AnsiString; var W, H: Single);
begin
  W := 0;
  H := 0;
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
