unit GB0088AD10;
interface
type
TW0088AD10_0 = class;
TV0088AD10 = class;
TW0088AD10_2 = class;
TW0088AD10_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0088AD10 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0088AD10_2;
  procedure sub_0088AD10(A: TW0088AD10_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
end;
TW0088AD10_2 = class(TObject)
  procedure dep_00890CD0(var P0);
end;
procedure dep_004A21E8(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
implementation
function TW0088AD10_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW0088AD10_2.dep_00890CD0(var P0);
begin end;
procedure dep_004A21E8(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
begin end;
procedure TV0088AD10.sub_0088AD10(A: TW0088AD10_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
var L10: array[0..15] of Byte;
begin
  if not A.dep_0040BE30('InitialVelocity') then Exit;
  dep_004A21E8(L10, S0, S1, S2, S3);
  F18.dep_00890CD0(L10);
end;
end.
