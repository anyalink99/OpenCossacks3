unit GB0050B644;
//sym TX.sub_0050B644
interface
type
TX = class(TObject)
  Pad0: array[0..$49-5] of Byte;
  F49: Byte;
  Pad1: array[0..$50-$4A-1] of Byte;
  F50: Double;
  function sub_0050B644: Double;
end;
var dep_00902F00: Int64;
function dep_0040F008: Double;
procedure dep_00891630(var Q: Int64);
implementation
function dep_0040F008: Double; begin Result := 0; end;
procedure dep_00891630(var Q: Int64); begin end;
function TX.sub_0050B644: Double;
var Q: Int64;
begin
  case F49 of
    0: Result := dep_0040F008 * 86400;
    1: begin
         dep_00891630(Q);
         Result := Q / dep_00902F00;
       end;
    2: Result := F50;
  else
    Result := 0;
  end;
end;
end.
