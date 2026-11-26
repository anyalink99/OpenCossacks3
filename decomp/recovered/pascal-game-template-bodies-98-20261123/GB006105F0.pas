unit GB006105F0;
interface
type TB = class(TObject)
  function dep_004376EC: Byte;
end;
function dep_008915BC(B: Byte): Integer;
function sub_006105F0(P: TB): Integer; stdcall;
implementation
function TB.dep_004376EC: Byte; begin Result := 0; end;
function dep_008915BC(B: Byte): Integer; begin Result := 0; end;
function sub_006105F0(P: TB): Integer; stdcall;
begin
  try
    if P <> nil then Result := dep_008915BC(P.dep_004376EC);
  except
  end;
end;
end.
