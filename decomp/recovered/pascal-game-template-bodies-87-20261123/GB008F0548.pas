unit GB008F0548;
interface
type
TMsg = record
  Msg: Cardinal;
  CmdType: Integer;
  F8: Integer;
  Result: Integer;
end;
TP = class(TObject)
  procedure dep_00478330(var Msg: TMsg);
end;
TMainForm = class(TP)
  function dep_00492324: Integer;
  procedure sub_008F0548(var Msg: TMsg);
end;
function dep_00408E5C(H: Integer; C: Integer): Integer; stdcall;
implementation
procedure TP.dep_00478330(var Msg: TMsg); begin end;
function TMainForm.dep_00492324: Integer; begin Result := 0; end;
function dep_00408E5C(H: Integer; C: Integer): Integer; stdcall; begin Result := 0; end;
procedure TMainForm.sub_008F0548(var Msg: TMsg);
begin
  case Msg.CmdType and $FFF0 of
    $F140, $F170: Msg.Result := 0;
    $F020: begin
      dep_00408E5C(dep_00492324, 6);
      Msg.Result := 0;
    end;
    $F120: begin
      dep_00408E5C(dep_00492324, 9);
      Msg.Result := 0;
    end;
  else
    dep_00478330(Msg);
  end;
end;
end.