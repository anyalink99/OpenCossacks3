unit GB005A7A74;
interface
type
TXEditControl = class(TObject)
  function dep_0086A1CC: Boolean;
  procedure dep_0086C8DC(var D: Double);
  procedure sub_005A7A74(var D: Double);
end;
var
  dep_00903F94: Single;
  dep_00903F98: Boolean;
implementation
function TXEditControl.dep_0086A1CC: Boolean; begin Result := False; end;
procedure TXEditControl.dep_0086C8DC(var D: Double); begin end;
procedure TXEditControl.sub_005A7A74(var D: Double);
begin
  if dep_0086A1CC then begin
    dep_00903F94 := dep_00903F94 - D;
    if dep_00903F94 <= 0 then begin
      dep_00903F98 := not dep_00903F98;
      dep_00903F94 := 0.5;
    end;
  end;
  dep_0086C8DC(D);
end;
end.