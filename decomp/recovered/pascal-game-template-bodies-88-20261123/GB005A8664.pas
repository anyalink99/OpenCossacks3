unit GB005A8664;
{$G+}
interface
uses GC005A8664;
type
TX = class(TObject)
  Pad0: array[0..$268-5] of Byte;
  F268: Integer;
  Pad1: array[0..$274-$26C-1] of Byte;
  F274: Integer;
  Pad2: array[0..3] of Byte;
  F27C: Integer;
  F280: Integer;
  Pad3: array[0..$290-$284-1] of Byte;
  F290: Boolean;
  procedure sub_005A8664(A, B, C, D, E: Integer);
end;
implementation
procedure TX.sub_005A8664(A, B, C, D, E: Integer);
var P: TPoint;
begin
  if F290 then begin
    if A = F268 then begin
      dep_00900070.dep_00496C34(P);
      F27C := P.X;
      F280 := F274;
    end;
  end else if A = F268 then begin
    dep_00900070.dep_00496C34(P);
    F27C := P.Y;
    F280 := F274;
  end;
end;
end.
