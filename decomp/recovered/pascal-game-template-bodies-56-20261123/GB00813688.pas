unit GB00813688;
interface
type
TW00813688_0 = class;
TV00813688 = class;
TW00813688_2 = class;
TW00813688_0 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Pointer;
  F6C: TV00813688;
end;
TV00813688 = class(TObject)
  Pad0: array[0..359] of Byte;
  F16C: TW00813688_2;
  procedure sub_00813688;
end;
TW00813688_2 = class(TObject)
  function dep_004EF158: TW00813688_0;
end;
procedure dep_008136E0;
procedure dep_004EC230(P0: TObject; P1: Byte);
implementation
function TW00813688_2.dep_004EF158: TW00813688_0;
begin Result := nil; end;
procedure dep_008136E0;
begin end;
procedure dep_004EC230(P0: TObject; P1: Byte);
begin end;
procedure TV00813688.sub_00813688;
var T0: TW00813688_0;
begin
  T0 := F16C.dep_004EF158;
  T0.F6C := Self;
  T0.F68 := @dep_008136E0;
  dep_004EC230(F16C.dep_004EF158, 1);
end;
end.
