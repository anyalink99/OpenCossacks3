unit GB006165BC;
interface
type
TB = class(TObject)
  function dep_00617894(const S: AnsiString): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Boolean;
  Pad1: array[0..$28-$1D-1] of Byte;
  F28: TB;
  function sub_006165BC(const Name: AnsiString): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TB.dep_00617894(const S: AnsiString): Boolean; begin Result := False; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_006165BC(const Name: AnsiString): Boolean;
begin
  if dep_0040BE30(Name, 'ValBool') then Result := F1C
  else Result := F28.dep_00617894(Name);
end;
end.
