unit GB004AA1CC;
interface
type
TV004AA1CC = class;
TV004AA1CC = class(TObject)
  procedure dep_004AA168(var P0);
  procedure sub_004AA1CC(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
end;
procedure dep_004A21E8(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
implementation
procedure TV004AA1CC.dep_004AA168(var P0);
begin end;
procedure dep_004A21E8(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
begin end;
procedure TV004AA1CC.sub_004AA1CC(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
var L10: array[0..15] of Byte;
begin
  dep_004A21E8(L10, S0, S1, S2, S3);
  dep_004AA168(L10);
end;
end.
