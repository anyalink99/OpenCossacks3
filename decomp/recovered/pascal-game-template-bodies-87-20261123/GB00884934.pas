unit GB00884934;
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
  procedure sub_00884934(S: Pointer; A: PSingle; var B, C, D: Single);
end;
function dep_0040BE30(A: Pointer; const B: AnsiString): Boolean;
implementation
function dep_0040BE30(A: Pointer; const B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_00884934(S: Pointer; A: PSingle; var B, C, D: Single);
begin
  Self := Self; Self := Self; A := A; S := S;
  if (F10 <> nil) and dep_0040BE30(S, 'Offset') then
    with F10 do begin
      A^ := F18;
      B := F1C;
      C := F20;
    end
  else begin
    A^ := 0;
    B := 0;
    C := 0;
    D := 0;
  end;
end;
end.
