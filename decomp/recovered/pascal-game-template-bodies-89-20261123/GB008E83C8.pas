unit GB008E83C8;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Boolean;
  function sub_008E83C8: AnsiString;
end;
implementation
function dep_00891EE0: AnsiString; begin end;
function TX.sub_008E83C8: AnsiString;
begin
  if FC then Result := '.\data\profiles\' + F8 + '\' + 'profile.dat'
  else Result := dep_00891EE0 + 'profiles\' + F8 + '\' + 'profile.dat';
end;
end.