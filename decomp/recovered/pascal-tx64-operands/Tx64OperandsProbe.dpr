library Tx64OperandsProbe;
uses Tx64Operands, Tx64OperandsLayout;
var Operand:TOperand; Value:Integer;
procedure Keep;
begin NormalizeOperand(Operand); Value:=SizeOperand+SizeRegister+OffsetBase+OffsetIndex+OffsetScale+OffsetDisplacement+OffsetImmediate+OffsetSymbol+OffsetFixup; end;
exports Keep;
begin end.
