unit GB00831828;
interface
type
TRec = record
  F0: Integer;
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  Pad0: array[0..$10-$A-1] of Byte;
  F10: Single;
  F14: Single;
  F18: Boolean;
  Pad1: Byte;
  F1A: SmallInt;
end;
TCell = record
  F0: array[0..1, 0..1] of Byte;
  F4: Byte;
  Pad: array[0..18] of Byte;
end;
TRow = array[0..1023] of TCell;
PRow = ^TRow;
TRows = array[0..1023] of PRow;
PRows = ^TRows;
TV = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$14-$C-1] of Byte;
  F14: PRows;
  function dep_0082EB4C(A, B: Integer): Boolean;
  function dep_008328C0(X, Y: Integer; K: Integer): Single;
  function dep_00832A2C(X, Y: Integer; K: Integer): Single;
  procedure dep_0083276C(X, Y: Integer);
  procedure Outer(var P: TRec; var R: Byte);
end;
implementation
procedure dep_0082DFF4(X, K: Integer; var A, B: Integer); begin end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
function TV.dep_0082EB4C(A, B: Integer): Boolean; begin Result := False; end;
function TV.dep_008328C0(X, Y: Integer; K: Integer): Single; begin Result := 0; end;
function TV.dep_00832A2C(X, Y: Integer; K: Integer): Single; begin Result := 0; end;
procedure TV.dep_0083276C(X, Y: Integer); begin end;
procedure TV.Outer(var P: TRec; var R: Byte);
var SA: Pointer absolute Self;
  procedure sub_00831828(A, B: Integer; C: Byte);
  var L10, L14, L18, L1C: Integer; H1, H2, M1, M2, X, Y: Single; IX, IY: Integer; I, J: Integer;
  begin
    if dep_0082EB4C(A, B) then
    begin
      dep_0082DFF4(A, 0, L10, L14);
      dep_0082DFF4(B, 0, L18, L1C);
      M1 := 0;
      M2 := 0;
      if (P.F10 > 0) or (P.F14 > 0) then
        for I := A + L10 to A + L14 do
          for J := B + L18 to B + L1C do
          begin
            X := (I - F4) * 0.5;
            Y := (J - F8) * 0.5;
            IX := dep_004A6AA0(X) + F4 div 2;
            IY := dep_004A6AA0(-Y) + F8 div 2;
            if P.F10 > 0 then
              H1 := dep_008328C0(IX, IY, 1)
            else
              H1 := 0;
            if P.F14 > 0 then
              H2 := dep_00832A2C(IX, IY, L18 + L1C)
            else
              H2 := 0;
            if H1 > M1 then M1 := H1;
            if H2 > M2 then M2 := H2;
          end;
      if (M1 >= P.F10) and (M2 >= P.F14) then
        for I := A + L10 to A + L14 do
          for J := B + L18 to B + L1C do
            if dep_0082EB4C(I, J) then
            begin
              with F14^[I shr 1]^[J shr 1] do
              begin
                F0[I and 1, J and 1] := C;
                F4 := Random(256);
              end;
              dep_0083276C(I shr 1, J shr 1);
            end;
    end;
  end;
begin
  R := P.F8;
  sub_00831828(0, 0, 0);
end;
end.
