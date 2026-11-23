unit GB007FF960;
interface
type
TV007FF960 = class;
TV007FF960 = class(TObject)
  Pad0: array[0..203] of Byte;
  FD0: Integer;
  procedure sub_007FF960(A: Integer);
end;
procedure dep_00890844(P0: Integer; P1: TObject);
procedure dep_0042E490(P0: Integer; P1: TObject);
implementation
procedure dep_00890844(P0: Integer; P1: TObject);
begin end;
procedure dep_0042E490(P0: Integer; P1: TObject);
begin end;
procedure TV007FF960.sub_007FF960(A: Integer);
var T0: Integer; T1: Integer;
begin
  T0 := FD0;
  if Pointer(T0) <> nil then begin
dep_00890844(T0, Self);
end;
  FD0 := A;
  T1 := FD0;
  if Pointer(T1) = nil then Exit;
  dep_0042E490(T1, Self);
end;
end.
