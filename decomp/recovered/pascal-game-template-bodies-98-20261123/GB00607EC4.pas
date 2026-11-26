unit GB00607EC4;
interface
function dep_004089EC(W: Integer): Integer; stdcall;
function dep_004085CC(DC, I: Integer): Integer; stdcall;
function dep_00408CFC(W, DC: Integer): Integer; stdcall;
function sub_00607EC4: Integer;
implementation
function dep_004089EC(W: Integer): Integer; stdcall; begin Result := 0; end;
function dep_004085CC(DC, I: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00408CFC(W, DC: Integer): Integer; stdcall; begin Result := 0; end;
function sub_00607EC4: Integer;
var DC: Integer;
begin
  try
    DC := dep_004089EC(0);
    Result := dep_004085CC(DC, 90);
    dep_00408CFC(0, DC);
  except
    Result := 0;
  end;
end;
end.
