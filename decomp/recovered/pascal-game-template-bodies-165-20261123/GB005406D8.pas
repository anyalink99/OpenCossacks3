unit GB005406D8;
interface
uses Windows;
type
TEv1 = procedure(Sender: TObject; var V: Integer) of object;
TC004BF2CC = class(TObject)
  Pad0: Integer;
  F8: Integer;
  PadC: Integer;
  OnGet: TEv1;
  OnSet: TEv1;
  Count: Integer;
  constructor dep_004C05A4;
  procedure dep_004C06C0;
end;
TC0089D1DC = class(TObject)
  constructor dep_0089DD0C;
  procedure dep_0089E0F0(N: Integer);
end;
TC0040AF14 = class(TObject)
  constructor dep_00410DD4(const Msg: string);
end;
TC0042FEE0 = class(TObject)
  constructor dep_00431678;
  procedure dep_00431A74(const S: string);
  procedure dep_00431B18(C: Byte);
  procedure dep_00431A34(H: Integer);
  function dep_00431860: HFONT;
  property Name: string write dep_00431A74;
  property Charset: Byte write dep_00431B18;
  property Height: Integer write dep_00431A34;
  property Handle: HFONT read dep_00431860;
end;
TC00422354 = class(TObject)
  function dep_00424BA4(P: Pointer): Integer;
  function dep_00424DAC(P: Pointer): Integer;
end;
TFontEntry = record
  Name: string;
  Handle: TC004BF2CC;
  Charset: Byte;
  Extrusion: Single;
  Size: Single;
  RefCount: Integer;
  Deviation: Single;
  First: Integer;
  Last: Integer;
  Glyphs: array of TGlyphMetricsFloat;
  Lists: TC0089D1DC;
  Users: TC00422354;

end;
PFontEntry = ^TFontEntry;
TX = class(TC00422354)
  Pad4: array[4..15] of Byte;
  ListBase: Cardinal;
  procedure dep_005405D8(Sender: TObject; var V: Integer);
  procedure dep_005405E0(Sender: TObject; var V: Integer);
  function dep_005405F4(const Name: string; Size: Integer; Charset: Byte; Extrusion, Deviation: Single; First, Last: Integer): PFontEntry;
  function dep_005406C0(E: PFontEntry): Boolean;
  function sub_005406D8(Name: string; Size: Integer; Charset: Byte; Extrusion, Deviation: Single; First, Last: Integer; Owner: Pointer): PFontEntry;
end;
function dep_004A6A5C(X: Single): Integer;
function dep_004AFBB4: Cardinal; stdcall;
function dep_004AFD0C(N: Integer): Cardinal; stdcall;
function dep_004AFF7C(DC: HDC; First, Count, ListBase: DWORD): BOOL; stdcall;
function dep_004AFF84(DC: HDC; First, Count, ListBase: DWORD; Deviation, Extrusion: Single; Format: Integer; P: Pointer): BOOL; stdcall;
function dep_004085F4(DC: HDC; uChar, uFormat: UINT; var GM: TGlyphMetrics; cbBuffer: DWORD; lpvBuffer: Pointer; const Mat: TMat2): DWORD; stdcall;
function dep_004084EC(DC: HDC): HDC; stdcall;
function dep_004086E4(DC: HDC; P: HGDIOBJ): HGDIOBJ; stdcall;
function dep_00408534(DC: HDC): BOOL; stdcall;
implementation
constructor TC004BF2CC.dep_004C05A4; begin end;
procedure TC004BF2CC.dep_004C06C0; begin end;
constructor TC0089D1DC.dep_0089DD0C; begin end;
procedure TC0089D1DC.dep_0089E0F0(N: Integer); begin end;
constructor TC0040AF14.dep_00410DD4(const Msg: string); begin end;
constructor TC0042FEE0.dep_00431678; begin end;
procedure TC0042FEE0.dep_00431A74(const S: string); begin end;
procedure TC0042FEE0.dep_00431B18(C: Byte); begin end;
procedure TC0042FEE0.dep_00431A34(H: Integer); begin end;
function TC0042FEE0.dep_00431860: HFONT; begin Result := 0; end;
function TC00422354.dep_00424BA4(P: Pointer): Integer; begin Result := 0; end;
function TC00422354.dep_00424DAC(P: Pointer): Integer; begin Result := 0; end;
procedure TX.dep_005405D8(Sender: TObject; var V: Integer); begin end;
procedure TX.dep_005405E0(Sender: TObject; var V: Integer); begin end;
function TX.dep_005405F4(const Name: string; Size: Integer; Charset: Byte; Extrusion, Deviation: Single; First, Last: Integer): PFontEntry; begin Result := nil; end;
function TX.dep_005406C0(E: PFontEntry): Boolean; begin Result := False; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_004AFBB4: Cardinal; stdcall; begin Result := 0; end;
function dep_004AFD0C(N: Integer): Cardinal; stdcall; begin Result := 0; end;
function dep_004AFF7C(DC: HDC; First, Count, ListBase: DWORD): BOOL; stdcall; begin Result := False; end;
function dep_004AFF84(DC: HDC; First, Count, ListBase: DWORD; Deviation, Extrusion: Single; Format: Integer; P: Pointer): BOOL; stdcall; begin Result := False; end;
function dep_004085F4(DC: HDC; uChar, uFormat: UINT; var GM: TGlyphMetrics; cbBuffer: DWORD; lpvBuffer: Pointer; const Mat: TMat2): DWORD; stdcall; begin Result := 0; end;
function dep_004084EC(DC: HDC): HDC; stdcall; begin Result := 0; end;
function dep_004086E4(DC: HDC; P: HGDIOBJ): HGDIOBJ; stdcall; begin Result := 0; end;
function dep_00408534(DC: HDC): BOOL; stdcall; begin Result := False; end;
function TX.sub_005406D8(Name: string; Size: Integer; Charset: Byte; Extrusion, Deviation: Single; First, Last: Integer; Owner: Pointer): PFontEntry;
var
  Entry: PFontEntry;
  DC: HDC;
  Font: TC0042FEE0;
  Count: Integer;
  OldFont: HGDIOBJ;
  I: Integer;
  GM: TGlyphMetrics;
  Mat: TMat2;


