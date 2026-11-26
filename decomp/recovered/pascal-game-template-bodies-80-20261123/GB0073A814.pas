unit GB0073A814;
interface
type
TX = class(TObject)
  Pad0: array[0..$64-4-1] of Byte;
  F64: string[32];
  procedure sub_0073A814;
end;
function dep_00891784: Int64;
function dep_0040C928(V: Int64): AnsiString;
implementation
function dep_00891784: Int64; begin end;
function dep_0040C928(V: Int64): AnsiString; begin end;
procedure TX.sub_0073A814;
begin
  F64 := 'UID' + dep_0040C928(dep_00891784);
end;
end.
