unit GB0041A1AC;
interface
type
TW0041A1AC_0 = ^TW0041A1AC_0R;
TV0041A1AC = class;
TW0041A1AC_0R = record
  Pad0: array[0..0] of Byte;
  F1: Byte;
end;
TV0041A1AC = class(TObject)
  procedure dep_00419F2C;
  procedure sub_0041A1AC(A: TW0041A1AC_0);
end;
procedure dep_00419FD4;
implementation
procedure TV0041A1AC.dep_00419F2C;
begin end;
procedure dep_00419FD4;
begin end;
procedure TV0041A1AC.sub_0041A1AC(A: TW0041A1AC_0);
begin
  if (A.F1 and 64) = 0 then begin
dep_00419F2C;
Exit;
end;
  dep_00419FD4;
end;
end.
