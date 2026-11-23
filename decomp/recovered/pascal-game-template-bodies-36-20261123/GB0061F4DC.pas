unit GB0061F4DC;
interface
type
TW0061F4DC_0 = class;
TV0061F4DC = class;
TW0061F4DC_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0061F4DC = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Integer;
  procedure sub_0061F4DC(A: TW0061F4DC_0; B: Integer);
end;
implementation
function TW0061F4DC_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0061F4DC.sub_0061F4DC(A: TW0061F4DC_0; B: Integer);
begin
  if not A.dep_0040BE30('SpeedDir') then Exit;
  F50 := B;
end;
end.
