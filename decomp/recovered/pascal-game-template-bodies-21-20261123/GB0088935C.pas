unit GB0088935C;
interface
type
TV0088935C = class;
TV0088935C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  procedure sub_0088935C(A: Integer);
end;
procedure dep_00889288(P0: Integer; P1: TObject);
procedure dep_00889268(P0: Integer; P1: TObject);
implementation
procedure dep_00889288(P0: Integer; P1: TObject);
begin end;
procedure dep_00889268(P0: Integer; P1: TObject);
begin end;
procedure TV0088935C.sub_0088935C(A: Integer);
var T0: Integer; T1: Integer;
begin
  T0 := F10;
  if Pointer(T0) <> nil then begin
dep_00889288(T0, Self);
end;
  F10 := A;
  T1 := F10;
  if Pointer(T1) = nil then Exit;
  dep_00889268(T1, Self);
end;
end.
