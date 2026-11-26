unit GB00619A5C;
interface
type
TS = class(TObject)
  procedure dep_008971C4(const N, V: AnsiString);
  function dep_00895430(const N: AnsiString): Pointer;
end;
TA = class(TObject)
  procedure dep_00614690(P: Pointer);
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: TA;
  F10: TA;
  function sub_00619A5C(P: TS): Boolean;
end;
implementation
procedure TS.dep_008971C4(const N, V: AnsiString); begin end;
function TS.dep_00895430(const N: AnsiString): Pointer; begin Result := nil; end;
procedure TA.dep_00614690(P: Pointer); begin end;
function TX.sub_00619A5C(P: TS): Boolean;
begin
  Result := False;
  if P <> nil then begin
    P.dep_008971C4('ClassName', ClassName);
    P.dep_008971C4('Name', F8);
    FC.dep_00614690(P.dep_00895430('Axis1'));
    F10.dep_00614690(P.dep_00895430('Axis2'));
    Result := True;
  end;
end;
end.
