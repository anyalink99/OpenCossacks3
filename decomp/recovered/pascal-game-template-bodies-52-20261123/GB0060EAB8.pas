unit GB0060EAB8;
interface
type
TW0060EAB8_0 = class;
TW0060EAB8_1 = class;
TW0060EAB8_0 = class(TObject)

end;
TW0060EAB8_1 = class(TObject)

end;
TV0060EAB8 = class(TObject) procedure sub_0060EAB8(A: Integer; B: Integer; S0: TW0060EAB8_0; S1: TW0060EAB8_1; S2: Integer); end;
function dep_0040D560(P0: TObject): Single;
procedure dep_0040FC98(P0: TObject; P1: Integer; P2: Double);
implementation
function dep_0040D560(P0: TObject): Single;
begin Result := 0; end;
procedure dep_0040FC98(P0: TObject; P1: Integer; P2: Double);
begin end;
procedure TV0060EAB8.sub_0060EAB8(A: Integer; B: Integer; S0: TW0060EAB8_0; S1: TW0060EAB8_1; S2: Integer);
begin
  dep_0040FC98(S1, S2, dep_0040D560(S0));
end;
end.
