unit GB00771C0C;
interface
type
TW00771C0C_0 = class;
TV00771C0C = class;
TW00771C0C_2 = class;
TW00771C0C_0 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Double;
end;
TV00771C0C = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00771C0C_2;
  function sub_00771C0C: Integer;
end;
TW00771C0C_2 = class(TObject)
  function dep_004EF158: TW00771C0C_0;
end;
procedure dep_004EC230(P0: TObject; P1: Byte);
implementation
function TW00771C0C_2.dep_004EF158: TW00771C0C_0;
begin Result := nil; end;
procedure dep_004EC230(P0: TObject; P1: Byte);
begin end;
function TV00771C0C.sub_00771C0C: Integer;
var T0: TW00771C0C_0;
begin
  dep_004EC230(FA0.dep_004EF158, 4);
  T0 := FA0.dep_004EF158;
  T0.F68 := 0;
  Result := Integer(T0);
end;
end.
