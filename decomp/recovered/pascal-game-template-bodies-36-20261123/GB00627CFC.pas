unit GB00627CFC;
interface
type
TW00627CFC_0 = class;
TW00627CFC_1 = ^TW00627CFC_1R;
TV00627CFC = class;
TW00627CFC_3 = ^TW00627CFC_3R;
TW00627CFC_4 = ^TW00627CFC_4R;
TW00627CFC_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW00627CFC_1R = record
  F0: Integer;
end;
TV00627CFC = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  Pad1: array[0..15] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  Pad2: array[0..15] of Byte;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  procedure sub_00627CFC(A: TW00627CFC_0; B: TW00627CFC_1; S0: TW00627CFC_3; S1: TW00627CFC_4);
end;
TW00627CFC_3R = record
  F0: Integer;
end;
TW00627CFC_4R = record
  F0: Integer;
end;
implementation
function TW00627CFC_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00627CFC.sub_00627CFC(A: TW00627CFC_0; B: TW00627CFC_1; S0: TW00627CFC_3; S1: TW00627CFC_4);
begin
  if A.dep_0040BE30('StartScale') then begin
B.F0 := F10;
S0.F0 := F14;
S1.F0 := F18;
end else begin
if A.dep_0040BE30('LifeScale') then begin
B.F0 := F2C;
S0.F0 := F30;
S1.F0 := F34;
end else begin
if A.dep_0040BE30('EndScale') then begin
B.F0 := F48;
S0.F0 := F4C;
S1.F0 := F50;
end else begin
B.F0 := 0;
S0.F0 := 0;
S1.F0 := 0;
end;
end;
end;
end;
end.
