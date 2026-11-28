unit GB005F9CC0;
interface
type
TX = class(TObject)
  F4: Integer;
  procedure Outer;
end;
var dep_008FA298: set of Byte;
function dep_00408C4C(Code, MapType: LongWord): LongWord; stdcall;
implementation
function dep_00408C4C(Code, MapType: LongWord): LongWord; stdcall; begin Result := 0; end;
procedure TX.Outer;
var Z: Integer;
  procedure dep_005F9B94(Key, Scan: Byte; Flags: Integer);
  begin
    Z := Key;
  end;
  procedure sub_005F9CC0(Key: Byte);
  var Scan: Byte;
  begin
    Scan := dep_00408C4C(Key, 0) and $FF;
    if Key in dep_008FA298 then
      dep_005F9B94(Key, Scan, 0)
    else
      dep_005F9B94(Key, Scan, 2);
  end;
begin
  sub_005F9CC0(0);
end;
end.
