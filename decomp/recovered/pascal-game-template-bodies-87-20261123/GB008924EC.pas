unit GB008924EC;
interface
type
TQ = class(TObject)
  function dep_008941A4(P: Pointer): Boolean;
end;
PQA = ^TQA;
TQA = array[0..0] of TQ;
TL = class(TObject)
  F4: Integer;
  F8: PQA;
  FC: Integer;
end;
var
  dep_008FB2F4: TQ;
  dep_008FB2F8: TL;
function sub_008924EC(P: Pointer): Boolean;
implementation
function TQ.dep_008941A4(P: Pointer): Boolean; begin Result := False; end;
function sub_008924EC(P: Pointer): Boolean;
var I: Integer;
begin
  if dep_008FB2F4 <> nil then begin
    Result := dep_008FB2F4.dep_008941A4(P);
    if not Result and (dep_008FB2F8.FC > 1) then
      for I := dep_008FB2F8.FC - 2 downto 0 do begin
        Result := dep_008FB2F8.F8^[I].dep_008941A4(P);
        if Result then Break;
      end;
  end else Result := False;
end;
end.