unit GB00884934_R2b;
interface
type
TY = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
end;
PSingle = ^Single;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TY;
  procedure sub_00884934(const Name: string; var A, B, C, D: Single);
end;
function dep_0040BE30(const S1, S2: string): Boolean;
implementation
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
procedure TX.sub_00884934(const Name: string; var A, B, C, D: Single);
begin
  if (F10 <> nil) and dep_0040BE30(Name, 'Offset') then
  begin
    A := F10.F18;
    B := F10.F1C;
    C := F10.F20;
  end
  else begin
    A := 0;
    B := 0;
    C := 0;
    D := 0;
  end;
end;
end.