begin
  Entry := dep_005405F4(Name, Size, Charset, Extrusion, Deviation, First, Last);
  if Entry <> nil then begin
    Inc(Entry.RefCount);
    if Entry.Users.dep_00424DAC(Owner) < 0 then Entry.Users.dep_00424BA4(Owner);
    Result := Entry;
  end else Result := nil;
  if Result <> nil then
    if (Result = nil) or (Result.Handle.F8 <> 0) or dep_005406C0(Result) then Exit;
  Count := Last - First + 1;
  if Entry = nil then begin
    New(Entry);
    Entry.Name := Name;
    Entry.Handle := TC004BF2CC.dep_004C05A4;
    if not dep_005406C0(Entry) then begin
      Entry.Handle.OnGet := dep_005405D8;
      Entry.Handle.OnSet := dep_005405E0;
      Entry.Handle.Count := Count;
    end;
    Entry.Charset := Charset;
    Entry.Extrusion := Extrusion;
    Entry.RefCount := 1;
    Entry.First := First;
    Entry.Last := Last;
    Entry.Deviation := Deviation;
    I := Integer(TC00422354.Create);
    Integer(Entry.Users) := I;
    TC00422354(I * 1).dep_00424BA4(Owner);
    SetLength(Entry.Glyphs, Count);
    Entry.Lists := TC0089D1DC.dep_0089DD0C;
    if dep_005406C0(Entry) then Entry.Lists.dep_0089E0F0(Count)
    else Entry.Lists.dep_0089E0F0(0);
    Entry.Size := Size;
    dep_00424BA4(Entry);
  end;
  if not dep_005406C0(Entry) then begin
    Font := TC0042FEE0.dep_00431678;
    DC := dep_004084EC(0);
    try
      Font.Name := Name;
      Font.Charset := Charset;
      if Entry.Size > 0 then Font.Height := -dep_004A6A5C(Entry.Size);
      OldFont := dep_004086E4(DC, Font.Handle);
      I := dep_004AFD0C(Count);
      ListBase := I;
      if I = 0 then raise TC0040AF14.dep_00410DD4('FontManager: no more display lists available');
      Entry.Handle.dep_004C06C0;
      if Entry.Size > 0 then begin
        Mat.eM11.fract := 0;
        Mat.eM11.value := 1;
        Mat.eM12.fract := 0;
        Mat.eM12.value := 0;
        Mat.eM21.fract := 0;
        Mat.eM21.value := 0;
        Mat.eM22.fract := 0;
        Mat.eM22.value := -1;
        for I := 0 to Count - 1 do begin
          dep_004085F4(DC, I + First, 1, GM, 0, nil, Mat);
          Entry.Glyphs[I].gmfBlackBoxX := GM.gmBlackBoxX;
          Entry.Glyphs[I].gmfBlackBoxY := GM.gmBlackBoxY;
          Entry.Glyphs[I].gmfCellIncX := GM.gmCellIncX;
          Entry.Glyphs[I].gmfCellIncY := GM.gmCellIncY;
          Entry.Glyphs[I].gmfptGlyphOrigin.X := GM.gmptGlyphOrigin.X;
          Entry.Glyphs[I].gmfptGlyphOrigin.Y := GM.gmptGlyphOrigin.Y;
        end;
        dep_004AFBB4;
        if not dep_004AFF7C(DC, First, Count, ListBase) then raise TC0040AF14.dep_00410DD4('FontManager: font creation failed');
      end else begin
        dep_004AFBB4;
        if not dep_004AFF84(DC, First, Count, ListBase, Deviation, Extrusion, 1, Pointer(Entry.Glyphs)) then raise TC0040AF14.dep_00410DD4('FontManager: font creation failed');
      end;
    finally
      dep_004086E4(DC, OldFont);
      Font.Free;
      dep_00408534(DC);
    end;
  end;
  Result := Entry;
end;
end.
