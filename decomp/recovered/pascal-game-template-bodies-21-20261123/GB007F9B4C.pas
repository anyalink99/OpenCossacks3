unit GB007F9B4C;
interface
type
TV007F9B4C = class;
TW007F9B4C_2 = class;
TV007F9B4C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW007F9B4C_2;
  procedure sub_007F9B4C(A: TW007F9B4C_2);
end;
TW007F9B4C_2 = class(TObject)
  procedure dep_007F8DA8(P0: TObject);
end;
procedure dep_007F8E08(P0: TObject; P1: TObject);
implementation
procedure TW007F9B4C_2.dep_007F8DA8(P0: TObject);
begin end;
procedure dep_007F8E08(P0: TObject; P1: TObject);
begin end;
procedure TV007F9B4C.sub_007F9B4C(A: TW007F9B4C_2);
var T0: TW007F9B4C_2;
begin
  T0 := F10;
  if T0 = A then Exit;
  if T0 <> nil then begin
dep_007F8E08(T0, Self);
end;
  if A = nil then Exit;
  A.dep_007F8DA8(Self);
end;
end.
