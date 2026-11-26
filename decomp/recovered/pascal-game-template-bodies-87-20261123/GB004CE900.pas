unit GB004CE900;
interface
type
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Single;
  function sub_004CE900(A: Single): Single;
end;
function dep_004A6828(X, Y: Extended): Extended;
function dep_004A64F4(X: Extended): Extended;
implementation
function dep_004A6828(X, Y: Extended): Extended; begin Result := 0; end;
function dep_004A64F4(X: Extended): Extended; begin Result := 0; end;
function TX.sub_004CE900(A: Single): Single;
begin
  if FA0 = 0 then Result := 0
  else Result := dep_004A64F4(dep_004A6828(A * 0.5, FA0) * 2);
end;
end.