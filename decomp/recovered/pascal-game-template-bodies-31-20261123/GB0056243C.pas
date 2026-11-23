unit GB0056243C;
interface
type
TV0056243C = class;
TW0056243C_1 = class;
TV0056243C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0056243C_1;
  Pad1: array[0..7] of Byte;
  F18: Byte;
  function dep_00562434: Integer;
  procedure sub_0056243C;
end;
TW0056243C_1 = class(TObject)
  function dep_0089DF30(P0: Integer): Integer;
end;
procedure dep_00560C28(P0: Integer);
implementation
function TV0056243C.dep_00562434: Integer;
begin Result := 0; end;
function TW0056243C_1.dep_0089DF30(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00560C28(P0: Integer);
begin end;
procedure TV0056243C.sub_0056243C;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00562434;
  for I1 := 0 to (L0 - 1) do begin
dep_00560C28(FC.dep_0089DF30(I1));
end;
  F18 := 0;
end;
end.
