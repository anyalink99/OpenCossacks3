unit GB0040939Cg;
interface
type TR = packed record A, B, C, D, E: Integer; F: Int64; end;
procedure sub_0040939C(const S: TR; var D: TR);
implementation
type TI64 = packed record Lo, Hi: Integer; end;
procedure sub_0040939C(const S: TR; var D: TR);
var L, H: Integer;
begin
  D.A := S.A; D.B := S.B; D.C := S.C; D.D := S.D; D.E := S.E;
  L := TI64(S.F).Lo; H := TI64(S.F).Hi;
  TI64(D.F).Lo := L; TI64(D.F).Hi := H;
end;
end.
