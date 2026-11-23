unit GB0046E930;
interface
type
TV0046E930 = class;
TV0046E930 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure sub_0046E930(A: Integer);
end;
implementation
procedure TV0046E930.sub_0046E930(A: Integer);
begin
  FC := A;
end;
end.
