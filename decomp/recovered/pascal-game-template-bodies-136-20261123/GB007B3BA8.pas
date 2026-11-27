// symbol=GB007B3BA8.sub_007B3BA8 keep=@Outer
unit GB007B3BA8;
interface
type
  TF14 = class(TObject)
    Pad0: array[0..$10-4-1] of Byte;
    F10: Integer;
    F14: Integer;
    F18: Integer;
    function dep_007C126C(X, Y: Integer): Integer;
  end;
  TObj = class(TObject)
    Pad0: array[0..$14-4-1] of Byte;
    F14: TF14;
  end;
procedure Outer;
implementation
function TF14.dep_007C126C(X, Y: Integer): Integer; begin Result := 0; end;
procedure Outer;
var O: TObj;
  procedure sub_007B3BA8(AX, AY, DX, DY: Integer; var RX, RY: Integer);
  var X, Y: Integer;
  begin
    X := AX;
    Y := AY;
    while (X < O.F14.F18) and (Y < O.F14.F10) and (X >= 0) and (Y >= 0) do
    begin
      if O.F14.dep_007C126C(X, Y) <> 0 then
      begin
        RX := X;
        RY := Y;
        Exit;
      end;
      Inc(Y, DY);
      if Y = -1 then
      begin
        Y := O.F14.F10 - 1;
        Inc(X, DX);
      end;
      if Y = O.F14.F10 then
      begin
        Y := 0;
        Inc(X, DX);
      end;
    end;
  end;
var A, B: Integer;
begin
  sub_007B3BA8(0, 0, 0, 0, A, B);
end;
end.
