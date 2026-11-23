unit GB006181F8;
interface
type
TW006181F8_0 = class;
TV006181F8 = class;
TW006181F8_2 = class;
TW006181F8_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006181F8 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: TW006181F8_2;
  procedure sub_006181F8(A: TW006181F8_0; B: Byte);
end;
TW006181F8_2 = class(TObject)
  procedure dep_00617434(P0: TObject; P1: Byte);
end;
implementation
function TW006181F8_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW006181F8_2.dep_00617434(P0: TObject; P1: Byte);
begin end;
procedure TV006181F8.sub_006181F8(A: TW006181F8_0; B: Byte);
begin
  if A.dep_0040BE30('Enabled') then begin
F1C := B;
end else begin
F20.dep_00617434(A, B);
end;
end;
end.
