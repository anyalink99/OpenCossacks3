unit ScrollBounds;
interface
{$J-}{$T+}
const ScrollComparisonZero:Single=0.0;
function ScrollComparisonZeroAddress:Pointer;
implementation
function ScrollComparisonZeroAddress:Pointer;
begin Result:=@ScrollComparisonZero;end;
end.
