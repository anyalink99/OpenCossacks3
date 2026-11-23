unit GB00509A80;
interface
type
TV00509A80 = class;
TV00509A80 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: Integer;
  FB0: Integer;
  procedure dep_004CD104;
  procedure sub_00509A80;
end;
procedure dep_004F0E78(P0: Integer);
implementation
procedure TV00509A80.dep_004CD104;
begin end;
procedure dep_004F0E78(P0: Integer);
begin end;
procedure TV00509A80.sub_00509A80;
var T0: Integer; T1: Integer;
begin
  T0 := FAC;
  if Pointer(T0) <> nil then begin
dep_004F0E78(T0);
end;
  T1 := FB0;
  if Pointer(T1) <> nil then begin
dep_004F0E78(T1);
end;
  dep_004CD104;
end;
end.
