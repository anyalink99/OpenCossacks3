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
    procedure Sub_0053F068(const Text: AnsiString; var W, H: Single);              { text extent }
    procedure Sub_00541270(var rci: TRenderContextInfo; const Text: AnsiString; const Position: TVector);
    procedure Sub_00541310(var rci: TRenderContextInfo; const Text: WideString; const Position: TVector);
  end;

  TOSWSpaceText2D = class(TOSWSpaceText);

implementation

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
