unit GB0075E054;
interface
type
TW0075E054_0 = class;
TV0075E054 = class;
TW0075E054_2 = class;
TW0075E054_0 = class(TObject)
  Pad0: array[0..279] of Byte;
  F11C: Byte;
  Pad1: array[0..50] of Byte;
  F150: Byte;
  procedure dep_007BE014(P0: Integer);
end;
TV0075E054 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0075E054_2;
  procedure sub_0075E054(A: TW0075E054_0);
end;
TW0075E054_2 = class(TObject)
  procedure dep_0089E038(P0: TObject);
end;
TC007C3160 = class(TW0075E054_0) end;
TC0080973C = class(TW0075E054_0) end;
TC007AF5E8 = class(TW0075E054_0) end;
implementation
procedure TW0075E054_0.dep_007BE014(P0: Integer);
begin end;
procedure TW0075E054_2.dep_0089E038(P0: TObject);
begin end;
procedure TV0075E054.sub_0075E054(A: TW0075E054_0);
begin
  if A = nil then Exit;
  F8.dep_0089E038(A);
  if (A is TC007C3160) then begin
A.F150 := 0;
end else begin
if (A is TC0080973C) then begin
A.F11C := 0;
end else begin
if not (A is TC007AF5E8) then Exit;
A.dep_007BE014(0);
end;
end;
end;
end.
