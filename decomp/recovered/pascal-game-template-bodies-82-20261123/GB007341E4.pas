unit GB007341E4;
interface
type
TB = class(TObject)
  function dep_00828528(V: Integer): Integer;
end;
TA = class(TObject)
  function dep_00710238: TB;
end;
TX = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TA;
  Pad1: array[0..$13C-$74-1] of Byte;
  F13C: Integer;
  function sub_007341E4(K: TObject; var R: Integer): Integer;
end;
function dep_005B4170(K: TObject): Integer;
function dep_005B415C(K: TObject): Integer;
implementation
function TB.dep_00828528(V: Integer): Integer; begin Result := 0; end;
function TA.dep_00710238: TB; begin Result := nil; end;
function dep_005B4170(K: TObject): Integer; begin Result := 0; end;
function dep_005B415C(K: TObject): Integer; begin Result := 0; end;
function TX.sub_007341E4(K: TObject; var R: Integer): Integer;
begin
  if F13C > 0 then
    Result := dep_005B4170(K)
  else
    Result := dep_005B415C(K);
  R := F70.dep_00710238.dep_00828528(Result);
end;
end.
