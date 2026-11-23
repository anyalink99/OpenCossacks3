unit GB00573EFC;
interface
type
TV00573EFC = class;
TV00573EFC = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Byte;
  function dep_00425C6C: Integer;
  procedure sub_00573EFC;
end;
var dep_00573488: TClass;
procedure dep_00404730(P0: Integer; P1: TClass);
implementation
function TV00573EFC.dep_00425C6C: Integer;
begin Result := 0; end;
procedure dep_00404730(P0: Integer; P1: TClass);
begin end;
procedure TV00573EFC.sub_00573EFC;
begin
  dep_00404730(dep_00425C6C, dep_00573488);
  F28 := 1;
end;
end.
