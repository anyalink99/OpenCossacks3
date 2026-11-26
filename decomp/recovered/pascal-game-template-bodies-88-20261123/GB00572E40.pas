unit GB00572E40;
interface
type
TQ = class(TObject)
  function dep_00572B04(S: AnsiString): Pointer;
end;
TX = class(TObject)
  function dep_00572F90(S: AnsiString): TQ;
  function sub_00572E40(A, B: AnsiString): Pointer;
end;
implementation
function TQ.dep_00572B04(S: AnsiString): Pointer; begin Result := nil; end;
function TX.dep_00572F90(S: AnsiString): TQ; begin Result := nil; end;
function TX.sub_00572E40(A, B: AnsiString): Pointer;
var O: TQ;
begin
  O := dep_00572F90(A);
  if O <> nil then
    Result := O.dep_00572B04(B)
  else
    Result := nil;
end;
end.
