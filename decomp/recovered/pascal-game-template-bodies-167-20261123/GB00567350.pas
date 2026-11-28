unit GB00567350;
interface
uses SysUtils;
type
TX = class
  Pad0: array[0..$160-5] of Byte;
  F160: Integer;
  Pad1: array[0..$174-$164-1] of Byte;
  F174: string;
  function GetText: string;
end;
implementation
function TX.GetText: string;
begin
  Result := F174 + '(' + IntToStr(F160) + ')';
end;
end.
