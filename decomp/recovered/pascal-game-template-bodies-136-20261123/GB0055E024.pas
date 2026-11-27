unit GB0055E024;
{$G+}
interface
uses GC0055E024;
type
PBoolean = ^Boolean;
PByte = ^Byte;
{$A1}
TX = class(TObject)
  Pad0: array[0..$52-$4-1] of Byte;
  F52: Word;
  Pad1: array[0..$64-$54-1] of Byte;
  F64: Boolean;
  Pad2: array[0..$67-$65-1] of Byte;
  F67: Byte;
  function sub_0055E024: Cardinal;
end;
{$A8}
function dep_004B004C: Byte;
procedure dep_004AFBDC(T, M: Cardinal); stdcall;
implementation
function dep_004B004C: Byte; begin Result := 0; end;
procedure dep_004AFBDC(T, M: Cardinal); stdcall; begin end;
function TX.sub_0055E024: Cardinal;
var M: Byte;
begin
  if dep_00901B4F and (dep_004B004C <> 2) then
  begin
    M := F67;
    if M = 0 then
      if dep_008F5AA8 = 0 then
        M := 1
      else
        M := dep_008F5AA8;
  end
  else
    M := 1;
  if not ((M = 1) or (F64 and (F52 = 0))) then
  begin
    case M of
      2: dep_004AFBDC($84EF, $1100);
      3: dep_004AFBDC($84EF, $1102);
      4: dep_004AFBDC($84EF, $1101);
    end;
    Result := $84EE;
  end
  else
    Result := $8058;
end;
end.
