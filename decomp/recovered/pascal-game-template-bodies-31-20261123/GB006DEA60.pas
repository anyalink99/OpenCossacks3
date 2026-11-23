unit GB006DEA60;
interface
type
TW006DEA60_0 = class;
TW006DEA60_1 = class;
TW006DEA60_0 = class(TObject)

end;
TW006DEA60_1 = class(TObject)

end;
TV006DEA60 = class(TObject) procedure sub_006DEA60(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single; S4: Single; S5: TW006DEA60_1); end;
function dep_006D87A4(P0: TObject): Integer;
procedure dep_004A21E8(var P0; P1: Single; P2: Single; P3: Single; P4: Single; P5: Single);
procedure dep_005F29BC(P0: TObject; var P1);
implementation
function dep_006D87A4(P0: TObject): Integer;
begin Result := 0; end;
procedure dep_004A21E8(var P0; P1: Single; P2: Single; P3: Single; P4: Single; P5: Single);
begin end;
procedure dep_005F29BC(P0: TObject; var P1);
begin end;
procedure TV006DEA60.sub_006DEA60(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single; S4: Single; S5: TW006DEA60_1);
var L0: TW006DEA60_0; L10: array[0..15] of Byte;
begin
  L0 := TW006DEA60_0(dep_006D87A4(S5));
  if L0 = nil then Exit;
  dep_004A21E8(L10, S0, S4, S3, S2, S1);
  dep_005F29BC(L0, L10);
end;
end.
