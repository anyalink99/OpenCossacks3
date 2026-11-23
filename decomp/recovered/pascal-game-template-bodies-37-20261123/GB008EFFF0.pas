unit GB008EFFF0;
interface
type
TV008EFFF0 = class;
TW008EFFF0_1 = class;
TW008EFFF0_2 = ^TW008EFFF0_2R;
TV008EFFF0 = class(TObject)
  Pad0: array[0..771] of Byte;
  F308: TW008EFFF0_1;
  procedure sub_008EFFF0(A: Integer; B: TW008EFFF0_2);
end;
TW008EFFF0_1 = class(TObject)
  procedure dep_004446A4(P0: Integer);
  procedure dep_004446C4(P0: Single; P1: Single);
end;
TW008EFFF0_2R = record
  F0: Byte;
end;
implementation
procedure TW008EFFF0_1.dep_004446A4(P0: Integer);
begin end;
procedure TW008EFFF0_1.dep_004446C4(P0: Single; P1: Single);
begin end;
procedure TV008EFFF0.sub_008EFFF0(A: Integer; B: TW008EFFF0_2);
begin
  if F308 <> nil then begin
F308.dep_004446A4(0);
F308.dep_004446C4(0.0, 0.0);
end;
  B.F0 := 1;
end;
end.
