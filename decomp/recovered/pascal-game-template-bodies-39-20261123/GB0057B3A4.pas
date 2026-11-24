unit GB0057B3A4;
interface
type
TV0057B3A4 = class;
TV0057B3A4 = class(TObject)
  Pad0: array[0..96] of Byte;
  F65: Byte;
  procedure dep_0057B3BC;
  procedure dep_0057B550;
  procedure sub_0057B3A4(A: Boolean);
end;
implementation
procedure TV0057B3A4.dep_0057B3BC;
begin end;
procedure TV0057B3A4.dep_0057B550;
begin end;
procedure TV0057B3A4.sub_0057B3A4(A: Boolean);
begin
  if A = Boolean(F65) then Exit;
  if A then begin
dep_0057B3BC;
end else begin
dep_0057B550;
end;
end;
end.
