unit GB00830A8C;
interface
type
{$A1}
TC = record
  Pad0: array[0..9] of Byte;
  FA: ShortInt;
  FB: ShortInt;
  FC: Byte;
end;
{$A8}
TCA = array[0..1000] of TC;
PCA = ^TCA;
TRA = array[0..1000] of PCA;
PRA = ^TRA;
{$A1}
TX = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: PRA;
  function dep_0082EB4C(I, J: Integer): Boolean;
  function sub_00830A8C(X, Y: Integer; S1: Byte; S2: ShortInt): Boolean;
end;
{$A8}
procedure dep_0082DFF4(A, B: Integer; var C, D: Integer);
var dep_008FA718: array[Byte] of ShortInt;
implementation
function TX.dep_0082EB4C(I, J: Integer): Boolean; begin end;
procedure dep_0082DFF4(A, B: Integer; var C, D: Integer); begin end;
function TX.sub_00830A8C(X, Y: Integer; S1: Byte; S2: ShortInt): Boolean;
var A, B, C, D, I, J: Integer;
begin
  Result := True;
  dep_0082DFF4(X, 0, A, B);
  dep_0082DFF4(Y, 0, C, D);
  for I := X + A to X + B do
    for J := Y + C to Y + D do
      if dep_0082EB4C(I, J) then
      begin
        if not Result then Exit;
        with F20^[I shr 1]^[J shr 1] do
          if (FA > -1) and (FB >= S2) and (dep_008FA718[S1] < 0) then
          begin
            Result := False;
            Exit;
          end;
      end;
end;
end.
