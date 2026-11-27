unit GB004EE8A0a;
interface
type
TC = class(TObject)
  function dep_004F0D48(const S: AnsiString): Pointer;
end;
TB = class(TObject)
  F4: TC;
end;
TA = class(TObject)
  F4: Integer;
  F8: TB;
end;
TX = class(TObject)
  F4: TA;
  F8: AnsiString;
  FC: Pointer;
  function sub_004EE8A0: Pointer;
end;
var dep_008FC6B8: ^Boolean;
implementation
function TC.dep_004F0D48(const S: AnsiString): Pointer; begin Result := nil; end;
function TX.sub_004EE8A0: Pointer;
begin
  if (F8 <> '') and dep_008FC6B8^ and (FC = nil) then begin
    FC := F4.F8.F4.dep_004F0D48(F8);
    if FC = nil then F8 := '';
  end;
  Result := FC;
end;
end.
