// symbol=GB006A94E0.sub_006A94E0 keep=@Outer
unit GB006A94E0;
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
  procedure sub_006A94E0;
  var I, J: Integer;
  begin
    for I := 0 to W - 1 do
      for J := 0 to H - 1 do
        Rows^[I]^[J] := 0;
  end;
begin
  sub_006A94E0;
end;
end.
