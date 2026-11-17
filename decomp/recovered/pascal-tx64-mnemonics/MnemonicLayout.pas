unit MnemonicLayout;
interface
uses Tx64Mnemonics, DsCodegen;
function SizeShape:Integer;
function SizePattern:Integer;
function SizeArgument:Integer;
function OffsetOwner:Integer;
function OffsetShape:Integer;
function OffsetLeft:Integer;
function OffsetRight:Integer;
function OffsetLeftWidth:Integer;
function OffsetRightWidth:Integer;
function OffsetName:Integer;
function OffsetOverloads:Integer;
function OffsetGroups:Integer;
implementation
function SizeShape:Integer; begin Result:=SizeOf(TEncodingShape); end;
function SizePattern:Integer; begin Result:=SizeOf(TArgumentPattern); end;
function SizeArgument:Integer; begin Result:=SizeOf(TArgument); end;
function OffsetOwner:Integer; var P:TMnemonicView; begin P:=nil; Result:=Integer(@P.Owner); end;
function OffsetShape:Integer; var P:TMnemonicView; begin P:=nil; Result:=Integer(@P.Shape); end;
function OffsetLeft:Integer; var P:TMnemonicView; begin P:=nil; Result:=Integer(@P.Left); end;
function OffsetRight:Integer; var P:TMnemonicView; begin P:=nil; Result:=Integer(@P.Right); end;
function OffsetLeftWidth:Integer; var P:TMnemonicView; begin P:=nil; Result:=Integer(@P.Left.Width); end;
function OffsetRightWidth:Integer; var P:TMnemonicView; begin P:=nil; Result:=Integer(@P.Right.Width); end;
function OffsetName:Integer; var P:TNameGroupView; begin P:=nil; Result:=Integer(@P.Name); end;
function OffsetOverloads:Integer; var P:TNameGroupView; begin P:=nil; Result:=Integer(@P.Overloads); end;
function OffsetGroups:Integer; var P:TMnemonicLibraryView; begin P:=nil; Result:=Integer(@P.Groups); end;
end.
