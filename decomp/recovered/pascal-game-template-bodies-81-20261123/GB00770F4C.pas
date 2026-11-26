unit GB00770F4C;
//sym TX.sub_00770F4C
//keep ["TC0086724C"]
interface
type
TP = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TObject;
end;
TC0086724C = class(TP)
  Pad1: array[0..$180-$5C-1] of Byte;
  F180: Integer;
end;
TL = class(TObject)
  procedure dep_00863A54(I: Integer);
end;
TK = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TL;
  Pad1: array[0..$390-$2C4-1] of Byte;
  F390: Boolean;
  Pad2: array[0..$394-$391-1] of Byte;
  F394: TK;
  procedure dep_0076C95C;
  function sub_00770F4C(P: TP): Boolean;
end;
implementation
procedure TL.dep_00863A54(I: Integer); begin end;
procedure TX.dep_0076C95C; begin end;
function TX.sub_00770F4C(P: TP): Boolean;
var L: TL; N: Integer;
begin
  N := N; Self := Self; Self := Self; Self := Self; P := P;
  L := F2C0;
  if (L <> nil) and F390 and (P <> nil) and (P <> nil) and (P.F58 is TC0086724C) then begin
    if TC0086724C(P.F58).F180 >= 0 then begin
      N := F394.FC;
      L.dep_00863A54(TC0086724C(P.F58).F180);
      dep_0076C95C;
      if N < F394.FC then
        Result := True
      else
        Result := sub_00770F4C(TP(P.F58));
    end else
      Result := sub_00770F4C(TP(P.F58));
  end else
    Result := False;
end;
end.
