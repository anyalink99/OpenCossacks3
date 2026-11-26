unit GB008591A8;
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad1: array[0..$54-$10-1] of Byte;
  F54: Integer;
  procedure sub_008591A8(const Value: AnsiString);
end;
implementation
procedure TX.sub_008591A8(const Value: AnsiString);
begin
  if Value <> FC then begin
    FC := Value;
    F54 := -1;
  end;
end;
end.
