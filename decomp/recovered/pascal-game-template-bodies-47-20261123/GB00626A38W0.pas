unit GB00626A38W0;
interface
type
TW00626A38_0 = class;
TV00626A38 = class;
TW00626A38_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
end;
TV00626A38 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  procedure dep_004C43E0(P0: TObject);
  procedure sub_00626A38(A: TW00626A38_0);
end;
TC006132EC = class(TW00626A38_0) end;
implementation
procedure TV00626A38.dep_004C43E0(P0: TObject);
begin end;
procedure TV00626A38.sub_00626A38(A: TW00626A38_0);
begin
  if (A is TC006132EC) then begin
with TW00626A38_0(A) do begin
Self.FC := FC;
Self.F10 := F10;
Self.F14 := F14;
Self.F18 := F18;
Self.F1C := F1C;
Self.F20 := F20;
Self.F24 := F24;
Self.F28 := F28;
end;
end;
  dep_004C43E0(A);
end;
end.
