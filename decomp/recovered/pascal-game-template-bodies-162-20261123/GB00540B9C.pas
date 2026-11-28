unit GB00540B9C;
interface
type
TGlyphRec = record X, Y, OX, OY, IX, IY: Single; end;
TGlyphArr = array[0..$FFFFF] of TGlyphRec;
PGlyphArr = ^TGlyphArr;
TFixedW = record fract: Word; value: SmallInt; end;
TMat2W = record eM11, eM12, eM21, eM22: TFixedW; end;
TPointW = record X, Y: Integer; end;
TGlyphMetricsW = record gmBlackBoxX, gmBlackBoxY: Cardinal; gmptGlyphOrigin: TPointW; gmCellIncX, gmCellIncY: SmallInt; end;
TC0042FEE0 = class(TObject)
  constructor dep_00431678;
  procedure dep_00431A74(const Value: string);
  procedure dep_00431B18(Value: Byte);
  procedure dep_00431A34(Value: Integer);
  function dep_00431860: LongWord;
end;
TC004BF33C = class(TObject)
  constructor dep_004C05A4;
end;
TItem = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: Integer;
end;
TList2 = class(TObject)
  function dep_0089DF30(I: Integer): TItem;
  procedure dep_0089E030(I: Integer; O: TObject);
end;
TRec = record
  Name: string;
  Pad0: array[0..8-5] of Byte;
  F8: Byte;
  Pad1: array[0..$10-9-1] of Byte;
  F10: Single;
  Pad2: array[0..$1C-$14-1] of Byte;
  F1C: Integer;
  Pad3: array[0..$24-$20-1] of Byte;
  F24: PGlyphArr;
  F28: TList2;
end;
PRec = ^TRec;
TX = class(TObject)
  procedure sub_00540B9C(R: PRec; S: WideString);
end;
function dep_004A6A5C(V: Single): Integer;
function dep_004084EC(DC: LongWord): LongWord; stdcall;
function dep_004086E4(DC: LongWord; H: LongWord): LongWord; stdcall;
function dep_004085FC(DC: LongWord; C: LongWord; F: LongWord; var GM: TGlyphMetricsW; N: LongWord; B: Pointer; const M: TMat2W): LongWord; stdcall;
function dep_00408534(DC: LongWord): LongBool; stdcall;
implementation
constructor TC0042FEE0.dep_00431678; begin end;
procedure TC0042FEE0.dep_00431A74(const Value: string); begin end;
procedure TC0042FEE0.dep_00431B18(Value: Byte); begin end;
procedure TC0042FEE0.dep_00431A34(Value: Integer); begin end;
function TC0042FEE0.dep_00431860: LongWord; begin Result := 0; end;
constructor TC004BF33C.dep_004C05A4; begin end;
function TList2.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure TList2.dep_0089E030(I: Integer; O: TObject); begin end;
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
function dep_004084EC(DC: LongWord): LongWord; stdcall; begin Result := 0; end;
function dep_004086E4(DC: LongWord; H: LongWord): LongWord; stdcall; begin Result := 0; end;
function dep_004085FC(DC: LongWord; C: LongWord; F: LongWord; var GM: TGlyphMetricsW; N: LongWord; B: Pointer; const M: TMat2W): LongWord; stdcall; begin Result := 0; end;
function dep_00408534(DC: LongWord): LongBool; stdcall; begin Result := False; end;
procedure TX.sub_00540B9C(R: PRec; S: WideString);
var DC: LongWord; Font: TC0042FEE0; I: Integer; Old: LongWord; GM: TGlyphMetricsW; Mat: TMat2W; C: Integer;
begin
  if R.F10 <> 0 then begin
    Font := TC0042FEE0.dep_00431678;
    DC := dep_004084EC(0);
    try
      Font.dep_00431A74(R.Name);
      Font.dep_00431B18(R.F8);
      Font.dep_00431A34(-dep_004A6A5C(R.F10));
      Mat.eM11.fract := 0;
      Mat.eM11.value := 1;
      Mat.eM12.fract := 0;
      Mat.eM12.value := 0;
      Mat.eM21.fract := 0;
      Mat.eM21.value := 0;
      Mat.eM22.fract := 0;
      Mat.eM22.value := -1;
      Old := dep_004086E4(DC, Font.dep_00431860);
      for I := 1 to Length(S) do begin
        C := Ord(S[I]);
        if R.F28.dep_0089DF30(C - R.F1C) = nil then
          R.F28.dep_0089E030(C - R.F1C, TC004BF33C.dep_004C05A4);
        if (R.F28.dep_0089DF30(C - R.F1C).F8 = 0) and (R.F24^[C - R.F1C].IX = 0) then begin
          dep_004085FC(DC, C, 1, GM, 0, nil, Mat);
          R.F24^[C - R.F1C].X := GM.gmBlackBoxX;
          R.F24^[C - R.F1C].Y := GM.gmBlackBoxY;
          R.F24^[C - R.F1C].IX := GM.gmCellIncX;
          R.F24^[C - R.F1C].IY := GM.gmCellIncY;
          R.F24^[C - R.F1C].OX := GM.gmptGlyphOrigin.X;
          R.F24^[C - R.F1C].OY := GM.gmptGlyphOrigin.Y;
        end;
      end;
    finally
      dep_004086E4(DC, Old);
      Font.Free;
      dep_00408534(DC);
    end;
  end;
end;
end.
