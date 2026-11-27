unit GB00519BAC;
interface
uses Variants;
type
TNode = class(TObject) end;
T28 = class(TObject)
  Pad0: array[4..$1F] of Byte;
  F20: Byte;
end;
TA = class(TObject)
  Pad0: array[4..$27] of Byte;
  F28: T28;
  procedure dep_00517C98;
end;
TX = class(TObject)
  function dep_005198B8(A: TA; B: TObject; var N: TNode; var V: Variant): Boolean;
  function sub_00519BAC(A: TA; B: TObject; var N: TNode; var V: Variant): Boolean;
end;
function dep_0051F30C(N: TNode): Boolean;
implementation
procedure TA.dep_00517C98; begin end;
function TX.dep_005198B8(A: TA; B: TObject; var N: TNode; var V: Variant): Boolean; begin Result := False; end;
function dep_0051F30C(N: TNode): Boolean; begin Result := False; end;
function TX.sub_00519BAC(A: TA; B: TObject; var N: TNode; var V: Variant): Boolean;
var Op: Byte; L: TNode; W: Variant;
begin
  Result := dep_005198B8(A, B, L, W);
  Op := A.F28.F20;
  while Result and (Op in [$1E, $1F]) and dep_0051F30C(L) do begin
    A.dep_00517C98;
    Result := False;
    if not dep_005198B8(A, B, N, V) then Break;
    if not dep_0051F30C(N) then Break;
    case Op of
    $1E: W := Boolean(W) or Boolean(V);
    $1F: W := Boolean(W) xor Boolean(V);
    end;
    Op := A.F28.F20;
    Result := True;
  end;
  V := W;
  N := L;
end;
end.
