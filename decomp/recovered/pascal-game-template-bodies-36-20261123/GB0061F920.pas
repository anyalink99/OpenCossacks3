unit GB0061F920;
interface
type
TW0061F920_0 = class;
TW0061F920_1 = ^TW0061F920_1R;
TV0061F920 = class;
TW0061F920_3 = ^TW0061F920_3R;
TW0061F920_4 = ^TW0061F920_4R;
TW0061F920_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW0061F920_1R = record
  F0: Integer;
end;
TV0061F920 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  Pad1: array[0..11] of Byte;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  procedure sub_0061F920(A: TW0061F920_0; B: TW0061F920_1; S0: TW0061F920_3; S1: TW0061F920_4);
end;
TW0061F920_3R = record
  F0: Integer;
end;
TW0061F920_4R = record
  F0: Integer;
end;
implementation
function TW0061F920_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0061F920.sub_0061F920(A: TW0061F920_0; B: TW0061F920_1; S0: TW0061F920_3; S1: TW0061F920_4);
begin
  if A.dep_0040BE30('PreviousDirection') then begin
B.F0 := F1C;
S0.F0 := F20;
S1.F0 := F24;
end else begin
if A.dep_0040BE30('LeftBorder') then begin
B.F0 := F34;
S0.F0 := F38;
S1.F0 := F3C;
end else begin
if not A.dep_0040BE30('RightBorder') then Exit;
B.F0 := F40;
S0.F0 := F44;
S1.F0 := F48;
end;
end;
end;
end.
