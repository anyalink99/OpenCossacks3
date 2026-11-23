unit GB004CBB74;
interface
type
TV004CBB74 = class;
TV004CBB74 = class(TObject)
  Pad0: array[0..139] of Byte;
  F90: Integer;
  F94: Integer;
  procedure sub_004CBB74(A: Integer);
end;
procedure dep_004CC900(P0: Integer; P1: Integer);
procedure dep_004CCD00(P0: Integer; P1: Integer);
implementation
procedure dep_004CC900(P0: Integer; P1: Integer);
begin end;
procedure dep_004CCD00(P0: Integer; P1: Integer);
begin end;
procedure TV004CBB74.sub_004CBB74(A: Integer);
var T0: Integer; T1: Integer;
begin
  T0 := F90;
  if Pointer(T0) <> nil then begin
dep_004CC900(T0, A);
end;
  T1 := F94;
  if Pointer(T1) = nil then Exit;
  dep_004CCD00(T1, A);
end;
end.
