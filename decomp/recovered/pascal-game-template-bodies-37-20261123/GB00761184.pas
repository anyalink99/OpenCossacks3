unit GB00761184;
interface
type
TW00761184_0 = class;
TV00761184 = class;
TW00761184_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
end;
TV00761184 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
  procedure sub_00761184(A: TW00761184_0);
end;
implementation
procedure TV00761184.sub_00761184(A: TW00761184_0);
begin
  if A <> nil then begin
F14 := A.FC;
Exit;
end;
  F14 := '';
end;
end.
