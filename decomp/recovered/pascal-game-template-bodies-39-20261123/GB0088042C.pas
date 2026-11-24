unit GB0088042C;
interface
type
TW0088042C_0 = class;
TV0088042C = class;
TW0088042C_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TV0088042C = class(TObject)
  procedure dep_0088047C(P0: Integer);
  procedure dep_0088037C(P0: TObject);
  procedure dep_004CCA10(P0: TObject);
  procedure sub_0088042C(A: TW0088042C_0);
end;
TC0087DF3C = class(TW0088042C_0) end;
implementation
procedure TV0088042C.dep_0088047C(P0: Integer);
begin end;
procedure TV0088042C.dep_0088037C(P0: TObject);
begin end;
procedure TV0088042C.dep_004CCA10(P0: TObject);
begin end;
procedure TV0088042C.sub_0088042C(A: TW0088042C_0);
begin
  if (A is TC0087DF3C) then begin
dep_0088047C(A.F10);
dep_0088037C(A);
end;
  dep_004CCA10(A);
end;
end.
