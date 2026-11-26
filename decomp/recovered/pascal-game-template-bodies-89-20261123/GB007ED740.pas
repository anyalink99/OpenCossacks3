unit GB007ED740;
//SYM TX.sub_007ED740
interface
type
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Integer;
  function dep_007ED758: Pointer;
  function sub_007ED740: Integer;
end;
implementation
function TX.dep_007ED758: Pointer; begin Result := nil; end;
function TX.sub_007ED740: Integer;
begin
  if dep_007ED758 <> nil then Result := F2C else Result := -1;
end;
end.
