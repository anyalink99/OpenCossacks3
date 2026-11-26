unit GB008C8058;
interface
type
TS = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Boolean;
  F11: Boolean;
end;
TI = class(TObject)
  F4: TS;
end;
TL = class(TObject)
  F4: Integer;
  F8: TS;
  procedure dep_00863AC8(S: TS);
  procedure dep_008639CC;
end;
TX = class(TObject)
  Pad0: array[0..$4EC-5] of Byte;
  F4EC: Byte;
  Pad4ED: array[0..$504-$4ED-1] of Byte;
  F504: TL;
  function dep_008C70D8: TI;
  procedure dep_008C4FCC(P: TObject);
  procedure sub_008C8058(Sender: TObject);
end;
implementation
procedure TL.dep_00863AC8(S: TS); begin end;
procedure TL.dep_008639CC; begin end;
function TX.dep_008C70D8: TI; begin Result := nil; end;
procedure TX.dep_008C4FCC(P: TObject); begin end;
procedure TX.sub_008C8058(Sender: TObject);
var S: TS; L: TL;
begin
  try
    if dep_008C70D8 <> nil then
      if F4EC = 1 then dep_008C4FCC(Sender)
      else begin
        if not dep_008C70D8.F4.F11 or dep_008C70D8.F4.F10 then dep_008C4FCC(nil);
        if dep_008C70D8.F4.F11 and not dep_008C70D8.F4.F10 then begin
          L := F504;
          S := L.F8;
          S := S;
          L.dep_00863AC8(dep_008C70D8.F4);
          F504.dep_008639CC;
          F504.dep_00863AC8(S);
        end;
      end;
  finally
  end;
end;
end.