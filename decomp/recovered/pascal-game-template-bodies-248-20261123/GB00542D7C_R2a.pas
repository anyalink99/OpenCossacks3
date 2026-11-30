unit GB00542D7C_R2a;
interface
type
TByteArray = array[0..32767] of Byte;
PByteArray = ^TByteArray;
TBitmap = class(TObject)
  function dep_00437770(Row: Integer): Pointer;
  property ScanLine[Row: Integer]: Pointer read dep_00437770;
end;
TOw = class(TObject)
  procedure Outer;
end;
implementation
function TBitmap.dep_00437770(Row: Integer): Pointer; begin Result := nil; end;
procedure TOw.Outer;
var Bmp: TBitmap;
  function sub_00542D7C(Y: Integer): PByteArray;
  begin
    Result := PByteArray(Bmp.ScanLine[Y]);
  end;
begin
  Bmp := nil;
  sub_00542D7C(0);
end;
end.
