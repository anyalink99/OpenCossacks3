unit GB004CC4B8;
interface
type
TV004CC4B8 = class;
TW004CC4B8_1 = class;
TV004CC4B8 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW004CC4B8_1;
  procedure sub_004CC4B8(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single);
end;
TW004CC4B8_1 = class(TObject)
  procedure dep_00890AF4(var P0);
end;
procedure dep_004A2144(var P0; P1: Single; P2: Single; P3: Single);
implementation
procedure TW004CC4B8_1.dep_00890AF4(var P0);
begin end;
procedure dep_004A2144(var P0; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV004CC4B8.sub_004CC4B8(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single);
var LC: array[0..11] of Byte;
begin
  dep_004A2144(LC, S0, S1, S2);
  F44.dep_00890AF4(LC);
end;
end.
