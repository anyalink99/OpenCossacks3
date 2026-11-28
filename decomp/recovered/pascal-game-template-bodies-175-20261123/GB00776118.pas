unit GB00776118;
interface
type
  TX = class(TObject)
    Pad: array[0..$A8-5] of Byte;
    FA8: Single;
    FAC: Single;
    Pad2: array[0..$204-$B0-1] of Byte;
    F204: Integer;
    F208: Integer;
    F20C: Integer;
    F210: Single;
    F214: Integer;
    F218: Single;
    function dep_00775FA0: Single;
    function sub_00776118(X: Integer): Single;
  end;
function dep_004A6BA4(const A, B: Extended): Extended;
function dep_004A6D18(A, B: Integer): Integer;
implementation
function dep_004A6BA4(const A, B: Extended): Extended; begin Result := 0; end;
function dep_004A6D18(A, B: Integer): Integer; begin Result := 0; end;
function TX.dep_00775FA0: Single; begin Result := 0; end;
function TX.sub_00776118(X: Integer): Single;
var C, A, B, R: Single;
  N: Integer;
begin
  A := dep_004A6BA4(FA8 / F204, FAC / F208);
  N := dep_004A6D18(F204, F208);
  B := dep_00775FA0 - FAC / 2;
  C := 0.5 - F218;
  C := N * C;
  R := (X - B - FAC / 2) / A;
  R := R / F210 + C;
  Result := R;
end;
end.
