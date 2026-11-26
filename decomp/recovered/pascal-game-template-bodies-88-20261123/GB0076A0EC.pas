unit GB0076A0EC;
interface
type
TQ = class(TObject)
  Pad0: array[0..$BC-5] of Byte;
  FBC: Integer;
end;
TXProgressBarTypeOffsetHeight = class(TObject)
  F4: TQ;
  F8: Integer;
  FC: Integer;
  procedure M16(A: Single);
end;
function dep_004A2B6C(X, Y, Z: Single): Single;
function dep_004A698C(S: Single): Integer;
implementation
function dep_004A2B6C(X, Y, Z: Single): Single; begin Result := 0; end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
procedure TXProgressBarTypeOffsetHeight.M16(A: Single);
begin
  F4.FBC := dep_004A698C(dep_004A2B6C(F8, FC, A));
end;
end.
