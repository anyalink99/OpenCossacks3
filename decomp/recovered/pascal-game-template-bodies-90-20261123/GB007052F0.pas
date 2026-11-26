unit GB007052F0;
interface
type
TOb = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Boolean;
  procedure dep_0089307C(Id: Int64);
  procedure dep_00892984(A: Integer);
end;
TM = class(TObject)
  function dep_008935A8(Id: Int64): TOb;
  function dep_00893754(A, B: Integer): TOb;
  function dep_008936E0(A: Integer): TOb;
  procedure dep_008942C4(O: TOb);
end;
TS = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TM;
end;
TP1 = procedure(Id: Int64); cdecl;
TP2 = function: Integer; cdecl;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: Boolean;
  Pad1: array[0..6] of Byte;
  F2C8: Integer;
  function sub_007052F0(B: Boolean; Id: Int64): Boolean;
end;
var
  dep_008FC160: ^TS;
  dep_008FC8D8: ^Integer;
  dep_008FCC38: ^Integer;
implementation
procedure TOb.dep_0089307C(Id: Int64); begin end;
procedure TOb.dep_00892984(A: Integer); begin end;
function TM.dep_008935A8(Id: Int64): TOb; begin Result := nil; end;
function TM.dep_00893754(A, B: Integer): TOb; begin Result := nil; end;
function TM.dep_008936E0(A: Integer): TOb; begin Result := nil; end;
procedure TM.dep_008942C4(O: TOb); begin end;
function dep_004A6D10(A, B: Integer): Integer; begin Result := 0; end;
function TX.sub_007052F0(B: Boolean; Id: Int64): Boolean;
var O: TOb;
begin
  O := dep_008FC160^.F34.dep_008935A8(Id);
  if O = nil then begin
    if B then O := dep_008FC160^.F34.dep_00893754(0, 0)
    else O := dep_008FC160^.F34.dep_008936E0(0);
    O.dep_0089307C(Id);
    Result := True;
  end else begin
    if B then dep_008FC160^.F34.dep_008942C4(O);
    Result := False;
  end;
  if O.F14 then O.dep_00892984(0);
  TP1(dep_008FC8D8^ + 0)(Id);
  F2C8 := dep_004A6D10(TP2(dep_008FCC38^ + 0), $400);
  F2C0 := True;
end;
end.
