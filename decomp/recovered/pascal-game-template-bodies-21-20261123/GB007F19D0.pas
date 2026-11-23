unit GB007F19D0;
interface
type
TV007F19D0 = class;
TW007F19D0_2 = class;
TV007F19D0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW007F19D0_2;
  procedure dep_007F83B8;
  procedure sub_007F19D0(A: TW007F19D0_2);
end;
TW007F19D0_2 = class(TObject)
  procedure dep_007EFCEC(P0: TObject);
end;
procedure dep_007EFDB8(P0: TObject; P1: TObject);
implementation
procedure TV007F19D0.dep_007F83B8;
begin end;
procedure TW007F19D0_2.dep_007EFCEC(P0: TObject);
begin end;
procedure dep_007EFDB8(P0: TObject; P1: TObject);
begin end;
procedure TV007F19D0.sub_007F19D0(A: TW007F19D0_2);
var T0: TW007F19D0_2;
begin
  T0 := F10;
  if T0 = A then Exit;
  if T0 <> nil then begin
dep_007EFDB8(T0, Self);
end;
  if A <> nil then begin
A.dep_007EFCEC(Self);
end;
  dep_007F83B8;
end;
end.
