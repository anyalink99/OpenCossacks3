unit Tx64OperandsLayout;
interface
uses Tx64Operands;
function SizeRegister:Integer;
function SizeOperand:Integer;
function OffsetBase:Integer;
function OffsetIndex:Integer;
function OffsetScale:Integer;
function OffsetDisplacement:Integer;
function OffsetImmediate:Integer;
function OffsetSymbol:Integer;
function OffsetFixup:Integer;
implementation
function SizeRegister:Integer; begin Result:=SizeOf(TRegisterRef); end;
function SizeOperand:Integer; begin Result:=SizeOf(TOperand); end;
function OffsetBase:Integer; var P:POperand; begin P:=nil; Result:=Integer(@P.Base); end;
function OffsetIndex:Integer; var P:POperand; begin P:=nil; Result:=Integer(@P.Index); end;
function OffsetScale:Integer; var P:POperand; begin P:=nil; Result:=Integer(@P.Scale); end;
function OffsetDisplacement:Integer; var P:POperand; begin P:=nil; Result:=Integer(@P.Displacement); end;
function OffsetImmediate:Integer; var P:POperand; begin P:=nil; Result:=Integer(@P.Immediate); end;
function OffsetSymbol:Integer; var P:POperand; begin P:=nil; Result:=Integer(@P.Symbol); end;
function OffsetFixup:Integer; var P:POperand; begin P:=nil; Result:=Integer(@P.Fixup); end;
end.
