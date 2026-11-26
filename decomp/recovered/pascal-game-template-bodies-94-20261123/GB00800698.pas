unit GB00800698;
interface
type
TA = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: Byte;
  procedure dep_007FF81C;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TA;
  procedure sub_00800698(const Name: AnsiString; Value: AnsiString);
end;
var dep_008FA624: Integer;
function dep_00895358(var T; N: Integer; const S: AnsiString; Def: Integer): Byte;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_00895358(var T; N: Integer; const S: AnsiString; Def: Integer): Byte; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TA.dep_007FF81C; begin end;
procedure TX.sub_00800698(const Name: AnsiString; Value: AnsiString);
begin
  if dep_0040BE30(Name, 'BlendingMode') then
    F14.FB4 := dep_00895358(dep_008FA624, 1, Value, F14.FB4)
  else if dep_0040BE30(Name, 'ToggleBlendingMode') then
    F14.dep_007FF81C;
end;
end.
