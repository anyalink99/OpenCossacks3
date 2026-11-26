unit GB007370B0;
interface
type
TQ = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  Pad1: array[0..$E8-$1D-1] of Byte;
  FE8: Boolean;
  procedure dep_005BAD70;
  function dep_00736B08: TQ;
  procedure M;
end;
implementation
procedure TQ.V0; begin end; procedure TQ.V1; begin end; procedure TQ.V2; begin end;
procedure TX.dep_005BAD70; begin end;
function TX.dep_00736B08: TQ; begin Result := nil; end;
procedure TX.M;
begin
  dep_005BAD70;
  FE8 := True;
  dep_00736B08.V2;
  if F1C in [2..3] then dep_00736B08.F1C := 1;
end;
end.
