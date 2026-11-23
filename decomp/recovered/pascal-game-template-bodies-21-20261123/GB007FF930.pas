unit GB007FF930;
interface
type
TV007FF930 = class;
TV007FF930 = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: Integer;
  procedure sub_007FF930(A: Integer);
end;
procedure dep_00890844(P0: Integer; P1: TObject);
procedure dep_0042E490(P0: Integer; P1: TObject);
implementation
procedure dep_00890844(P0: Integer; P1: TObject);
begin end;
procedure dep_0042E490(P0: Integer; P1: TObject);
begin end;
procedure TV007FF930.sub_007FF930(A: Integer);
var T0: Integer; T1: Integer;
begin
  T0 := FCC;
  if Pointer(T0) <> nil then begin
dep_00890844(T0, Self);
end;
  FCC := A;
  T1 := FCC;
  if Pointer(T1) = nil then Exit;
  dep_0042E490(T1, Self);
end;
end.
