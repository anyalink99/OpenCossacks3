unit GB008C7FAC;
//M TX.CompileAndRunMenuItemClick
interface
type
T4 = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: Boolean;
  F11: Boolean;
end;
TR = class(TObject)
  F4: T4;
end;
T504 = class(TObject)
  F4: Integer;
  F8: TObject;
  procedure dep_00863AC8(P: Pointer);
  procedure dep_008639CC;
end;
TX = class(TObject)
  Pad0: array[0..$4EC-$4-1] of Byte;
  F4EC: Byte;
  Pad1: array[0..$504-$4ED-1] of Byte;
  F504: T504;
  function dep_008C70D8: TR;
  procedure dep_008C4FCC(Sender: TObject);
  procedure CompileAndRunMenuItemClick(Sender: TObject);
end;
implementation
procedure T504.dep_00863AC8(P: Pointer); begin end;
procedure T504.dep_008639CC; begin end;
function TX.dep_008C70D8: TR; begin Result := nil; end;
procedure TX.dep_008C4FCC(Sender: TObject); begin end;
procedure TX.CompileAndRunMenuItemClick(Sender: TObject);
var L: T504;
begin
  try
    if dep_008C70D8 <> nil then
      if F4EC = 1 then dep_008C4FCC(Sender)
      else begin
        dep_008C4FCC(nil);
        if dep_008C70D8.F4.F11 and not dep_008C70D8.F4.F10 then begin
          L := F504;
          Sender := L.F8;
          L.dep_00863AC8(dep_008C70D8.F4);
          F504.dep_008639CC;
          F504.dep_00863AC8(Sender);
        end;
      end;
  finally
  end;
end;
end.
