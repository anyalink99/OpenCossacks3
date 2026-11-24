unit GB00771BE0;
interface
type
TW00771BE0_0 = class;
TV00771BE0 = class;
TW00771BE0_2 = class;
TW00771BE0_0 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Pointer;
  F6C: TV00771BE0;
end;
TV00771BE0 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00771BE0_2;
  procedure sub_00771BE0;
end;
TW00771BE0_2 = class(TObject)
  function dep_004EF158: TW00771BE0_0;
end;
procedure dep_004EC230(P0: TObject; P1: Byte);
procedure dep_00771B14;
implementation
function TW00771BE0_2.dep_004EF158: TW00771BE0_0;
begin Result := nil; end;
procedure dep_004EC230(P0: TObject; P1: Byte);
begin end;
procedure dep_00771B14;
begin end;
procedure TV00771BE0.sub_00771BE0;
var T0: TW00771BE0_0;
begin
  dep_004EC230(FA0.dep_004EF158, 1);
  T0 := FA0.dep_004EF158;
  T0.F6C := Self;
  T0.F68 := @dep_00771B14;
end;
end.
