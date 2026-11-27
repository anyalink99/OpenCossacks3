unit GB004F2750;
interface
type
TP = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: AnsiString;
end;
TX = class(TObject)
  function dep_00425C6C: TP;
  function dep_00425DDC: Integer;
  function sub_004F2750: TP;
end;
function dep_0040C758(V: Integer): string;
implementation
function dep_0040C758(V: Integer): string; begin end;
function TX.dep_00425C6C: TP; begin Result := nil; end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.sub_004F2750: TP;
begin
  Result := dep_00425C6C;
  Result.F10 := 'libtexture' + dep_0040C758(dep_00425DDC);
end;
end.
