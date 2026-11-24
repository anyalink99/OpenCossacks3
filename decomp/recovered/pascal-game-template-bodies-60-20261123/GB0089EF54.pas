unit GB0089EF54;
interface
type
TW0089EF54_0 = class;
TW0089EF54_1 = class;
TW0089EF54_0 = class(TObject)
  Pad0: array[0..443] of Byte;
  F1C0: Pointer;
  F1C4: TW0089EF54_1;
  F1C8: Pointer;
  F1CC: TW0089EF54_1;
end;
TW0089EF54_1 = class(TObject)
  Pad0: array[0..763] of Byte;
  F300: TW0089EF54_0;
  procedure dep_0089EEE8(P0: TObject);
end;
procedure dep_0089EEE8;
procedure dep_0089EF04;
procedure sub_0089EF54(A: TW0089EF54_1);
implementation
procedure TW0089EF54_1.dep_0089EEE8(P0: TObject);
begin end;
procedure dep_0089EEE8;
begin end;
procedure dep_0089EF04;
begin end;
procedure sub_0089EF54(A: TW0089EF54_1);
begin
  A.F300.F1C4 := A;
  A.F300.F1C0 := @dep_0089EEE8;
  A.F300.F1CC := A;
  A.F300.F1C8 := @dep_0089EF04;
  A.dep_0089EEE8(A);
end;
end.
