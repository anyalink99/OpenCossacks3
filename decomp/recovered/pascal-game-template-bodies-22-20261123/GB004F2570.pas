unit GB004F2570;
interface
type
TV004F2570 = class;
TV004F2570 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  procedure sub_004F2570;
end;
implementation
procedure TV004F2570.sub_004F2570;
begin
  F14 := (F14 + 1);
end;
end.
