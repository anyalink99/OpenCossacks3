unit GB0060EA98;
interface
type
TW0060EA98_0 = class;
TW0060EA98_0 = class(TObject)

end;
function dep_0040F008: Single;
procedure dep_0040FC98(P0: TObject; P1: Integer; P2: Double);
procedure sub_0060EA98(S0: Integer; S1: TW0060EA98_0); stdcall;
implementation
function dep_0040F008: Single;
begin Result := 0; end;
procedure dep_0040FC98(P0: TObject; P1: Integer; P2: Double);
begin end;
procedure sub_0060EA98(S0: Integer; S1: TW0060EA98_0); stdcall;
begin
  dep_0040FC98(S1, S0, dep_0040F008);
end;
end.
