unit GB005405E0;
interface
type
TQ = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
end;
TX = class(TObject)
  procedure sub_005405E0(O: TQ; var H: Integer);
end;
procedure dep_004AFCBC(H, N: Integer); stdcall;
implementation
procedure dep_004AFCBC(H, N: Integer); stdcall; begin end;
procedure TX.sub_005405E0(O: TQ; var H: Integer);
begin
  if H <> 0 then dep_004AFCBC(H, O.F20);
end;
end.
