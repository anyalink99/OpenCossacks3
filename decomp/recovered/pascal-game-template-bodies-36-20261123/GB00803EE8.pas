unit GB00803EE8;
interface
type
TW00803EE8_0 = class;
TV00803EE8 = class;
TW00803EE8_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00803EE8 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  procedure sub_00803EE8(A: TW00803EE8_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
end;
procedure dep_004A225C(P0: Integer; P1: Single; P2: Single; P3: Single; P4: Single);
implementation
function TW00803EE8_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure dep_004A225C(P0: Integer; P1: Single; P2: Single; P3: Single; P4: Single);
begin end;
procedure TV00803EE8.sub_00803EE8(A: TW00803EE8_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
begin
  if not A.dep_0040BE30('Diffuse') then Exit;
  dep_004A225C((F14 + 56324), S0, S1, S2, S3);
end;
end.
