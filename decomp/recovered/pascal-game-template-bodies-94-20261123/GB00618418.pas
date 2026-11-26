unit GB00618418;
interface
type
TK = class(TObject)
  function dep_00617894(const S: AnsiString): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Boolean;
  Pad1: array[0..2] of Byte;
  F20: TK;
  function dep_0061899C: Boolean;
  function sub_00618418(const S: AnsiString): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TK.dep_00617894(const S: AnsiString): Boolean; begin Result := False; end;
function TX.dep_0061899C: Boolean; begin Result := False; end;
function TX.sub_00618418(const S: AnsiString): Boolean;
begin
  if dep_0040BE30(S, 'Enabled') then begin Result := F1C; Exit; end;
  if dep_0040BE30(S, 'Evaluate') then Result := dep_0061899C
  else Result := F20.dep_00617894(S);
end;
end.
