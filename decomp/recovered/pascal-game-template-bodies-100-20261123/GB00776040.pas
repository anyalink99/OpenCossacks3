unit GB00776040;
interface
type
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Single;
  FAC: Single;
  PadB0: array[0..$204-$B0-1] of Byte;
  F204: Integer;
  F208: Integer;
  F20C: Integer;
  F210: Single;
  F214: Single;
  function dep_00775F00: Single;
  function sub_00776040(P: Integer): Single;
end;
function dep_004A6BA4(A, B: Extended): Extended;
function dep_004A6D18(A, B: Integer): Integer;
implementation
function TX.dep_00775F00: Single; begin Result := 0; end;
function dep_004A6BA4(A, B: Extended): Extended; begin Result := 0; end;
function dep_004A6D18(A, B: Integer): Integer; begin Result := 0; end;
function TX.sub_00776040(P: Integer): Single;
var A, S, O, R: Single; I: Integer;
begin
  S := dep_004A6BA4(FA8 / F204, FAC / F208);
  I := dep_004A6D18(F204, F208);
  O := dep_00775F00 - FA8 / 2;
  A := F214 - 0.5;
  A := I * A;
  R := (P - O - FA8 / 2) / S;
  R := R / F210 + A;
  Result := R;
end;
end.
