unit GB00409368a;
interface
type
TPt = record
  X, Y: Integer;
end;
TR = record
  A: Integer;
  B: TPt;
end;
PR = ^TR;
procedure sub_00409368(S, D: PR);
implementation
procedure sub_00409368(S, D: PR);
var X, Y: Integer;
begin
  D.A := S.A;
  X := S.B.X; Y := S.B.Y;
  D.B.X := X; D.B.Y := Y;
end;
end.
