// symbol=GB006A96BC.sub_006A96BC keep=@Outer
unit GB006A96BC;
interface
type
  TBytes = array[0..MaxInt div 2] of Byte;
  PBytes = ^TBytes;
  TRows = array[0..65535] of PBytes;
  PRows = ^TRows;
procedure Outer;
implementation
procedure Outer;
var X: Integer; XA: Pointer absolute X; W, H: Integer; Rows: PRows;
  function sub_006A96BC(N: Byte): Byte;
  var Cnt, Max: Integer; K, I, J: Integer;
  begin
    Result := 0;
    Max := 0;
    for K := 1 to N do
    begin
      Cnt := 0;
      for I := 0 to W - 1 do
        for J := 0 to H - 1 do
          if Rows^[I]^[J] = K then Inc(Cnt);
      if Cnt >= Max then
      begin
        Max := Cnt;
        Result := K;
      end;
    end;
  end;
begin
  sub_006A96BC(0);
end;
end.
