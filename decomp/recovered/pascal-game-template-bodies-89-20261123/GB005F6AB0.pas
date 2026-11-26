//@TS.sub_005F6AB0
unit GB005F6AB0;
interface
type
TS = class(TObject)
  Pad: array[0..$268-5] of Byte;
  F268: AnsiString;
  function dep_005F6BF0(const S: AnsiString): TObject;
  procedure sub_005F6AB0(const S: AnsiString);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TS.dep_005F6BF0(const S: AnsiString): TObject; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TS.sub_005F6AB0(const S: AnsiString);
begin
  dep_005F6BF0(S).Free;
  if dep_0040BE30(S, F268) then F268 := '';
end;
end.
