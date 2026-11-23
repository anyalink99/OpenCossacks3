unit GB0088AD6C;
interface
type
TW0088AD6C_0 = class;
TV0088AD6C = class;
TW0088AD6C_2 = class;
TW0088AD6C_3 = class;
TW0088AD6C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0088AD6C = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW0088AD6C_2;
  F20: TW0088AD6C_3;
  procedure sub_0088AD6C(A: TW0088AD6C_0; B: Integer; S0: Single; S1: Single; S2: Single);
end;
TW0088AD6C_2 = class(TObject)
  procedure dep_00890D00(var P0);
end;
TW0088AD6C_3 = class(TObject)
  procedure dep_00890D00(var P0);
end;
procedure dep_004A2144(var P0; P1: Single; P2: Single; P3: Single);
implementation
function TW0088AD6C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW0088AD6C_2.dep_00890D00(var P0);
begin end;
procedure TW0088AD6C_3.dep_00890D00(var P0);
begin end;
procedure dep_004A2144(var P0; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV0088AD6C.sub_0088AD6C(A: TW0088AD6C_0; B: Integer; S0: Single; S1: Single; S2: Single);
var LC: array[0..11] of Byte;
begin
  if A.dep_0040BE30('InitialPosition') then begin
dep_004A2144(LC, S0, S1, S2);
F1C.dep_00890D00(LC);
end else begin
if not A.dep_0040BE30('PositionDispersionRange') then Exit;
dep_004A2144(LC, S0, S1, S2);
F20.dep_00890D00(LC);
end;
end;
end.
