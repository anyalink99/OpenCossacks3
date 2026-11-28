unit GB007CC340;
interface
type
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  TMatrix = array[0..3] of TVector;
  TNode = class(TObject)
    Pad: array[0..$1C-5] of Byte;
    F1C: TVector;
  end;
  TX = class(TObject)
    Pad: array[0..$48-5] of Byte;
    F48: TNode;
    F4C: TNode;
    Pad2: array[0..$DC-$50-1] of Byte;
    FDC: TAffineVector;
    FE8: TAffineVector;
    FF4: TAffineVector;
    F100: TAffineVector;
    F10C: Boolean;
    function sub_007CC340: TAffineVector;
  end;
function dep_004A2A94(const V1, V2: TVector): TVector;
procedure dep_004A229C(var V: TVector; const A: TVector);
procedure dep_004A225C(var V: TVector; X, Y, Z, W: Single);
procedure dep_004A3418(var V: TVector);
function dep_004A4910(const V: TAffineVector; const M: TMatrix): TAffineVector;
implementation
function dep_004A2A94(const V1, V2: TVector): TVector; begin end;
procedure dep_004A229C(var V: TVector; const A: TVector); begin end;
procedure dep_004A225C(var V: TVector; X, Y, Z, W: Single); begin end;
procedure dep_004A3418(var V: TVector); begin end;
function dep_004A4910(const V: TAffineVector; const M: TMatrix): TAffineVector; begin end;
function TX.sub_007CC340: TAffineVector;
var M: TMatrix;
begin
  if F10C then
  begin
    dep_004A229C(M[0], dep_004A2A94(F4C.F1C, F48.F1C));
    dep_004A229C(M[1], F4C.F1C);
    dep_004A229C(M[2], F48.F1C);
    dep_004A225C(M[3], 0, 0, 0, 0);
    M[0][3] := 0;
    M[1][3] := 0;
    M[2][3] := 0;
    M[3][3] := 0;
    dep_004A3418(M[0]);
    dep_004A3418(M[1]);
    dep_004A3418(M[2]);
    F100 := dep_004A4910(FF4, M);
    FE8 := dep_004A4910(FDC, M);
    F10C := False;
  end;
  Result := FE8;
end;
end.
