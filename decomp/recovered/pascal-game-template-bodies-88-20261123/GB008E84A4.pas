unit GB008E84A4;
interface
type
TS = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Boolean;
  procedure sub_008E84A4(var R: AnsiString);
end;
function dep_00891EE0: AnsiString;
implementation
function dep_00891EE0: AnsiString; begin end;
procedure TS.sub_008E84A4(var R: AnsiString);
begin
  if FC then R := '.\data\profiles\' + F8 + '\' + 'profile.cfg'
  else R := dep_00891EE0 + 'profiles\' + F8 + '\' + 'profile.cfg';
end;
end.
