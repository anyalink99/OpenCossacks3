unit GB008C72A0;
interface
type
TI = class(TObject)
  procedure dep_00864A88(B: Boolean);
end;
TL = class(TObject)
  function dep_00863B54: Integer;
  function dep_00863AA0(I: Integer): TI;
end;
TAIXEditor = class(TObject)
  Pad0: array[0..$504-5] of Byte;
  F504: TL;
  procedure dep_008C68B4(B: Boolean);
  procedure DisableDebuggingAllStatesMenuItemClick(Sender: TObject);
end;
implementation
procedure TI.dep_00864A88(B: Boolean); begin end;
function TL.dep_00863B54: Integer; begin Result := 0; end;
function TL.dep_00863AA0(I: Integer): TI; begin Result := nil; end;
procedure TAIXEditor.dep_008C68B4(B: Boolean); begin end;
procedure TAIXEditor.DisableDebuggingAllStatesMenuItemClick(Sender: TObject);
var I: Integer;
begin
  if F504 <> nil then begin
    for I := F504.dep_00863B54 - 1 downto 0 do
      F504.dep_00863AA0(I).dep_00864A88(False);
    dep_008C68B4(False);
  end;
end;
end.
