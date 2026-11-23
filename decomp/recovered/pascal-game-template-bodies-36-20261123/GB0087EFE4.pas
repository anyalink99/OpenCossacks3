unit GB0087EFE4;
interface
type
TW0087EFE4_0 = class;
TV0087EFE4 = class;
TW0087EFE4_2 = class;
TW0087EFE4_3 = class;
TW0087EFE4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0087EFE4 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0087EFE4_2;
  Pad1: array[0..3] of Byte;
  F1C: TW0087EFE4_3;
  procedure sub_0087EFE4(A: TW0087EFE4_0; B: Integer; S0: Single; S1: Single; S2: Single);
end;
TW0087EFE4_2 = class(TObject)
  procedure dep_00890CA4(P0: Single; P1: Single; P2: Single);
end;
TW0087EFE4_3 = class(TObject)
  procedure dep_00890CA4(P0: Single; P1: Single; P2: Single);
end;
implementation
function TW0087EFE4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW0087EFE4_2.dep_00890CA4(P0: Single; P1: Single; P2: Single);
begin end;
procedure TW0087EFE4_3.dep_00890CA4(P0: Single; P1: Single; P2: Single);
begin end;
procedure TV0087EFE4.sub_0087EFE4(A: TW0087EFE4_0; B: Integer; S0: Single; S1: Single; S2: Single);
begin
  if A.dep_0040BE30('Target') then begin
F14.dep_00890CA4(S0, S1, S2);
end else begin
if not A.dep_0040BE30('Offset') then Exit;
F1C.dep_00890CA4(S0, S1, S2);
end;
end;
end.
