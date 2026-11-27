unit GC0062AD1C;
interface
type
TGame = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TObject;
  function dep_00710220: TObject;
  function dep_00710238: TObject;
end;
var dep_008FA508: TGame;
implementation
function TGame.dep_00710220: TObject; begin Result := nil; end;
function TGame.dep_00710238: TObject; begin Result := nil; end;
end.
