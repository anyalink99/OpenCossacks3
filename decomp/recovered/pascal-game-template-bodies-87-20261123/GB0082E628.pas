unit GB0082E628;
interface
type
PPA = ^TPA;
TPA = array[0..0] of Pointer;
TX = class(TObject)
  F4: Integer;
  F8: PPA;
  FC: Integer;
  Pad0: array[0..$28-$10-1] of Byte;
  F28: Pointer;
  function sub_0082E628(I: Integer): Pointer;
end;
function dep_0082E064(A: Integer; B: Integer; C: Integer): Boolean;
implementation
function dep_0082E064(A: Integer; B: Integer; C: Integer): Boolean; begin Result := False; end;
function TX.sub_0082E628(I: Integer): Pointer;
begin
  if dep_0082E064(I, 0, FC - 1) then Result := F8^[I] else Result := F28;
end;
end.