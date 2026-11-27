unit GB00540DF0;
interface
type
TFixedX = packed record Fract: Word; Value: SmallInt; end;
TMat2X = packed record eM11, eM12, eM21, eM22: TFixedX; end;
TGlyphMetricsX = packed record
  BlackBoxX, BlackBoxY: Cardinal;
  OriginX, OriginY: Integer;
  CellIncX, CellIncY: SmallInt;
end;
TGMF = packed record
  BlackBoxX, BlackBoxY: Single;
  OriginX, OriginY: Single;
  CellIncX, CellIncY: Single;
end;
TGMFArr = array[0..0] of TGMF;
PGMFArr = ^TGMFArr;
TItem = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Cardinal;
  procedure dep_004C06C0;
  procedure dep_004C0710;
end;
TD004C05A4 = class(TObject)
  constructor dep_004C05A4;
end;
TD004C05A4C = class of TD004C05A4;
TList28 = class(TObject)
  function dep_0089DF30(I: Integer): TItem;
  procedure dep_0089E030(I: Integer; O: TObject);
end;
TD00431678 = class(TObject)
  constructor dep_00431678;
  procedure dep_00431A74(const S: AnsiString);
  procedure dep_00431B18(C: Byte);
  procedure dep_00431A34(H: Integer);
  function dep_00431860: Cardinal;
end;
TD00431678C = class of TD00431678;
TFontRec = record
  F0: AnsiString;
  Pad0: array[0..3] of Byte;
  F8: Byte;
  Pad1: array[0..2] of Byte;
  FC: Single;
  F10: Single;
  Pad2: array[0..3] of Byte;
  F18: Single;
  F1C: Integer;
  Pad3: array[0..3] of Byte;
  F24: PGMFArr;
  F28: TList28;
end;
PFontRec = ^TFontRec;
TV = class(TObject)
  procedure sub_00540DF0(P: PFontRec; S: WideString);
end;
var dep_0042FEE0: TD00431678C; dep_004BF33C: TD004C05A4C;
function dep_004084EC(DC: Cardinal): Cardinal; stdcall;
function dep_004086E4(DC, Obj: Cardinal): Cardinal; stdcall;
function dep_00408534(DC: Cardinal): LongBool; stdcall;
function dep_004085FC(DC, Ch, Format: Cardinal; var GM: TGlyphMetricsX; Size: Cardinal; Buf: Pointer; const M: TMat2X): Cardinal; stdcall;
procedure dep_004AFBB4; stdcall;
function dep_004AFF6C(DC, First, Count, ListBase: Cardinal): LongBool; stdcall;
function dep_004AFF74(DC, First, Count, ListBase: Cardinal; Deviation, Extrusion: Single; Format: Integer; GMF: Pointer): LongBool; stdcall;
function dep_004A6A5C(X: Single): Integer;
implementation
procedure TItem.dep_004C06C0; begin end;
procedure TItem.dep_004C0710; begin end;
constructor TD004C05A4.dep_004C05A4; begin end;
function TList28.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure TList28.dep_0089E030(I: Integer; O: TObject); begin end;
constructor TD00431678.dep_00431678; begin end;
procedure TD00431678.dep_00431A74(const S: AnsiString); begin end;
procedure TD00431678.dep_00431B18(C: Byte); begin end;
procedure TD00431678.dep_00431A34(H: Integer); begin end;
function TD00431678.dep_00431860: Cardinal; begin Result := 0; end;
function dep_004084EC(DC: Cardinal): Cardinal; stdcall; begin Result := 0; end;
function dep_004086E4(DC, Obj: Cardinal): Cardinal; stdcall; begin Result := 0; end;
function dep_00408534(DC: Cardinal): LongBool; stdcall; begin Result := False; end;
function dep_004085FC(DC, Ch, Format: Cardinal; var GM: TGlyphMetricsX; Size: Cardinal; Buf: Pointer; const M: TMat2X): Cardinal; stdcall; begin Result := 0; end;
procedure dep_004AFBB4; stdcall; begin end;
function dep_004AFF6C(DC, First, Count, ListBase: Cardinal): LongBool; stdcall; begin Result := False; end;
function dep_004AFF74(DC, First, Count, ListBase: Cardinal; Deviation, Extrusion: Single; Format: Integer; GMF: Pointer): LongBool; stdcall; begin Result := False; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
procedure TV.sub_00540DF0(P: PFontRec; S: WideString);
var DC: Cardinal; F: TD00431678; I: Integer; Old: Cardinal; Ch: Integer; GM: TGlyphMetricsX; M: TMat2X;
begin
  F := dep_0042FEE0.dep_00431678;
  DC := dep_004084EC(0);
  try
    F.dep_00431A74(P.F0);
    F.dep_00431B18(P.F8);
    if P.F10 > 0 then
    begin
      F.dep_00431A34(-dep_004A6A5C(P.F10));
      M.eM11.Fract := 0;
      M.eM11.Value := 1;
      M.eM12.Fract := 0;
      M.eM12.Value := 0;
      M.eM21.Fract := 0;
      M.eM21.Value := 0;
      M.eM22.Fract := 0;
      M.eM22.Value := -1;
    end;
    Old := dep_004086E4(DC, F.dep_00431860);
    for I := 1 to Length(S) do
    begin
      Ch := Ord(S[I]);
      if P.F28.dep_0089DF30(Ch - P.F1C) = nil then
        P.F28.dep_0089E030(Ch - P.F1C, dep_004BF33C.dep_004C05A4);
      if P.F28.dep_0089DF30(Ch - P.F1C).F8 = 0 then
      begin
        P.F28.dep_0089DF30(Ch - P.F1C).dep_004C06C0;
        if P.F10 > 0 then
        begin
          dep_004085FC(DC, Ch, 1, GM, 0, nil, M);
          P.F24[Ch - P.F1C].BlackBoxX := GM.BlackBoxX;
          P.F24[Ch - P.F1C].BlackBoxY := GM.BlackBoxY;
          P.F24[Ch - P.F1C].CellIncX := GM.CellIncX;
          P.F24[Ch - P.F1C].CellIncY := GM.CellIncY;
          P.F24[Ch - P.F1C].OriginX := GM.OriginX;
          P.F24[Ch - P.F1C].OriginY := GM.OriginY;
          dep_004AFBB4;
          if not dep_004AFF6C(DC, Ch, 1, P.F28.dep_0089DF30(Ch - P.F1C).F8) then
            P.F28.dep_0089DF30(Ch - P.F1C).dep_004C0710;
        end
        else
        begin
          dep_004AFBB4;
          if not dep_004AFF74(DC, Ch, 1, P.F28.dep_0089DF30(Ch - P.F1C).F8, P.F18, P.FC, 1, @P.F24[Ch - P.F1C]) then
            P.F28.dep_0089DF30(Ch - P.F1C).dep_004C0710;
        end;
      end;
    end;
  finally
    dep_004086E4(DC, Old);
    F.Free;
    dep_00408534(DC);
  end;
end;
end.
