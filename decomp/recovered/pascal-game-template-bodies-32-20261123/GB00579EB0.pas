unit GB00579EB0;
interface
type
TV00579EB0 = class;
TW00579EB0_1 = class;
TV00579EB0 = class(TObject)
  Pad0: array[0..515] of Byte;
  F208: TW00579EB0_1;
  procedure dep_00579FA0(P0: Integer);
  procedure dep_0048AFDC(P0: Integer; P1: Byte);
  procedure sub_00579EB0(A: Integer; B: Byte);
end;
TW00579EB0_1 = class(TObject)
  Pad0: array[0..311] of Byte;
  F13C: Integer;
end;
implementation
procedure TV00579EB0.dep_00579FA0(P0: Integer);
begin end;
procedure TV00579EB0.dep_0048AFDC(P0: Integer; P1: Byte);
begin end;
procedure TV00579EB0.sub_00579EB0(A: Integer; B: Byte);
begin
  if (B = 1) and (F208 <> nil) and (A = F208.F13C) then begin
dep_00579FA0(0);
end;
  dep_0048AFDC(A, B);
end;
end.
