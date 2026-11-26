unit GB004EF3DC;
interface
type
TC = class(TObject)
  function dep_00425DDC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TC;
  function M: Boolean;
end;
implementation
function TC.dep_00425DDC: Integer; begin Result := 0; end;
function TX.M: Boolean;
begin
  Result := (F34 <> nil) and (F34.dep_00425DDC > 0);
end;
end.
