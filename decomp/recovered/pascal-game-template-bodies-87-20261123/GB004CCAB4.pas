unit GB004CCAB4;
interface
type
TA = class(TObject)
  function dep_008967B4(const S: AnsiString; B: Byte): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Byte;
  function dep_004CC5FC(A: TA): Integer;
  procedure dep_004CC92C(A: Integer);
  function M(A: TA): Integer;
end;
implementation
function TA.dep_008967B4(const S: AnsiString; B: Byte): Integer; begin Result := 0; end;
function TX.dep_004CC5FC(A: TA): Integer; begin Result := 0; end;
procedure TX.dep_004CC92C(A: Integer); begin end;
function TX.M(A: TA): Integer;
var X: Integer;
begin
  X := dep_004CC5FC(A);
  X := X; X := X;
  A := A;
  if A <> nil then dep_004CC92C(A.dep_008967B4('Deferred', FC));
  Result := X;
end;
end.
