unit GB00538BDC;
//M TX.sub_00538BDC
interface
type
T3C = class(TObject)
  function dep_00519134(B: Byte): Boolean;
end;
T38 = class(TObject)
  function dep_00530E4C: Integer;
  function dep_00530F90(V: Integer): Boolean;
  procedure dep_00530E8C(V: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$38-$4-1] of Byte;
  F38: T38;
  F3C: T3C;
  procedure V0(const S: AnsiString; A, B: Integer); virtual;
  function dep_00535B90: Boolean;
  function sub_00538BDC: Boolean;
end;
implementation
function T3C.dep_00519134(B: Byte): Boolean; begin Result := False; end;
function T38.dep_00530E4C: Integer; begin Result := 0; end;
function T38.dep_00530F90(V: Integer): Boolean; begin Result := False; end;
procedure T38.dep_00530E8C(V: Integer); begin end;
procedure TX.V0(const S: AnsiString; A, B: Integer); begin end;
function TX.dep_00535B90: Boolean; begin Result := False; end;
function TX.sub_00538BDC: Boolean;
var L: Integer;
begin
  Result := False;
  if not F3C.dep_00519134($25) then Exit;
  if not dep_00535B90 then Exit;
  if F3C.dep_00519134($27) then begin
    if not dep_00535B90 then Exit;
  end else if F3C.dep_00519134($26) then begin
    L := F38.dep_00530E4C;
    if not F38.dep_00530F90(L) then Exit;
    if not dep_00535B90 then Exit;
    F38.dep_00530E8C(L);
  end;
  if not F3C.dep_00519134($1B) then
    V0('Syntax error: Line: %d, Column: %d: ''end'' expected', 0, 0)
  else
    Result := True;
end;
end.
