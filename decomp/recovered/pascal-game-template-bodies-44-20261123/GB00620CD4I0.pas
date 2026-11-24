unit GB00620CD4I0;
interface
type
TW00620CD4_0 = class;
TW00620CD4_1 = ^TW00620CD4_1R;
TV00620CD4 = class;
TW00620CD4_3 = ^TW00620CD4_3R;
TW00620CD4_4 = ^TW00620CD4_4R;
TW00620CD4_0 = class(TObject)

end;
TW00620CD4_1R = record
  F0: Integer;
end;
TV00620CD4 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  procedure sub_00620CD4(A: Integer; B: TW00620CD4_1; S0: TW00620CD4_3; S1: TW00620CD4_4);
end;
TW00620CD4_3R = record
  F0: Integer;
end;
TW00620CD4_4R = record
  F0: Integer;
end;
function dep_0040BE30(P0: TObject; const P1: AnsiString): Boolean;
implementation
function dep_0040BE30(P0: TObject; const P1: AnsiString): Boolean;
begin Result := False; end;
procedure TV00620CD4.sub_00620CD4(A: Integer; B: TW00620CD4_1; S0: TW00620CD4_3; S1: TW00620CD4_4);
begin
  if dep_0040BE30((TW00620CD4_0(A)), 'Direction') then begin
B.F0 := F28;
S0.F0 := F2C;
S1.F0 := F30;
end else begin
B.F0 := 0;
S0.F0 := 0;
S1.F0 := 0;
end;
end;
end.
