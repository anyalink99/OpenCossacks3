unit Tx64WidthsLayout;
interface
uses Tx64Widths, Tx64State, Tx64Operands;
function SizeAddress:Integer;
function SizeRegister:Integer;
function SizeScalar:Integer;
function OffsetBase:Integer;
function OffsetIndex:Integer;
function OffsetScale:Integer;
function OffsetDisplacement:Integer;
implementation
function SizeAddress:Integer; begin Result:=SizeOf(TMemoryAddress); end;
function SizeRegister:Integer; begin Result:=SizeOf(TRegisterRef); end;
function SizeScalar:Integer; begin Result:=SizeOf(TScalar32); end;
function OffsetBase:Integer; var P:^TMemoryAddress; begin P:=nil; Result:=Integer(@P.Base); end;
function OffsetIndex:Integer; var P:^TMemoryAddress; begin P:=nil; Result:=Integer(@P.Index); end;
function OffsetScale:Integer; var P:^TMemoryAddress; begin P:=nil; Result:=Integer(@P.Scale); end;
function OffsetDisplacement:Integer; var P:^TMemoryAddress; begin P:=nil; Result:=Integer(@P.Displacement); end;
end.
