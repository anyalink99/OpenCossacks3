unit GB0067D9D4;
interface
type
TV0067D9D4 = class(TObject) procedure sub_0067D9D4(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single; S4: Integer); end;
procedure dep_004A21E8(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
procedure dep_0089AA14(var P0; P1: Integer);
implementation
procedure dep_004A21E8(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
begin end;
procedure dep_0089AA14(var P0; P1: Integer);
begin end;
procedure TV0067D9D4.sub_0067D9D4(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single; S4: Integer);
var L10: array[0..15] of Byte;
begin
  dep_004A21E8(L10, S3, S2, S1, S0);
  dep_0089AA14(L10, S4);
end;
end.
