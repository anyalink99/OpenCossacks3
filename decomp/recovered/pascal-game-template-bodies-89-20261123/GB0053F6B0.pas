unit GB0053F6B0;
//SYM TX.sub_0053F6B0
interface
type
TX = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: AnsiString;
  FB0: WideString;
  Pad1: array[0..$BC-$B4-1] of Byte;
  FBC: Byte;
  function sub_0053F6B0: Integer;
end;
implementation
function TX.sub_0053F6B0: Integer;
begin
  if FBC = 3 then Result := Length(FB0) else Result := Length(FAC);
end;
end.
