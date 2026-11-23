unit GB0057B178;
interface
type
TV0057B178 = class;
TW0057B178_1 = class;
TV0057B178 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW0057B178_1;
  Pad1: array[0..35] of Byte;
  F58: Byte;
  Pad2: array[0..2] of Byte;
  F5C: Integer;
  Pad3: array[0..155] of Byte;
  FFC: Boolean;
  procedure dep_004D2A70(P0: Integer; P1: Byte);
  procedure sub_0057B178(A: Integer; B: Byte);
end;
TW0057B178_1 = class(TObject)
  Pad0: array[0..311] of Byte;
  F13C: Integer;
  procedure dep_004D2768(P0: Integer);
end;
implementation
procedure TV0057B178.dep_004D2A70(P0: Integer; P1: Byte);
begin end;
procedure TW0057B178_1.dep_004D2768(P0: Integer);
begin end;
procedure TV0057B178.sub_0057B178(A: Integer; B: Byte);
begin
  if (B = 1) and (F30 <> nil) then begin
if A = F30.F13C then begin
F30.dep_004D2768(0);
FFC := True;
end else begin
if A = F5C then begin
F5C := 0;
F58 := 0;
end;
end;
end;
  dep_004D2A70(A, B);
end;
end.
