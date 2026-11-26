unit GB005A1FF4;
interface
type
TR = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
end;
TCol = class(TObject)
  function dep_00425C6C: TObject;
end;
TX = class(TObject)
  function sub_005A1FF4: TR;
end;
implementation
function TCol.dep_00425C6C: TObject; begin Result := nil; end;
function TX.sub_005A1FF4: TR;
begin
  Result := TR(TCol(Self).dep_00425C6C);
  Result.FC := '<noname>';
end;
end.
