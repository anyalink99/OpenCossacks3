unit GB0083959C;
interface
type
TR = class(TObject)
  function dep_00895DFC(var B: Boolean; const N: AnsiString): Boolean;
end;
TX = class(TObject)
  F4: Integer;
  F8: Boolean;
  F9: Boolean;
  function sub_0083959C(R: TR): Boolean;
end;
implementation
function TR.dep_00895DFC(var B: Boolean; const N: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0083959C(R: TR): Boolean;
var B: Boolean;
begin
  Result := False;
  if R <> nil then begin
    if R.dep_00895DFC(B, 'Enabled') then F8 := B;
    if R.dep_00895DFC(B, 'Static') then F9 := B;
    Result := True;
  end;
end;
end.
