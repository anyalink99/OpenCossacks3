unit GB006078E8;
interface
type
{$A1}
TD00449F3C = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Boolean;
  constructor dep_00449F3C(A: Cardinal);
  procedure dep_00449FD4(R: Cardinal);
  function dep_0044A038(const K: AnsiString; C: Boolean): Boolean;
  procedure dep_00449FA4;
end;
{$A8}
TD00449F3CC = class of TD00449F3C;
var dep_00449DF8: TD00449F3CC;
procedure dep_006074EC(R: TD00449F3C; const N: AnsiString; var S: AnsiString);
procedure sub_006078E8(Root: Cardinal; const Key, Name: AnsiString; var S: AnsiString);
implementation
constructor TD00449F3C.dep_00449F3C(A: Cardinal); begin end;
procedure TD00449F3C.dep_00449FD4(R: Cardinal); begin end;
function TD00449F3C.dep_0044A038(const K: AnsiString; C: Boolean): Boolean; begin Result := False; end;
procedure TD00449F3C.dep_00449FA4; begin end;
procedure dep_006074EC(R: TD00449F3C; const N: AnsiString; var S: AnsiString); begin end;
procedure sub_006078E8(Root: Cardinal; const Key, Name: AnsiString; var S: AnsiString);
var L: TD00449F3C;
begin
  L := dep_00449DF8.dep_00449F3C($20119);
  try
    S := '';
    L.FC := False;
    L.dep_00449FD4(Root);
    if L.dep_0044A038(Key, False) then dep_006074EC(L, Name, S);
    L.dep_00449FA4;
  finally
    L.Free;
  end;
end;
end.
