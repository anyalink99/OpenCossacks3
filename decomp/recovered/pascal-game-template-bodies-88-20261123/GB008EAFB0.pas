unit GB008EAFB0;
interface
type
TBtns = set of 0..15;
TFormConfig = class(TObject)
  Pad0: array[0..$370-5] of Byte;
  F370: Boolean;
  function dep_008EA368(const N: AnsiString): WideString;
  function dep_008EAD44(const Msg, Title: AnsiString; T: Byte; B: TBtns): Integer;
  procedure dep_008EB0B8;
  procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
end;
implementation
function TFormConfig.dep_008EA368(const N: AnsiString): WideString; begin end;
function TFormConfig.dep_008EAD44(const Msg, Title: AnsiString; T: Byte; B: TBtns): Integer; begin Result := 0; end;
procedure TFormConfig.dep_008EB0B8; begin end;
procedure TFormConfig.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if F370 then
    case dep_008EAD44(dep_008EA368('CFG.APPLY.CHANGES'), dep_008EA368('CFG.APPLY.CHANGES.TITLE'), 3, [0, 1, 3]) of
      6: dep_008EB0B8;
      2: CanClose := False;
    end;
end;
end.
