unit GB00804460;
interface
type
TR4 = Integer;
TQ = class(TObject)
  Pad0: array[0..$DC04-5] of Byte;
  FDC04, FDC08, FDC0C, FDC10: TR4;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TQ;
  procedure sub_00804460(const Name: AnsiString; var A, B, C, D: TR4);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_00804460(const Name: AnsiString; var A, B, C, D: TR4);
  procedure N; begin A := 0; end;
begin
  if dep_0040BE30(Name, 'Diffuse') then
    with F14 do begin
      A := FDC04 * 1;
      B := FDC08 * 1;
      C := FDC0C * 1;
      D := FDC10 * 1;
    end;
end;
end.
