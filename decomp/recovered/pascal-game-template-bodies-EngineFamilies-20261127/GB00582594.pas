unit GB00582594;
interface
type
TQ = object
  Pad0: array[0..$8C-1] of Byte;
  FS: set of 0..31;
  Pad1: array[0..$131-$90-1] of Byte;
  F131: Byte;
  F132: Byte;
  F133: Byte;
  procedure dep_0088EFE8(K: Byte);
  procedure dep_0088EF90(K: Byte);
  procedure dep_0088FB78(K: Byte; V: Boolean);
end;
PQ = ^TQ;
TP = object
  Pad0: array[0..$64-1] of Byte;
  F64: PQ;
  procedure Outer;
end;
implementation
procedure TQ.dep_0088EFE8(K: Byte); begin end;
procedure TQ.dep_0088EF90(K: Byte); begin end;
procedure TQ.dep_0088FB78(K: Byte; V: Boolean); begin end;
procedure TP.Outer;
var A, B, C, D, E, F: Boolean; G, H: Byte;
  procedure sub_00582594;
  begin
    A := 5 in F64^.FS;
    F64^.dep_0088EFE8(5);
    B := 8 in F64^.FS;
    F64^.dep_0088EFE8(8);
    C := 7 in F64^.FS;
    F64^.dep_0088EFE8(7);
    D := 23 in F64^.FS;
    F64^.dep_0088EFE8($17);
    E := 2 in F64^.FS;
    F64^.dep_0088EF90(2);
    F := 0 in F64^.FS;
    F64^.dep_0088EF90(0);
    G := F64^.F131;
    H := F64^.F133;
    F64^.dep_0088FB78(6, True);
  end;
begin
  sub_00582594;
  if A or B or C or D or E or F or (G = H) then;
end;
end.
