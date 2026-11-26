unit GB008EDF84;
interface
type
TC00894DBC = class(TObject)
  function dep_008959F8(const S: AnsiString): Pointer;
  function dep_008967B4(const S: AnsiString; B: Boolean): Boolean;
end;
TC008E581C = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TC00894DBC;
end;
TX = class(TObject)
  procedure dep_008EA7C0(P: Pointer);
  procedure dep_008EA5E8;
  procedure dep_008EA4C0;
  procedure sub_008EDF84(Sender: TC008E581C);
end;
implementation
function TC00894DBC.dep_008959F8(const S: AnsiString): Pointer; begin Result := nil; end;
function TC00894DBC.dep_008967B4(const S: AnsiString; B: Boolean): Boolean; begin Result := False; end;
procedure TX.dep_008EA7C0(P: Pointer); begin end;
procedure TX.dep_008EA5E8; begin end;
procedure TX.dep_008EA4C0; begin end;
procedure TX.sub_008EDF84(Sender: TC008E581C);
begin
  if (TObject(Sender) is TC008E581C) and (Sender.FC <> nil) and (TObject(Sender.FC) is TC00894DBC) then begin
    dep_008EA7C0(Sender.FC.dep_008959F8('Gui.OnClick'));
    if Sender.FC.dep_008967B4('Gui.OnClickDoAutoDetect', False) then dep_008EA5E8;
    if Sender.FC.dep_008967B4('Gui.OnClickDoHardwareCompatible', False) then dep_008EA4C0;
  end;
end;
end.