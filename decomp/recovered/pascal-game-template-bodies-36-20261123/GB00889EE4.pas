unit GB00889EE4;
interface
type
TW00889EE4_0 = class;
TV00889EE4 = class;
TW00889EE4_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TV00889EE4 = class(TObject)
  procedure dep_0088935C(P0: Integer);
  procedure dep_00889E24(P0: TObject);
  procedure dep_004CCA10(P0: TObject);
  procedure sub_00889EE4(A: TW00889EE4_0);
end;
TC00887D14 = class(TW00889EE4_0) end;
implementation
procedure TV00889EE4.dep_0088935C(P0: Integer);
begin end;
procedure TV00889EE4.dep_00889E24(P0: TObject);
begin end;
procedure TV00889EE4.dep_004CCA10(P0: TObject);
begin end;
procedure TV00889EE4.sub_00889EE4(A: TW00889EE4_0);
begin
  if (A is TC00887D14) then begin
dep_0088935C(A.F10);
dep_00889E24(A);
end;
  dep_004CCA10(A);
end;
end.
