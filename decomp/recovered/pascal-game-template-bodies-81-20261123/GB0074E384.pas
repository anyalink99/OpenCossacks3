unit GB0074E384;
//SYM TX.SetMapStateMachineFileName
interface
type
TM = class;
TK = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TM;
  procedure dep_00862854(const S: AnsiString);
end;
TM = class(TObject) Pad0: array[0..$58-5] of Byte; F58: TK; end;
TR = class(TObject) Pad0: array[0..$5C-5] of Byte; F5C: TM; end;
TX = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..3] of Byte;
  F14: TR;
  procedure SetMapStateMachineFileName(const S: AnsiString);
end;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
procedure TK.dep_00862854(const S: AnsiString); begin end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TX.SetMapStateMachineFileName(const S: AnsiString);
begin
  if dep_004C3618(FC + S) then begin
    F14.F5C.F58.dep_00862854(FC + S);
    F14.F5C.F58.F10 := F14.F5C;
  end;
end;
end.
