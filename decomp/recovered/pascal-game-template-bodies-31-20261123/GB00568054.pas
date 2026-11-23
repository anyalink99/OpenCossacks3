unit GB00568054;
interface
type
TV00568054 = class;
TV00568054 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Byte;
  function dep_00425C6C: Integer;
  procedure sub_00568054;
end;
var dep_0056767C: TClass;
procedure dep_00404730(P0: Integer; P1: TClass);
implementation
function TV00568054.dep_00425C6C: Integer;
begin Result := 0; end;
procedure dep_00404730(P0: Integer; P1: TClass);
begin end;
procedure TV00568054.sub_00568054;
begin
  dep_00404730(dep_00425C6C, dep_0056767C);
  F28 := 1;
end;
end.
