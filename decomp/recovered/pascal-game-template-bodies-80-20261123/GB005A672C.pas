unit GB005A672C;
interface
type
TIt = class(TObject)
  Pad0: array[0..$10-4-1] of Byte;
  F10: AnsiString;
  Pad1: array[0..$1C-$14-1] of Byte;
  F1C: Integer;
end;
T20 = class(TObject)
  function dep_004F1EF4(const S: AnsiString; A, B: Integer): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$20-4-1] of Byte;
  F20: T20;
  function dep_00425C6C: TIt;
  function dep_00425DDC: Integer;
  function sub_005A672C: TIt;
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
function T20.dep_004F1EF4(const S: AnsiString; A, B: Integer): Integer; begin Result := 0; end;
function TX.dep_00425C6C: TIt; begin Result := nil; end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function dep_0040C758(V: Integer): AnsiString; begin end;
function TX.sub_005A672C: TIt;
begin
  Result := dep_00425C6C;
  Result.F10 := 'DefaultName' + dep_0040C758(dep_00425DDC - 1);
  Result.F1C := F20.dep_004F1EF4('mat_' + dep_0040C758(Integer(Result)), 0, 0);
end;
end.
