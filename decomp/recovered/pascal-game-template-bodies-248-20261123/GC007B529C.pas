unit GC007B529C;
interface
type
TX = class;
TF = class(TObject)
  function dep_00732978(X: TX; N: Cardinal): Boolean;
end;
TG = class(TObject)
  Pad: array[0..$6C-5] of Byte;
  F6C: TF;
end;
TX = class(TObject)
end;
var
  dep_008FA508: TG;
implementation
function TF.dep_00732978(X: TX; N: Cardinal): Boolean; begin Result := False; end;
end.
