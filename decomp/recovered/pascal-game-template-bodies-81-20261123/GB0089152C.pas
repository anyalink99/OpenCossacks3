unit GB0089152C;
interface
type
TR = record F0, F4, F8, FC: Integer; end;
function dep_004089EC(Wnd: Cardinal): Cardinal; stdcall;
function dep_004085CC(DC: Cardinal; Index: Integer): Integer; stdcall;
function dep_00408CFC(Wnd: Cardinal; DC: Cardinal): Integer; stdcall;
procedure sub_0089152C(var R: TR);
implementation
function dep_004089EC(Wnd: Cardinal): Cardinal; stdcall; begin Result := 0; end;
function dep_004085CC(DC: Cardinal; Index: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00408CFC(Wnd: Cardinal; DC: Cardinal): Integer; stdcall; begin Result := 0; end;
procedure sub_0089152C(var R: TR);
var DC: Cardinal;
begin
  DC := dep_004089EC(0);
  try
    R.F0 := dep_004085CC(DC, 88);
    R.F4 := dep_004085CC(DC, 90);
    R.F8 := dep_004085CC(DC, 12);
    R.FC := dep_004085CC(DC, 24);
  finally
    dep_00408CFC(0, DC);
  end;
end;
end.
