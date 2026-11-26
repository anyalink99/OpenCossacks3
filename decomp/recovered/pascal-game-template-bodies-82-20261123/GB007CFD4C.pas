unit GB007CFD4C;
interface
type
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Pointer;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  function sub_007CFD4C: Boolean;
end;
function dep_004A3768(A, B: Pointer): Boolean;
var dep_008FC984: Pointer;
implementation
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
function dep_004A3768(A, B: Pointer): Boolean; begin Result := False; end;
function TX.sub_007CFD4C: Boolean;
var I: Integer;
begin
  for I := 1 to dep_004C9D90 - 1 do
    if not dep_004A3768(dep_004C9D70(I).F38, dep_008FC984) or not dep_004C9D70(I).sub_007CFD4C then begin
      Result := False;
      Exit;
    end;
  Result := True;
end;
end.
