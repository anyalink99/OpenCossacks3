unit MnemonicLifetimeLayout;
interface
uses Tx64MnemonicLifetime;
{$T+}
function SizeNameStorage:Integer;
function OffsetName:Integer;
function OffsetOverloads:Integer;
function TypedNameCell:PAnsiString;
implementation
function SizeNameStorage:Integer; begin Result:=SizeOf(AnsiString); end;
function OffsetName:Integer; var P:TNameGroupFactory; begin P:=nil; Result:=Integer(@P.Name); end;
function OffsetOverloads:Integer; var P:TNameGroupFactory; begin P:=nil; Result:=Integer(@P.Overloads); end;
function TypedNameCell:PAnsiString; var P:TNameGroupFactory; begin P:=nil; Result:=@P.Name; end;
end.
