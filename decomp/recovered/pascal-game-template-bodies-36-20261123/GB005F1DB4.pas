unit GB005F1DB4;
interface
type
TW005F1DB4_0 = class;
TV005F1DB4 = class;
TW005F1DB4_2 = class;
TW005F1DB4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV005F1DB4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW005F1DB4_2;
  procedure sub_005F1DB4(A: TW005F1DB4_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
end;
TW005F1DB4_2 = class(TObject)
  procedure dep_00890C38(P0: Single; P1: Single; P2: Single; P3: Single);
end;
implementation
function TW005F1DB4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW005F1DB4_2.dep_00890C38(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV005F1DB4.sub_005F1DB4(A: TW005F1DB4_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
begin
  if not A.dep_0040BE30('TranslationSpeed') then Exit;
  F10.dep_00890C38(S0, S1, S2, S3);
end;
end.
