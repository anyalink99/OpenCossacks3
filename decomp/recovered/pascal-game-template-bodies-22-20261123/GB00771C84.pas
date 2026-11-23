unit GB00771C84;
interface
type
TW00771C84_0 = class;
TW00771C84_1 = class;
TV00771C84 = class;
TW00771C84_0 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
end;
TW00771C84_1 = class(TObject)
  function dep_004EF158: TW00771C84_0;
end;
TV00771C84 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00771C84_1;
  Pad1: array[0..223] of Byte;
  F184: Integer;
  Pad2: array[0..7] of Byte;
  F190: Byte;
  Pad3: array[0..2] of Byte;
  F194: Integer;
  F198: Integer;
  procedure sub_00771C84;
end;
procedure dep_004EA3E0(P0: Integer; P1: Integer);
procedure dep_004EA400(P0: Integer; P1: Integer);
procedure dep_004D2BC4(P0: Integer; P1: Integer);
procedure dep_004D2BE8(P0: Integer; P1: Integer);
implementation
function TW00771C84_1.dep_004EF158: TW00771C84_0;
begin Result := nil; end;
procedure dep_004EA3E0(P0: Integer; P1: Integer);
begin end;
procedure dep_004EA400(P0: Integer; P1: Integer);
begin end;
procedure dep_004D2BC4(P0: Integer; P1: Integer);
begin end;
procedure dep_004D2BE8(P0: Integer; P1: Integer);
begin end;
procedure TV00771C84.sub_00771C84;
var L0: Integer; L1: Integer;
begin
  L0 := FA0.dep_004EF158.F24;
  dep_004EA3E0(L0, F194);
  dep_004EA400(L0, F198);
  L1 := F184;
  dep_004D2BC4(L1, F194);
  dep_004D2BE8(L1, F198);
  F190 := 1;
end;
end.
