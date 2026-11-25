unit GB00726310;
interface
type
TVec3 = record X, Y, Z: Single; end;
{$A1}
TIt = class(TObject)
  Pad0: array[0..$30-$4-1] of Byte;
  F30: Byte;
  Pad1: array[0..$54-$31-1] of Byte;
  F54: TVec3;
end;
{$A8}
TL = class(TObject)
  function dep_00425DDC: Integer;
end;
T34 = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: TL;
  function dep_0074A008(I: Integer): TIt;
end;
TO1 = class(TObject)
  Pad0: array[0..$34-$4-1] of Byte;
  F34: T34;
end;
T10 = class(TObject)
  Pad0: array[0..$168-$4-1] of Byte;
  F168: TO1;
end;
T5C = class(TObject)
  Pad0: array[0..$38-$4-1] of Byte;
  F38: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: T10;
  Pad1: array[0..$5C-$14-1] of Byte;
  F5C: T5C;
  procedure dep_0072489C(X, Y: Single);
  procedure sub_00726310;
end;
function dep_00439FEC(X: Extended): Integer;
implementation
function TL.dep_00425DDC: Integer; begin end;
function T34.dep_0074A008(I: Integer): TIt; begin end;
procedure TX.dep_0072489C(X, Y: Single); begin end;
function dep_00439FEC(X: Extended): Integer; begin end;
procedure TX.sub_00726310;
var
  I: Integer;
  O: TO1;
  P: TVec3;
  X, Y, R: Integer;
begin
  R := F5C.F38;
  O := F10.F168;
  for I := 0 to O.F34.F1C.dep_00425DDC - 1 do
    with O.F34.dep_0074A008(I) do
    begin
      P := F54;
      if F30 = 2 then
        for X := dep_00439FEC(P.X - R) to dep_00439FEC(P.X + R) do
        begin
          for Y := dep_00439FEC(P.Z - R) to dep_00439FEC(P.Z + R) do
          begin
            if Sqr(X - P.X) + Sqr(Y - P.Z) <= Sqr(R) then
              Self.dep_0072489C(X, Y);
          end;
        end;
    end;
end;
end.
