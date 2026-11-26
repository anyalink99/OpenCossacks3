unit GB008D1E9C;
interface
type
IV = interface(IUnknown)
  procedure M3; stdcall; procedure M4; stdcall; procedure M5; stdcall; procedure M6a; stdcall;
  function M6(var R: Double): HResult; stdcall;
end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: WideString;
  Pad1: array[0..7] of Byte;
  F54: IV;
  function dep_008D1CE4: Double;
  function sub_008D1E9C: Double;
end;
implementation
function TX.dep_008D1CE4: Double; begin Result := 0; end;
function TX.sub_008D1E9C: Double;
begin
  dep_008D1CE4;
  if (F48 <> '') and (F54 <> nil) then F54.M6(Result) else Result := 0;
end;
end.
