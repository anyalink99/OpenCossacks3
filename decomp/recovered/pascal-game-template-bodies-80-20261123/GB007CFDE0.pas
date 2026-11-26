//7CFDE0 147 XGameObject.sub_007CFDE0 TX.sub_007CFDE0
unit GB007CFDE0;
interface
type
{$A1}
TX = class(TObject)
  Pad0: array[0..$38-$4-1] of Byte;
  F38: Integer;
  Pad1: array[0..$A0-$3C-1] of Byte;
  FA0: Boolean;
  function dep_004C9DE8: Boolean;
  procedure dep_004C9DF0(B: Boolean);
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  procedure dep_004C9E38(B: Boolean);
  procedure sub_007CFDE0(var Count: Integer);
end;
{$A8}
var dep_008FC984: Integer;
function dep_004A3768(A, B: Integer): Boolean;
implementation
function TX.dep_004C9DE8: Boolean; begin Result := False; end;
procedure TX.dep_004C9DF0(B: Boolean); begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
procedure TX.dep_004C9E38(B: Boolean); begin end;
function dep_004A3768(A, B: Integer): Boolean; begin Result := False; end;
procedure TX.sub_007CFDE0(var Count: Integer);
var C, I: Integer;
begin
  if FA0 then
    Count := 0
  else if not dep_004A3768(F38, dep_008FC984) or not dep_004C9DE8 then
  begin
    dep_004C9DF0(False);
    Inc(Count);
  end
  else
    dep_004C9DF0(True);
  C := 0;
  for I := 1 to dep_004C9D90 - 1 do
    dep_004C9D70(I).sub_007CFDE0(C);
  dep_004C9E38(C = 0);
  Count := Count + C;
end;
end.
