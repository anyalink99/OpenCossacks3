unit GB00879A7C;
interface
type
PB = ^Byte;
PPB = ^PB;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: PPB;
  F10: Integer;
  F14: Integer;
  function sub_00879A7C(P: Pointer): Boolean;
end;
implementation
function TX.sub_00879A7C(P: Pointer): Boolean;
begin
  Result := (FC <> nil) and (P <> nil);
  if Result then Move(P^, FC^^, F14);
end;
end.
