unit D7Compare;
{ PORT: FPC compiles "not (A > B)" as "A <= B" (also "not (A < B)", ">=", "<="). For numbers this is the same. For NaN
  every one of these comparisons is False, so the "not" has to give True, and FPC gives False. In the original such a
  test sends a NaN out of the routine (fcomp, sahf, jbe: the jump is taken for NaN); the port went on with it, and units
  lost their position. So a float comparison is never negated with "not" in the port:
    if A > B then begin end else Exit;     or, in a longer condition,     if NotTrue(A > B) and ...
  tools/port/nancheck.py finds the places where this was forgotten. }

{$I oc3.inc}

interface

{ not inline on purpose: the comparison has to be finished before it is negated }
function NotTrue(Comparison: Boolean): Boolean;

implementation

function NotTrue(Comparison: Boolean): Boolean;
begin
  Result := not Comparison;
end;

end.
