unit GB004EAF34;
interface
type
TV004EAF34 = class;
TV004EAF34 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: AnsiString;
  procedure sub_004EAF34(var A: AnsiString);
end;
implementation
procedure TV004EAF34.sub_004EAF34(var A: AnsiString);
begin
  A := F28;
end;
end.
