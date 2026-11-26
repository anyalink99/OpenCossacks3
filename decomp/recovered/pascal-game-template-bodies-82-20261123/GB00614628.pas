unit GB00614628;
interface
type
TP = class(TObject)
  function dep_008959F8(const S: AnsiString): TObject;
end;
TC = class(TObject)
  procedure dep_006142E4(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TC;
  F18: TC;
  function sub_00614628(P: TP): Boolean;
end;
implementation
function TP.dep_008959F8(const S: AnsiString): TObject; begin Result := nil; end;
procedure TC.dep_006142E4(O: TObject); begin end;
function TX.sub_00614628(P: TP): Boolean;
begin
  Result := False;
  if P <> nil then begin
    F14.dep_006142E4(P.dep_008959F8('WheelLeft'));
    F18.dep_006142E4(P.dep_008959F8('WheelRight'));
    Result := True;
  end;
end;
end.
