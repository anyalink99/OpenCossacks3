unit GC007D496C;
interface
type
TTerrain = class(TObject)
  function dep_00810498(X, Z: Single): Single;
end;
TProj = class(TObject)
  function dep_007101F8: TTerrain;
end;
TDTM = class(TObject)
  function dep_00872DBC: Extended;
end;
var
  dep_008FA508: TProj;
implementation
function TTerrain.dep_00810498(X, Z: Single): Single; begin Result := 0; end;
function TProj.dep_007101F8: TTerrain; begin Result := nil; end;
function TDTM.dep_00872DBC: Extended; begin Result := 0; end;
end.
