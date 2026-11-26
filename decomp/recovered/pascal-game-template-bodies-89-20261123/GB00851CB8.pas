unit GB00851CB8;
//SYM TX.sub_00851CB8
interface
type
TA = class(TObject) Pad0: array[0..$88-5] of Byte; F88: Single; end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TA;
  function sub_00851CB8: Single;
end;
implementation
function TX.sub_00851CB8: Single;
begin
  if FC <> nil then Result := FC.F88 else Result := 0.5;
end;
end.
