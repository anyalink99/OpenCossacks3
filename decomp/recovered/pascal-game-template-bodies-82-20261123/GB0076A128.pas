unit GB0076A128;
interface
type
TA = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: Integer;
end;
TX = class(TObject)
  F4: TA;
  F8: Integer;
  FC: Integer;
  procedure sub_0076A128(V: Single);
end;
function dep_004A698C(A, B: Single): Integer;
function dep_004A2B6C(A, B: Single): Single;
implementation
function dep_004A698C(A, B: Single): Integer; begin Result := 0; end;
function dep_004A2B6C(A, B: Single): Single; begin Result := 0; end;
procedure TX.sub_0076A128(V: Single);
begin
  F4.FB8 := dep_004A698C(F8, dep_004A2B6C(FC, V));
end;
end.
