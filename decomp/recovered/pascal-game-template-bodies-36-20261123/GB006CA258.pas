unit GB006CA258;
interface
type
TW006CA258_0 = class;
TV006CA258 = class;
TW006CA258_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006CA258 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Integer;
  procedure sub_006CA258(A: TW006CA258_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
end;
procedure dep_004A225C(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
implementation
function TW006CA258_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure dep_004A225C(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
begin end;
procedure TV006CA258.sub_006CA258(A: TW006CA258_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
begin
  if not A.dep_0040BE30('Color') then Exit;
  dep_004A225C(F68, S0, S1, S2, S3);
end;
end.
