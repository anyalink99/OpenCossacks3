unit GB007792A4;
interface
type
TV007792A4 = class;
TP007792A4 = class(TObject) constructor Create; end;
TV007792A4 = class(TP007792A4)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..226] of Byte;
  F120: Byte;
  Pad2: array[0..50] of Byte;
  F154: Integer;
  F158: Integer;
  F15C: Byte;
  procedure dep_004CC3C0(P0: Byte);
  procedure dep_0077848C;
  constructor Create;
end;
const dep_00779314: Byte = 9;
implementation
procedure TV007792A4.dep_004CC3C0(P0: Byte);
begin end;
procedure TV007792A4.dep_0077848C;
begin end;
constructor TP007792A4.Create;
begin end;
constructor TV007792A4.Create;
begin
  inherited Create;
  dep_004CC3C0(1);
  F3C := dep_00779314;
  F120 := 1;
  F154 := 1056964608;
  F158 := 1056964608;
  F15C := 1;
  dep_0077848C;
end;
end.
