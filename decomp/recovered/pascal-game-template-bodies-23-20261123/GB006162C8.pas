unit GB006162C8;
interface
type
TW006162C8_0 = class;
TV006162C8 = class;
TW006162C8_2 = class;
TW006162C8_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006162C8 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Byte;
  Pad1: array[0..10] of Byte;
  F28: TW006162C8_2;
  procedure sub_006162C8(A: TW006162C8_0; B: Byte);
end;
TW006162C8_2 = class(TObject)
  procedure dep_00617434(P0: TObject; P1: Byte);
end;
implementation
function TW006162C8_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW006162C8_2.dep_00617434(P0: TObject; P1: Byte);
begin end;
procedure TV006162C8.sub_006162C8(A: TW006162C8_0; B: Byte);
begin
  if A.dep_0040BE30('ValBool') then begin
F1C := B;
end else begin
F28.dep_00617434(A, B);
end;
end;
end.
