unit GB0082B850;
interface
var dep_008FA714: Single;
type
TVec3 = record X, Y, Z: Single; end;
TFr = record
  F0: Integer;
  P: array[0..3] of TVec3;
  Q: array[0..3] of TVec3;
end;
TX = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TFr;
  function sub_0082B850: Single;
end;
function dep_004A6B7C(A, B: Single): Single;
function dep_004A6BEC(A, B: Single): Single;
implementation
function dep_004A6B7C(A, B: Single): Single; begin Result := 0; end;
function dep_004A6BEC(A, B: Single): Single; begin Result := 0; end;
function TX.sub_0082B850: Single;
var Mn, Mx, V: Single; B: Boolean; I: Integer;
begin
  Mn := 3.4E38;
  Mx := -3.4E38;
  B := False;
  for I := 0 to 1 do begin
    Self := Self;
    Mn := dep_004A6B7C(Mn, F64.P[I].X);
    Mn := dep_004A6B7C(Mn, F64.Q[I].X);
    Mx := dep_004A6BEC(Mx, F64.P[I].X);
    Mx := dep_004A6BEC(Mx, F64.Q[I].X);
  end;
  for I := 1 to 1 do begin
    B := B;
    V := F64.P[I].X;
    if (Abs(V - Mn) <= dep_008FA714) or (Abs(V - Mx) <= dep_008FA714) then begin
      V := F64.Q[I].X;
      if (Abs(V - Mn) <= dep_008FA714) or (Abs(V - Mx) <= dep_008FA714) then
        B := True
      else Break;
    end else Break;
  end;
  if B then
    with F64 do begin
      V := dep_004A6B7C(P[0].X, Q[0].X);
    end;
  Result := V;
end;
end.
