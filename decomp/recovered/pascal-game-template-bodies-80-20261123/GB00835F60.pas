unit GB00835F60;
//M TX.sub_00835F60
interface
type
T28 = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: Single;
end;
T2C = class(TObject)
  F4: Integer;
  F8: Boolean;
end;
T18 = class(TObject)
  procedure dep_005153BC(V: Integer);
end;
TC = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: T18;
  procedure dep_00516B70(A, B, C: Integer);
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: TL;
  FC: TC;
  F10: Byte;
  F11: Byte;
  F12: Byte;
  F13: Boolean;
  Pad0: array[0..$28-$14-1] of Byte;
  F28: T28;
  F2C: T2C;
  function dep_00835ED0: Integer;
  procedure dep_00835F28(N: Integer);
  procedure sub_00835F60(P: T28);
end;
implementation
procedure T18.dep_005153BC(V: Integer); begin end;
procedure TC.dep_00516B70(A, B, C: Integer); begin end;
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00835ED0: Integer; begin Result := 0; end;
procedure TX.dep_00835F28(N: Integer); begin end;
procedure TX.sub_00835F60(P: T28);
var N: Integer;
begin
  if (F2C <> nil) and F2C.F8 then Exit;
  if P = F28 then begin
    FC.dep_00516B70(0, 0, 0);
    if F8.dep_00425DDC < 2 then N := -1
    else begin
      N := dep_00835ED0 + 1;
      if N >= F8.dep_00425DDC then
        if F13 then N := 0 else N := -1;
    end;
    dep_00835F28(N);
  end;
  if F8.dep_00425DDC = 2 then if F28 <> nil then if 0.005 > F28.F14 then
    FC.F18.dep_005153BC(2);
end;
end.
