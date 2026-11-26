unit GB00614690;
interface
type
TN = class(TObject)
  function dep_00895430(const Name: AnsiString): TObject;
end;
TB = class(TObject)
  procedure dep_006143A0(P: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TB;
  F18: TB;
  function sub_00614690(P: TN): Boolean;
end;
implementation
function TN.dep_00895430(const Name: AnsiString): TObject; begin Result := nil; end;
procedure TB.dep_006143A0(P: TObject); begin end;
function TX.sub_00614690(P: TN): Boolean;
begin
  Result := False;
  if P <> nil then begin
    F14.dep_006143A0(P.dep_00895430('WheelLeft'));
    F18.dep_006143A0(P.dep_00895430('WheelRight'));
    Result := True;
  end;
end;
end.
