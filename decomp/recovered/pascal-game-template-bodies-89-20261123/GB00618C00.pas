unit GB00618C00;
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TObject;
  Pad1: array[0..$1C-$10-1] of Byte;
  F1C: Boolean;
  procedure sub_00618C00;
end;
implementation
procedure TX.sub_00618C00;
begin
  if FC <> nil then begin
    if not F1C then FC.Free;
    FC := nil;
  end;
end;
end.
