unit GB004ED28C;
{$G+}
interface
uses GC004ED28C;
type
TX = class(TObject)
  Pad: array[0..$1F-4-1] of Byte;
  F1F: Byte;
  Pad1: array[0..$50-$20-1] of Byte;
  F50: Byte;
  function dep_004ED24C: Boolean;
  function dep_004ED258: Boolean;
  function sub_004ED28C: Integer;
end;
var
  dep_008F5AA4: Byte;
  dep_008F5AA8: Byte;
  dep_008F5AD4: array[0..13] of Integer;
  dep_008F5B0C: array[0..13] of Integer;
procedure dep_004AFBDC(A, B: Cardinal); stdcall;
implementation
function TX.dep_004ED24C: Boolean; begin Result := False; end;
function TX.dep_004ED258: Boolean; begin Result := False; end;
procedure dep_004AFBDC(A, B: Cardinal); stdcall; begin end;
function TX.sub_004ED28C: Integer;
var F: Byte; B: Byte;
begin
  if F1F = 0 then
  begin
    if dep_008F5AA4 = 0 then F := 2 else F := dep_008F5AA4;
  end
  else
    F := F1F;
  if dep_00901B4F then
  begin
    if F50 = 0 then
    begin
      if dep_008F5AA8 = 0 then B := 1 else B := dep_008F5AA8;
    end
    else
      B := F50;
  end
  else
    B := 1;
  if dep_004ED24C or dep_004ED258 then B := 1;
  if B <> 1 then
  begin
    case B of
      2: dep_004AFBDC($84EF, $1100);
      3: dep_004AFBDC($84EF, $1102);
      4: dep_004AFBDC($84EF, $1101);
    end;
    Result := dep_008F5B0C[F];
  end
  else
    Result := dep_008F5AD4[F];
  if dep_004ED24C and not dep_00901B76 then
    case F of
      13: Result := $888A;
      14: Result := $888B;
    end;
end;
end.
