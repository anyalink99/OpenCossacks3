unit GB0061F630;
interface
type
TW0061F630_0 = class;
TV0061F630 = class;
TW0061F630_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0061F630 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  Pad1: array[0..19] of Byte;
  F34: Integer;
  Pad2: array[0..7] of Byte;
  F40: Integer;
  procedure sub_0061F630(A: TW0061F630_0; B: Integer; S0: Single; S1: Single; S2: Single);
end;
procedure dep_004A2170(var P0; P1: Single; P2: Single; P3: Single);
implementation
function TW0061F630_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure dep_004A2170(var P0; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV0061F630.sub_0061F630(A: TW0061F630_0; B: Integer; S0: Single; S1: Single; S2: Single);
begin
  if A.dep_0040BE30('PreviousDirection') then begin
dep_004A2170(F1C, S0, S1, S2);
end else begin
if A.dep_0040BE30('LeftBorder') then begin
dep_004A2170(F34, S0, S1, S2);
end else begin
if not A.dep_0040BE30('RightBorder') then Exit;
dep_004A2170(F40, S0, S1, S2);
end;
end;
end;
end.
