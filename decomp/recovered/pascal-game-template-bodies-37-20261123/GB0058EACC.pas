unit GB0058EACC;
interface
type
TV0058EACC = class;
TV0058EACC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure sub_0058EACC(A: Integer);
end;
implementation
procedure TV0058EACC.sub_0058EACC(A: Integer);
begin
  F8 := A;
end;
end.
