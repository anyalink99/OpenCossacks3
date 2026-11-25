unit GB00722B48;
interface
type
TW2 = class(TObject)
  Pad0: array[0..$113] of Byte;
  F118: Single;
end;
TW1 = class(TObject)
  Pad0: array[0..$CF] of Byte;
  FD4: Integer;
  FD8: Integer;
  Pad1: array[0..$B] of Byte;
  FE8: TW2;
end;
TV00722B48 = class(TObject)
  Pad0: array[0..$1B] of Byte;
  F20: Integer;
  F24: Integer;
  Pad1: array[0..3] of Byte;
  F2C: Boolean;
  function dep_0071D89C: TW1;
  function sub_00722B48(X, Y: Integer): Boolean;
end;
function dep_004A6B30(V, A, B: Single): Boolean;
function dep_004A6A5C(V: Single): Integer;
implementation
function dep_004A6B30(V, A, B: Single): Boolean;
begin Result := False; end;
function dep_004A6A5C(V: Single): Integer;
begin Result := 0; end;
function TV00722B48.dep_0071D89C: TW1;
begin Result := nil; end;
function TV00722B48.sub_00722B48(X, Y: Integer): Boolean;
var M: Integer;
begin
  Result := False;
  if not F2C then begin
    if dep_004A6B30(X, 0, F20) and dep_004A6B30(Y, 0, F24) then Result := True;
  end else begin
    M := dep_004A6A5C(dep_0071D89C.FE8.F118);
    if dep_004A6B30(X, M, dep_0071D89C.FD4 + M) and dep_004A6B30(Y, M, M + dep_0071D89C.FD8) then Result := True;
  end;
end;
end.
