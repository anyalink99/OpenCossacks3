unit GB007226C8;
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
TV007226C8 = class(TObject)
  Pad0: array[0..$A7] of Byte;
  FAC: array of array of Single;
  function dep_0071D89C: TW1;
  function sub_007226C8(X1, X2, Y1, Y2: Integer; A, B: Single): Boolean;
end;
function dep_00439FEC(X: Extended): Integer;
implementation
function dep_00439FEC(X: Extended): Integer;
begin Result := 0; end;
function TV007226C8.dep_0071D89C: TW1;
begin Result := nil; end;
function TV007226C8.sub_007226C8(X1, X2, Y1, Y2: Integer; A, B: Single): Boolean;
var W, H, MaxX, MaxY, I, J: Integer;
begin
  if (1E-6 > A) or (1E-6 > 90 - B) then begin
    Result := True;
    Exit;
  end;
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  J := dep_00439FEC(dep_0071D89C.FE8.F118) * 2;
  Inc(W, J);
  MaxX := W;
  Inc(J, H);
  MaxY := J;
  Result := True;
  if (X1 < 0) or (X2 > MaxX) or (Y1 < 0) or (Y2 > MaxY) then begin
    Result := False;
    Exit;
  end;
  for I := X1 to X2 - 1 do
    for J := Y1 to Y2 - 1 do
      if (I > 0) and (J > 0) and (I < MaxX) and (J < MaxY) then
        if (FAC[I][J] < A) or (FAC[I][J] > B) then begin
          Result := False;
          Exit;
        end;
end;
end.
