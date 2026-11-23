unit GB00875D78;
interface
type
TW00875D78_0 = class;
TV00875D78 = class;
TW00875D78_0 = class(TObject)
  Pad0: array[0..251] of Byte;
  F100: Integer;
  F104: Integer;
end;
TV00875D78 = class(TObject)
  Pad0: array[0..251] of Byte;
  F100: Integer;
  F104: Integer;
  procedure dep_00875A64(P0: TObject);
  procedure dep_004CD084(P0: TObject);
  procedure sub_00875D78(A: TW00875D78_0);
end;
TC00873B88 = class(TW00875D78_0) end;
implementation
procedure TV00875D78.dep_00875A64(P0: TObject);
begin end;
procedure TV00875D78.dep_004CD084(P0: TObject);
begin end;
procedure TV00875D78.sub_00875D78(A: TW00875D78_0);
begin
  if (A is TC00873B88) then begin
dep_00875A64(A);
F100 := A.F100;
F104 := A.F104;
end;
  dep_004CD084(A);
end;
end.
