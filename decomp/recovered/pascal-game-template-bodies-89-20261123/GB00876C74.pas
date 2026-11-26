unit GB00876C74;
//SYM TX.GetFrontProperties
interface
type
TC = class(TObject) Pad0: array[0..$18-5] of Byte; F18: Pointer; end;
TB = class(TObject) Pad0: array[0..$18-5] of Byte; F18: TC; end;
TA = class(TObject) Pad0: array[0..$18-5] of Byte; F18: Pointer; Pad1: array[0..$44-$1C-1] of Byte; F44: TB; end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA;
  function GetFrontProperties: Pointer;
end;
implementation
function TX.GetFrontProperties: Pointer;
begin
  if FA0.F44 <> nil then Result := FA0.F44.F18.F18 else Result := FA0.F18;
end;
end.
