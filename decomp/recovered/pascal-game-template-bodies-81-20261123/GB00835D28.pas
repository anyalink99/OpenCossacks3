unit GB00835D28;
//SYM TX.sub_00835D28
interface
type
TQ = class(TObject) procedure dep_005153BC(I: Integer); end;
TC = class(TObject) Pad0: array[0..$18-5] of Byte; F18: TQ; end;
TF = class(TObject) Pad0: array[0..$14-5] of Byte; F14: Single; end;
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Pointer;
  FC: TC;
  Pad1: array[0..2] of Byte;
  F13: Boolean;
  Pad2: array[0..$28-$14-1] of Byte;
  F28: TF;
  procedure sub_00835D28(B: Boolean);
end;
function dep_00425DDC(P: Pointer): Integer;
implementation
procedure TQ.dep_005153BC(I: Integer); begin end;
function dep_00425DDC(P: Pointer): Integer; begin Result := 0; end;
procedure TX.sub_00835D28(B: Boolean);
begin
  F13 := B;
  if FC <> nil then
    if dep_00425DDC(F8) > 1 then
      FC.F18.dep_005153BC(1)
    else if (F28 <> nil) and F13 and (0.005 > F28.F14) then
      FC.F18.dep_005153BC(2)
    else
      FC.F18.dep_005153BC(1);
end;
end.
