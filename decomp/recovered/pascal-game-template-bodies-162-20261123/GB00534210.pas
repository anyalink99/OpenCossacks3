unit GB00534210;
interface
type
TA = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$18-$C-1] of Byte;
  F18: Integer;
  function dep_0051F254: Boolean;
  function dep_0051F270: Boolean;
  function dep_0051F3F4: Boolean;
end;
TB = class(TObject) end;
TR = class(TObject)
  function dep_00529FD4(P: Pointer; A: TA): Boolean;
  function dep_0052A074(P: Pointer; A: TB): Boolean;
  function dep_0052A34C(P: Pointer; A: TA): Boolean;
end;
TX = class(TObject)
  procedure V0(const S: AnsiString; L, C: Integer); virtual;
  function dep_0052F5A8: Boolean;
  function dep_0052F560: Pointer;
  function dep_00530D0C(I: Integer; B: TB): Boolean;
  function sub_00534210(A, B: TA): Boolean;
public
  Pad0: array[0..$20-5] of Byte;
  F20: TR;
  Pad1: array[0..3] of Byte;
  F28: TA;
end;
implementation
function TA.dep_0051F254: Boolean; begin Result := False; end;
function TA.dep_0051F270: Boolean; begin Result := False; end;
function TA.dep_0051F3F4: Boolean; begin Result := False; end;
function TR.dep_00529FD4(P: Pointer; A: TA): Boolean; begin Result := False; end;
function TR.dep_0052A074(P: Pointer; A: TB): Boolean; begin Result := False; end;
function TR.dep_0052A34C(P: Pointer; A: TA): Boolean; begin Result := False; end;
procedure TX.V0(const S: AnsiString; L, C: Integer); begin end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_0052F560: Pointer; begin Result := nil; end;
function TX.dep_00530D0C(I: Integer; B: TB): Boolean; begin Result := False; end;
function TX.sub_00534210(A, B: TA): Boolean;
begin

  Result := False;
  if dep_0052F5A8 and A.dep_0051F254 and B.dep_0051F270 and A.dep_0051F3F4 then
    if A.F18 <> B.F8 then
      V0('Internal error: Line: %d, Column: %d: Invalid record usage', 0, 0)
    else begin
      B := B;
      if not B.dep_0051F254 then F28 := B
      else begin
        if not F20.dep_00529FD4(dep_0052F560, A) then Exit;
        if not (F20.dep_0052A074(dep_0052F560, TB(Cardinal(B))) and
        dep_00530D0C(B.F18, TB(Cardinal(B))) and F20.dep_0052A34C(dep_0052F560, F28)) then Exit;
      end;
      Result := True;
    end;
end;
end.
