unit D7Compare;
{ PORT: a NaN in a float comparison. FPC answers False to every ordered comparison of a NaN (and True to "<>"). The
  original does fcomp, fnstsw, sahf and a jump, and a NaN sets the flags of "below" and of "equal" together. So the jump
  of the original decides, not the operator in the source:
    ja, jbe, je, jne (seta, setbe, sete, setne)   a NaN goes where EQUAL values go
    jb, jae          (setb, setae)                a NaN goes where the values go for which "below" is true
  For fcomp of A (in the register) with B:
    the branch runs for      jumps            write
    A > B                    jbe over it      if A > B
    A <= B                   ja over it       if NotTrue(A > B)
    A >= B                   jb over it       if A >= B              NotTrue(A < B) would let the NaN in
    A < B                    jae over it      if NotTrue(A >= B)
    A = B                    jne over it      if not ((A < B) or (A > B))
    A <> B                   je over it       if (A < B) or (A > B)
  With the constant or B in the register the same table holds with A and B exchanged. FPC also compiles "not (A > B)"
  as "A <= B": never negate one float comparison with "not", use NotTrue. A "not" around "and" / "or" is right.
  tools/port/nancmp.py compares every such place with the original; the open ones are in tools/port/nancmp.txt. }

{$I oc3.inc}

interface

{ not inline on purpose: the comparison has to be finished before it is negated }
function NotTrue(Comparison: Boolean): Boolean;
{ A = B of the original for operands that are not to be written twice; "not SameOrNaN(A, B)" is its A <> B }
function SameOrNaN(const A, B: Extended): Boolean;

implementation

function NotTrue(Comparison: Boolean): Boolean;
begin
  Result := not Comparison;
end;

function SameOrNaN(const A, B: Extended): Boolean;
begin
  Result := not ((A < B) or (A > B));
end;

end.
