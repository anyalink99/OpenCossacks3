unit GB00864850W0;
interface
type
TW00864850_0 = class;
TV00864850 = class;
TW00864850_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  FC: AnsiString;
  Pad1: array[0..1] of Byte;
  F12: Byte;
  Pad2: array[0..0] of Byte;
  F14: AnsiString;
end;
TV00864850 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  FC: AnsiString;
  Pad1: array[0..1] of Byte;
  F12: Byte;
  Pad2: array[0..0] of Byte;
  F14: AnsiString;
  procedure sub_00864850(A: TW00864850_0);
end;
implementation
procedure TV00864850.sub_00864850(A: TW00864850_0);
begin
  if A = nil then Exit;
with TW00864850_0(A) do begin
  Self.F8 := F8;
  Self.FC := FC;
  Self.F12 := F12;
  Self.F14 := F14;
end;
end;
end.
