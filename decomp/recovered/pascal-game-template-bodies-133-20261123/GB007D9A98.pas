unit GB007D9A98;
interface
type
TX3DArray = array of array of array of Integer;
TRec = record
  X, Y: Integer;
  L: TX3DArray;
end;
TRecArr = array[0..1000] of TRec;
PRecArr = ^TRecArr;
TX = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: PRecArr;
  procedure sub_007D9A98(A, B, C: Integer);
end;
function dep_004A6D18(A, B: Integer): Integer;
function dep_004A63D4(X: Single): Single;
function dep_00439FBC(const X: Extended): Integer;
function dep_004A648C(I: Integer; E: Single): Single;
function dep_004A6A5C(X: Single): Integer;
implementation
function dep_004A6D18(A, B: Integer): Integer; begin Result := 0; end;
function dep_004A63D4(X: Single): Single; begin Result := 0; end;
function dep_00439FBC(const X: Extended): Integer; begin Result := 0; end;
function dep_004A648C(I: Integer; E: Single): Single; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
procedure TX.sub_007D9A98(A, B, C: Integer);
var N, I, J, D: Integer;
begin
  N := dep_00439FBC(dep_004A63D4(dep_004A6D18(B, C)));
  SetLength(F68^[A].L, N);
  for I := 0 to N - 1 do
  begin
    D := dep_004A6A5C(dep_004A648C(I + 1, 2));
    N := dep_004A6D18(dep_00439FBC(C / D), 1);
    SetLength(F68^[A].L[I], N);
    for J := 0 to High(F68^[A].L[I]) do
    begin
      N := dep_004A6D18(dep_00439FBC(B / D), 1);
      SetLength(F68^[A].L[I][J], N);
    end;
  end;
end;
end.
