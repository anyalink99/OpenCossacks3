unit GB0057D330;
interface
type
TW0057D330_0 = class;
TV0057D330 = class;
TW0057D330_0 = class(TObject)
  Pad0: array[0..283] of Byte;
  F120: Byte;
end;
TV0057D330 = class(TObject)
  Pad0: array[0..179] of Byte;
  FB8: Byte;
  function dep_0057C968: TW0057D330_0;
  procedure sub_0057D330(A: Byte);
end;
procedure dep_004D2810(P0: TObject; P1: Byte);
implementation
function TV0057D330.dep_0057C968: TW0057D330_0;
begin Result := nil; end;
procedure dep_004D2810(P0: TObject; P1: Byte);
begin end;
procedure TV0057D330.sub_0057D330(A: Byte);
begin
  if (Pointer(dep_0057C968) <> nil) and (A <> dep_0057C968.F120) then begin
dep_004D2810(dep_0057C968, A);
end;
  FB8 := A;
end;
end.
