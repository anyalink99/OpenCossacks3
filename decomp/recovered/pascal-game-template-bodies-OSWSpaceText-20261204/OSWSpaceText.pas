unit OSWSpaceText;

{ Source revision of GB005404C8 (game-template-bodies-94-20261123): TFontManager.Destroy (0x5404C8, IDR
  OSWSpaceText.TFontManager.Destroy) in the real unit OSWSpaceText of the OSW fork of GLScene's GLSpaceText. The
  unit's interface types in their native order up to the font entry: the enumerations TSpaceTextCharRange,
  TOSWTextHorzAdjust and TOSWTextVertAdjust (values and EnumUnitName from their TypeInfo 0x53E708, 0x53E768,
  0x53E7B4), the text adjustment TOSWTextAdjust (VMT 0x53E848, size 0x10, parent TPersistent; TypeInfo 0x53E868) and
  the font entry TFontEntry (TypeInfo 0x53E8FC, size 0x30, managed Name at 0 and `.2` at 24). Delphi 7 numbers a
  unit's anonymous types in declaration order starting in the interface; named enumerations take none, every class
  declaration takes one: TOSWTextAdjust `.1`, then the entry's `array of TGlyphMetricsFloat` `.2` (0x53E8D4, element
  size 24, no element TypeInfo). TOSWSpaceText and TOSWSpaceText2D follow natively (VMTs 0x53E96C/0x53EABC) and are
  outside this description; TFontManager (VMT 0x53EBF8, size 0x14, parent TList) is the font cache GLScene declares
  after them.

  Layout of TOSWTextAdjust (published properties of TypeInfo 0x53E868: Horz 4, Vert 5; GLScene's FOnChange at 8):
  GLScene's TGLTextAdjust. Layout of TFontEntry (the accepted font routines 0x5406D8, round 165, and 0x5410D0, round
  173, and this destructor): GLScene's Name 0, FVirtualHandle 4, the font charset 8 (a Byte where GLScene keeps
  the styles), Extrusion C, the font size 10 (Single; the fork's addition), RefCount 14, allowedDeviation 18,
  firstChar/lastChar 1C/20, glyphMetrics 24 (dynamic in the fork, static in GLScene), the per-glyph list handles 28
  (a TPersistentObjectList of context handles, the fork's addition) and FClients 2C (TList). Layout of
  TFontManager: GLScene's FCurrentBase at 10. Names of the fork's additions are invented (they do not reach the
  image).

  Boundaries (placeholders bound to the native bodies, owner decision V1; targets.json): NotifyClients 0x5411A4
  (TFontManager), DestroyHandle 0x4C0710 (OSWContext), GetItems 0x89DF30 and SetItems 0x89E030 (OSWPersistentClasses).
  TList.Get and TList.Destroy are the stock methods. }

interface

uses
  Windows, Classes, OSWContext, OSWPersistentClasses;

type
  TSpaceTextCharRange = (stcrAlphaNum, stcrNumbers, stcrAll, stcrUnicode);
  TOSWTextHorzAdjust = (haLeft, haCenter, haRight);
  TOSWTextVertAdjust = (vaTop, vaCenter, vaBottom);

  TOSWTextAdjust = class(TPersistent)
  private
    FHorz: TOSWTextHorzAdjust;               { 04 }
    FVert: TOSWTextVertAdjust;               { 05 }
    FOnChange: TNotifyEvent;                 { 08 }
  end;

  PFontEntry = ^TFontEntry;
  TFontEntry = record
    Name: string;                            { 00 }
    FVirtualHandle: TOSWVirtualHandle;       { 04 }
    Charset: Byte;                           { 08 }
    Extrusion: Single;                       { 0C }
    Size: Single;                            { 10 }
    RefCount: Integer;                       { 14 }
    allowedDeviation: Single;                { 18 }
    firstChar, lastChar: Integer;            { 1C, 20 }
    glyphMetrics: array of TGlyphMetricsFloat; { 24 }
    FListHandles: TPersistentObjectList;     { 28 }
    FClients: TList;                         { 2C }
  end;

  TFontManager = class(TList)
  private
    FCurrentBase: Integer;                   { 10 }
  protected
    procedure dep_005411A4(Clients: TList);  { NotifyClients }
  public
    destructor Destroy; override;
  end;

implementation

procedure TFontManager.dep_005411A4(Clients: TList); begin end;

{ Frees every entry: its virtual handle, its list handles (each destroyed, freed and cleared), its glyph metrics,
  then notifies its clients and frees the entry's memory. }
destructor TFontManager.Destroy;
var
  I, J: Integer;
begin
  for I := 0 to Count - 1 do
  begin
    PFontEntry(Items[I]).FVirtualHandle.Free;
    for J := 0 to PFontEntry(Items[I]).FListHandles.Count - 1 do
      if PFontEntry(Items[I]).FListHandles[J] <> nil then
      begin
        TOSWContextHandle(PFontEntry(Items[I]).FListHandles[J]).dep_004C0710;
        PFontEntry(Items[I]).FListHandles[J].Free;
        PFontEntry(Items[I]).FListHandles[J] := nil;
      end;
    PFontEntry(Items[I]).glyphMetrics := nil;
    dep_005411A4(PFontEntry(Items[I]).FClients);
    FreeMem(Items[I], SizeOf(TFontEntry));
  end;
  inherited Destroy;
end;

end.
