unit GB00726FF8;
interface
type
TSingles = array[0..0] of Single;
PSingles = ^TSingles;
TRows = array[0..0] of PSingles;
PRows = ^TRows;
TE8 = class(TObject)
  Pad0: array[4..$117] of Byte;
  F118: Single;
end;
TC8 = class(TObject)
  function dep_0082EDCC(I, J: Integer): Single;
  procedure dep_0082EE04(I, J: Integer; V: Single);
end;
TG = class(TObject)
  Pad0: array[4..$C7] of Byte;
  FC8: TC8;
  Pad1: array[$CC..$D3] of Byte;
  FD4: Integer;
  FD8: Integer;
  Pad2: array[$DC..$E7] of Byte;
  FE8: TE8;
end;
TX = class(TObject)
  Pad0: array[4..$9B] of Byte;
  F9C: PRows;
  function dep_0071D89C: TG;
  procedure sub_00726FF8(X, Y: Integer; R, V: Single);
end;
function dep_00439FEC(const X: Extended): Integer;
function dep_00439FBC(const X: Extended): Integer;
function dep_004A6B30(A, B, C: Single): Boolean;
implementation
function TC8.dep_0082EDCC(I, J: Integer): Single; begin Result := 0; end;
procedure TC8.dep_0082EE04(I, J: Integer; V: Single); begin end;
function TX.dep_0071D89C: TG; begin Result := nil; end;
function dep_00439FEC(const X: Extended): Integer; begin Result := 0; end;
function dep_00439FBC(const X: Extended): Integer; begin Result := 0; end;
function dep_004A6B30(A, B, C: Single): Boolean; begin Result := False; end;
procedure TX.sub_00726FF8(X, Y: Integer; R, V: Single);
var
  W, H, X0, Y0, X1, Y1, K: Integer;
  A, B, C, D: Single;
  I, J, E: Integer;
begin
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  K := dep_00439FEC(dep_0071D89C.FE8.F118);
  A := X - R + W div 2;
  B := X + R + W div 2;
  C := -Y - R + H div 2;
  D := -Y + R + H div 2;
  X0 := dep_00439FEC(A);
  Y0 := dep_00439FEC(C);
  X1 := dep_00439FBC(B);
  Y1 := dep_00439FBC(D);
  for I := X0 to X1 do
    for J := Y0 to Y1 do
    begin
      E := W;
      E := I;
      E := J;
      if dep_004A6B30(I, 0, W) and dep_004A6B30(J, 0, H) then
        if Sqr(R) >= Sqr(I - X - W div 2) + Sqr(Y + J - H div 2) then
          if Sqr(I - X - W div 2) + Sqr(Y + J - H div 2) < F9C[K + I][K + J] then
          begin
            dep_0071D89C.FC8.dep_0082EE04(I, J, V);
            F9C[K + I][K + J] := Sqr(I - X - W div 2) + Sqr(Y + J - H div 2);
          end
          else
            dep_0071D89C.FC8.dep_0082EE04(I, J, dep_0071D89C.FC8.dep_0082EDCC(I, J));
    end;
end;
end.
