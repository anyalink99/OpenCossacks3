unit GB008310CC;
interface
type
TCell = packed record
  Hg: array[0..1, 0..1] of ShortInt;
  Pad: array[4..9] of Byte;
  FA, FB: ShortInt;
  Pad2: Byte;
end;
TRow = array[0..0] of TCell;
PRow = ^TRow;
TRows = array[0..0] of PRow;
PRows = ^TRows;
TRec = record
  F0, F4: Integer;
  F8: Byte;
  FA: SmallInt;
  FC: Byte;
  PadD: array[$D..$17] of Byte;
  F18: Byte;
  F1A: SmallInt;
  F1C: Integer;
end;
TV = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: PRows;
  procedure sub_008310CC(X, Y: Integer; P: ShortInt; var Changed: Boolean);
  function dep_0082EB4C(X, Y: Integer): Boolean;
  procedure dep_008312D0(const R: TRec; var Changed: Boolean);
  procedure dep_008308E8(X, Y: Integer);
end;
procedure dep_0082DFF4(V, Z: Integer; var A, B: Integer);
function dep_0043A1F4(A, B: Integer): Integer;
implementation
procedure dep_0082DFF4(V, Z: Integer; var A, B: Integer); begin end;
function dep_0043A1F4(A, B: Integer): Integer; begin Result := 0; end;
function TV.dep_0082EB4C(X, Y: Integer): Boolean; begin Result := False; end;
procedure TV.dep_008312D0(const R: TRec; var Changed: Boolean); begin end;
procedure TV.dep_008308E8(X, Y: Integer); begin end;
procedure TV.sub_008310CC(X, Y: Integer; P: ShortInt; var Changed: Boolean);
var X1, X2, Y1, Y2: Integer; Found, Found2: Boolean; H: Integer; I, J: Integer; R: TRec;
begin
  Changed := False;
  dep_0082DFF4(X, 0, X1, X2);
  dep_0082DFF4(Y, 0, Y1, Y2);
  if not dep_0082EB4C(X, Y) then Exit;
  Found := False;
  for I := X + X1 to X + X2 do
    for J := Y + Y1 to Y + Y2 do
      if dep_0082EB4C(I, J) then
        with F20^[I shr 1]^[J shr 1] do
          if FA > -1 then begin
            if not Found then H := FB else H := dep_0043A1F4(H, FB);
            Found := True;
          end;
  Changed := False;
  if not Found then Exit;
  Found2 := False;
  for I := X + X1 to X + X2 do
    for J := Y + Y1 to Y + Y2 do
      if dep_0082EB4C(I, J) then
        with F20^[I shr 1]^[J shr 1] do
          if FA > -1 then begin
            if FB <> H then begin Found2 := True; Break; end;
          end else if Hg[I and 1, J and 1] <= H then begin Found2 := True; Break; end;
{$B+}
  if Found and Found2 then begin
{$B-}
    R.F18 := 1;
    R.F8 := 0;
    R.FA := P;
    R.FC := 3;
    R.F1A := H + 1;
    R.F0 := X;
    R.F4 := Y;
    dep_008312D0(R, Changed);
  end;
  for I := X + X1 to X + X2 do
    for J := Y + Y1 to Y + Y2 do
      if dep_0082EB4C(I, J) then dep_008308E8(I shr 1, J shr 1);
end;
end.
