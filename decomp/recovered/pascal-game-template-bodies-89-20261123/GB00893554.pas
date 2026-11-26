//@sub_00893554
unit GB00893554;
interface
type
PPointer = ^Pointer;
var dep_008FC8F8: PPointer;
var dep_008FBCE0: PPointer;
function dep_0089254C: Integer;
procedure dep_00892478;
procedure dep_008924EC;
procedure sub_00893554;
implementation
function dep_0089254C: Integer; begin Result := 0; end;
procedure dep_00892478; begin end;
procedure dep_008924EC; begin end;
procedure sub_00893554;
begin
  if dep_0089254C > 0 then begin
    dep_008FC8F8^ := @dep_00892478;
    dep_008FBCE0^ := @dep_008924EC;
  end else begin
    dep_008FC8F8^ := nil;
    dep_008FBCE0^ := nil;
  end;
end;
end.
