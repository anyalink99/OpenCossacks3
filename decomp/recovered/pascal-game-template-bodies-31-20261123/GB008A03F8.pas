unit GB008A03F8;
interface
type
TW008A03F8_0 = ^TW008A03F8_0R;
TW008A03F8_0R = record
  F0: Byte;
end;
TV008A03F8 = class(TObject) procedure sub_008A03F8(A: Integer; B: TW008A03F8_0); end;
implementation
procedure TV008A03F8.sub_008A03F8(A: Integer; B: TW008A03F8_0);
begin
  B.F0 := 1;
end;
end.
