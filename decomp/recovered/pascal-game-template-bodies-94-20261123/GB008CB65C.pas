unit GB008CB65C;
interface
type
TV = class(TObject)
  procedure dep_00865458(const A, B: AnsiString);
end;
TW = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TV;
end;
TD = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TW;
end;
TX = class(TObject)
  function dep_008CB514: Boolean;
  procedure dep_008CAA5C;
  procedure ActionAddStackVariableExecute(Sender: TObject);
end;
function dep_00705944: TD;
function dep_00440ED0(const ACaption, APrompt, ADefault: AnsiString): AnsiString;
procedure dep_00440B90(const Msg: AnsiString);
function dep_0040C138(const S: AnsiString): AnsiString;
implementation
procedure TV.dep_00865458(const A, B: AnsiString); begin end;
function TX.dep_008CB514: Boolean; begin Result := False; end;
procedure TX.dep_008CAA5C; begin end;
function dep_00705944: TD; begin Result := nil; end;
function dep_00440ED0(const ACaption, APrompt, ADefault: AnsiString): AnsiString; begin end;
procedure dep_00440B90(const Msg: AnsiString); begin end;
function dep_0040C138(const S: AnsiString): AnsiString; begin end;
procedure TX.ActionAddStackVariableExecute(Sender: TObject);
var S: AnsiString; I: Integer;
begin
  if not dep_008CB514 and (dep_00705944.F50 <> nil) then begin
    S := dep_00440ED0('Add new stack variable', 'Name = value', S);
    I := Pos('=', S);
    if I <= 1 then
      dep_00440B90('Invalid format')
    else begin
      dep_00705944.F50.F18.dep_00865458(Copy(S, 1, I - 1), dep_0040C138(Copy(S, I + 1, Length(S))));
      dep_008CAA5C;
    end;
  end;
end;
end.
