unit GB00803F30;
interface
type
TW00803F30_0 = class;
TW00803F30_1 = class;
TW00803F30_2 = class;
TV00803F30 = class;
TW00803F30_4 = class;
TW00803F30_5 = class;
TW00803F30_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW00803F30_1 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW00803F30_2;
  F48: TW00803F30_4;
  F4C: TW00803F30_5;
end;
TW00803F30_2 = class(TObject)
  procedure dep_00890CA4(P0: Single; P1: Single; P2: Single);
end;
TV00803F30 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00803F30_1;
  procedure sub_00803F30(A: TW00803F30_0; B: Integer; S0: Single; S1: Single; S2: Single);
end;
TW00803F30_4 = class(TObject)
  procedure dep_00890C10(P0: Single; P1: Single; P2: Single);
end;
TW00803F30_5 = class(TObject)
  procedure dep_00890C10(P0: Single; P1: Single; P2: Single);
end;
implementation
function TW00803F30_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW00803F30_2.dep_00890CA4(P0: Single; P1: Single; P2: Single);
begin end;
procedure TW00803F30_4.dep_00890C10(P0: Single; P1: Single; P2: Single);
begin end;
procedure TW00803F30_5.dep_00890C10(P0: Single; P1: Single; P2: Single);
begin end;
procedure TV00803F30.sub_00803F30(A: TW00803F30_0; B: Integer; S0: Single; S1: Single; S2: Single);
begin
  if A.dep_0040BE30('Position') then begin
F14.F44.dep_00890CA4(S0, S1, S2);
end else begin
if A.dep_0040BE30('Direction') then begin
F14.F48.dep_00890C10(S0, S1, S2);
end else begin
if not A.dep_0040BE30('Up') then Exit;
F14.F4C.dep_00890C10(S0, S1, S2);
end;
end;
end;
end.
