unit GB008F001C;
interface
type
TG = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TObject;
end;
TV = class(TObject)
  function dep_00710070: TG;
  procedure dep_00716B80(Sender: TObject; Button: Byte; Shift: Byte; X, Y: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TV;
  procedure sub_008F001C(Sender: TObject; Button: Byte; Shift: Byte; X, Y: Integer);
end;
implementation
function TV.dep_00710070: TG; begin Result := nil; end;
procedure TV.dep_00716B80(Sender: TObject; Button: Byte; Shift: Byte; X, Y: Integer); begin end;
procedure TX.sub_008F001C(Sender: TObject; Button: Byte; Shift: Byte; X, Y: Integer);
begin
  if (F2FC <> nil) and (F2FC.dep_00710070.F50 <> nil) then
    F2FC.dep_00716B80(Sender, Button, Shift, X, Y);
end;
end.
