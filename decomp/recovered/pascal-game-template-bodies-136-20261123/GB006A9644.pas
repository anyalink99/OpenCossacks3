// symbol=GB006A9644.sub_006A9644 keep=@Outer
unit GB006A9644;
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
  function dep_006A946C(I, J: Integer): Boolean;
  begin
    Result := W = I;
  end;
  procedure dep_006A951C(I, J: Integer; N: Byte);
  begin
    H := N;
  end;
  function sub_006A9644: Byte;
  var J, I, K: Integer;
  begin
    Result := 0;
    for I := 0 to W - 1 do
      for J := 0 to H - 1 do
      begin
        K := I; K := J; K := J;
        if Rows^[I]^[J] = 0 then
          if dep_006A946C(I, J) then
          begin
            Inc(Result);
            dep_006A951C(I, J, Result);
          end;
      end;
  end;
begin
  sub_006A9644;
end;
end.

