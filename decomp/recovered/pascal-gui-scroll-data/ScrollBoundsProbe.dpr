library ScrollBoundsProbe;
{$T+}
uses ScrollBounds;
type PSourceSingle=^Single;
function CheckType:PSourceSingle;
begin Result:=@ScrollComparisonZero;end;
exports ScrollComparisonZeroAddress,CheckType;
begin end.
