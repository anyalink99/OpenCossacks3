unit GB007713DC;
interface
type
TK = class(TObject)
  class function dep_005A23CC: Boolean;
end;
TKClass = class of TK;
T5C = class(TObject)
  procedure dep_004CFF0C;
end;
T40 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
  procedure dep_007704C8;
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: T40;
  procedure Run;
end;
function dep_008CECB0(const S: AnsiString): AnsiString;
var dep_005A2184: TKClass;
implementation
class function TK.dep_005A23CC: Boolean; begin Result := False; end;
procedure T5C.dep_004CFF0C; begin end;
procedure T40.dep_007704C8; begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TX.Run;
begin
  try
    if dep_005A2184.dep_005A23CC then F40.dep_007704C8;
  except
    dep_008CECB0('OnException: ProgressKey');
    if F40.F5C <> nil then F40.F5C.dep_004CFF0C;
  end;
end;
end.
