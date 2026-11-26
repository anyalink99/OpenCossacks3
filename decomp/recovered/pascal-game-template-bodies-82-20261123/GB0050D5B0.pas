unit GB0050D5B0;
interface
function dep_0050D674(Y, M: Word): Word;
function sub_0050D5B0(Y, M, D: Word): Boolean;
implementation
function dep_0050D674(Y, M: Word): Word; begin Result := 0; end;
function sub_0050D5B0(Y, M, D: Word): Boolean;
begin
  Result := (Y >= 1) and (Y <= 9999) and (M >= 1) and (M <= 12) and (D >= 1) and (D <= dep_0050D674(Y, M));
end;
end.
