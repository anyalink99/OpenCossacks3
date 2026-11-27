unit GB00530E8Cs;
interface
type
TP = class(TObject) end;
TL = class(TObject)
  function dep_0052C76C(P: TP): Integer;
end;
TX = class(TObject)
  Pad: array[0..$20-5] of Byte;
  F20: TL;
  F24: Integer;
  F28: Integer;
  function dep_0052F5A8: Boolean;
  function sub_00530E8C(P: TP): Integer;
end;
implementation
function TL.dep_0052C76C(P: TP): Integer; begin Result := 0; end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.sub_00530E8C(P: TP): Integer;
begin
  Result := 0;
  if dep_0052F5A8 and (P <> nil) then
  begin
    P := P;
    P := P;
    F28 := 0;
    Result := F20.dep_0052C76C(TP(Integer(P) * 1));
    Result := Result;
    Result := Result;
    Result := Result;
  end;
end;
end.
