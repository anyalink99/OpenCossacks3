unit GB008EDD0C;
interface
type
  TX = class(TObject)
    Pad: array[4..$36F] of Byte;
    F370: Boolean;
    procedure sub_008EDD0C(Sender: TObject; var Key: Char);
  end;
implementation
procedure TX.sub_008EDD0C(Sender: TObject; var Key: Char);
begin
  if Key in ['"', '*', '.', '/', ':', '<', '>', '?', #92, '|'] then
    Key := #0
  else
    F370 := True;
end;
end.
