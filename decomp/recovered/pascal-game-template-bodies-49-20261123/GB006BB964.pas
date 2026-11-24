unit GB006BB964;
interface
type
TW006BB964_0 = class;
TW006BB964_1 = class;
TW006BB964_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW006BB964_1;
end;
TW006BB964_1 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: AnsiString;
end;
TV006BB964 = class(TObject) procedure sub_006BB964(A: Integer; B: Integer; S0: TW006BB964_0; var S1: AnsiString); end;
implementation
procedure TV006BB964.sub_006BB964(A: Integer; B: Integer; S0: TW006BB964_0; var S1: AnsiString);
begin
  if S0 <> nil then begin
S1 := S0.F18.F3C;
end else begin
S1 := '';
end;
end;
end.
