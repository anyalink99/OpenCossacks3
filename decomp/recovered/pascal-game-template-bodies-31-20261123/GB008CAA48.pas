unit GB008CAA48;
interface
type
TW008CAA48_0 = ^TW008CAA48_0R;
TV008CAA48 = class;
TW008CAA48_0R = record
  F0: Byte;
end;
TV008CAA48 = class(TObject)
  Pad0: array[0..947] of Byte;
  F3B8: Byte;
  F3B9: Byte;
  procedure sub_008CAA48(A: Integer; B: TW008CAA48_0);
end;
implementation
procedure TV008CAA48.sub_008CAA48(A: Integer; B: TW008CAA48_0);
begin
  B.F0 := 1;
  F3B8 := 1;
  F3B9 := 1;
end;
end.
