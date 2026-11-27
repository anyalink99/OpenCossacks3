unit GB00824DA0;
interface
type
TV3 = array[0..2] of Single;
TBox = record Mn, Mx: TV3; end;
TRF = record L, T, R, B: Single; end;
TM = record A, B, C: Single; end;
TFC = class(TObject)
  Pd: array[0..$64-5] of Byte; F64: Boolean; Pd2: array[0..$A8-$65-1] of Byte; FA8: Pointer;
  function dep_007C7DB8: string;
  function dep_004CA480: Pointer;
end;
TC007C3160 = class(TFC) end;
TOb = class(TObject)
  Pd: array[0..$C-5] of Byte; FC: TFC;
  procedure dep_0081F930(var B: TBox);
end;
TObA = array[0..$FFFFF] of TOb;
TCell = class(TObject) Pd: Integer; F8: ^TObA; FC: Integer; end;
TCA = array[0..$FFFFF] of TCell;
TCAA = array[0..$FFFFF] of ^TCA;
TX = class(TObject)
  Pd: array[0..$BC-5] of Byte; FBC: ^TCAA; Pd2: array[0..$14D-$C0-1] of Byte; F14D, F14E: Byte;
  function dep_00822048(X: Single): Integer;
  function dep_008220C4(Y: Single): Integer;
  function sub_00824DA0(P4: Pointer; const P8: string; A, B, Rad: Single): Boolean;
end;
function dep_0040BE30(const S1, S2: string): Boolean;
procedure dep_004A21A0(var M: TM; P: Pointer);
procedure dep_004C541C(var B: TBox; const M: TM);
function dep_004A6B7C(A, B: Single): Single;
function dep_004A6BEC(A, B: Single): Single;
function dep_0050FF64(const R: TRF; A, B, Rad: Single): Boolean;
implementation
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
procedure dep_004A21A0(var M: TM; P: Pointer); begin end;
procedure dep_004C541C(var B: TBox; const M: TM); begin end;
function dep_004A6B7C(A, B: Single): Single; begin Result := 0; end;
function dep_004A6BEC(A, B: Single): Single; begin Result := 0; end;
function dep_0050FF64(const R: TRF; A, B, Rad: Single): Boolean; begin Result := False; end;
function TFC.dep_007C7DB8: string; begin Result := ''; end;
function TFC.dep_004CA480: Pointer; begin Result := nil; end;
procedure TOb.dep_0081F930(var B: TBox); begin end;
function TX.dep_00822048(X: Single): Integer; begin Result := 0; end;
function TX.dep_008220C4(Y: Single): Integer; begin Result := 0; end;
function TX.sub_00824DA0(P4: Pointer; const P8: string; A, B, Rad: Single): Boolean;
var T: Single; I, J, K: Integer; C: TCell; X0, X1, Y0: Integer; Bx: TBox; Q: TRF; R: TRF; M: TM; O: TOb;
begin
  Result := False;
  Q.L := A - Rad;
  Q.T := B - Rad;
  Q.R := A + Rad;
  Q.B := B + Rad;
  X0 := dep_00822048(Q.L);
  Y0 := dep_008220C4(Q.T);
  X1 := dep_00822048(Q.R);
  for J := Y0 to dep_008220C4(Q.B) do
    for I := X0 to X1 do
    begin
      C := FBC^[I]^[J];
      for K := 0 to C.FC - 1 do
      begin
        O := C.F8^[K];
        if O.FC.F64 and (O.FC is TC007C3160) and ((P4 = nil) or (O.FC.FA8 = P4)) and ((P8 = '') or dep_0040BE30(O.FC.dep_007C7DB8, P8)) then
            begin
              dep_004A21A0(M, O.FC.dep_004CA480);
              O.dep_0081F930(Bx);
              T := Bx.Mn[1]; Bx.Mn[1] := Bx.Mn[2]; Bx.Mn[2] := T;
              T := Bx.Mx[1]; Bx.Mx[1] := Bx.Mx[2]; Bx.Mx[2] := T;
              dep_004C541C(Bx, M);
              R.L := dep_004A6B7C(Bx.Mn[F14D], Bx.Mx[F14D]);
              R.T := dep_004A6B7C(Bx.Mn[F14E], Bx.Mx[F14E]);
              R.R := dep_004A6BEC(Bx.Mx[F14D], Bx.Mn[F14D]);
              R.B := dep_004A6BEC(Bx.Mx[F14E], Bx.Mn[F14E]);
              if dep_0050FF64(R, A, B, Rad) then
              begin
                Result := True;
                Exit;
              end;
            end;
      end;
    end;
end;
end.
