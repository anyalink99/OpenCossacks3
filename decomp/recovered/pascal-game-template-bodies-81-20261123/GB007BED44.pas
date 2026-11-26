unit GB007BED44;
interface
type
TX = class(TObject)
  Pad: array[0..$88-4-1] of Byte;
  F88: Single;
  F8C: Single;
  function dep_007B1F4C: Integer;
  function sub_007BED44: Single;
end;
function dep_004A698C(X: Single): Integer;
implementation
function TX.dep_007B1F4C: Integer; begin Result := 0; end;
function dep_004A698C(X: Single): Integer; begin Result := 0; end;
function TX.sub_007BED44: Single;
var N, I, S: Integer;
begin
  N := dep_007B1F4C - 1;
  if N >= 1 then Dec(N);
  I := 1;
  S := 0;
  while S < N do
  begin
    Inc(I);
    S := S + dep_004A698C(2 * Pi * F8C * I / F88);
  end;
  Result := I * F8C;
end;
end.
