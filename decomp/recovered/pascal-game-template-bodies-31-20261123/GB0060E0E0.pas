unit GB0060E0E0;
interface
type
TW0060E0E0_0 = ^TW0060E0E0_0R;
TW0060E0E0_1 = class;
TW0060E0E0_0R = record
  F0: Single;
  F4: Single;
end;
TW0060E0E0_1 = class(TObject)

end;
TV0060E0E0 = class(TObject) procedure sub_0060E0E0(A: Integer; B: Integer; S0: TW0060E0E0_0; S1: TW0060E0E0_1); end;
procedure dep_00406934(var P0; P1: Single; P2: Single);
procedure dep_00405664(P0: TObject; var P1);
implementation
procedure dep_00406934(var P0; P1: Single; P2: Single);
begin end;
procedure dep_00405664(P0: TObject; var P1);
begin end;
procedure TV0060E0E0.sub_0060E0E0(A: Integer; B: Integer; S0: TW0060E0E0_0; S1: TW0060E0E0_1);
var L100: array[0..255] of Byte;
begin
  dep_00406934(L100, S0.F4, S0.F0);
  dep_00405664(S1, L100);
end;
end.
