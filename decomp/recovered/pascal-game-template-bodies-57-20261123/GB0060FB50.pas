unit GB0060FB50;
interface
type
TW0060FB50_0 = class;
TW0060FB50_1 = class;
TW0060FB50_0 = class(TObject)

end;
TW0060FB50_1 = class(TObject)

end;
TV0060FB50 = class(TObject) procedure sub_0060FB50(A: Integer; B: Integer; S0: TW0060FB50_0; S1: TW0060FB50_1); end;
function dep_004058C0(P0: TObject): Integer;
procedure dep_0040838C(P0: Integer; P1: Integer; P2: Integer); stdcall;
implementation
function dep_004058C0(P0: TObject): Integer;
begin Result := 0; end;
procedure dep_0040838C(P0: Integer; P1: Integer; P2: Integer); stdcall;
begin end;
procedure TV0060FB50.sub_0060FB50(A: Integer; B: Integer; S0: TW0060FB50_0; S1: TW0060FB50_1);
begin
  dep_0040838C(dep_004058C0(S1), dep_004058C0(S0), 3);
end;
end.
