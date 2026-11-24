unit GB0086F168;
interface
type
TV0086F168 = class;
TW0086F168_1 = class;
TV0086F168 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0086F168_1;
  Pad1: array[0..15] of Byte;
  F1C: Boolean;
  procedure sub_0086F168(A: Byte);
end;
TW0086F168_1 = class(TObject)
  procedure dep_007C7794(P0: Byte);
end;
implementation
procedure TW0086F168_1.dep_007C7794(P0: Byte);
begin end;
procedure TV0086F168.sub_0086F168(A: Byte);
begin
  F1C := Boolean(A);
  if F8 = nil then Exit;
  if not F1C then begin
F8.dep_007C7794(0);
end else begin
F8.dep_007C7794(2);
end;
end;
end.
