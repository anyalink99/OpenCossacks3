unit GB0088B174;
interface
type
TY = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
end;
PSingle = ^Single;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TY;
  procedure sub_0088B174(S: Pointer; A: PSingle; var B, C, D: Single);
end;
function dep_0040BE30(A: Pointer; const B: AnsiString): Boolean;
implementation
function dep_0040BE30(A: Pointer; const B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_0088B174(S: Pointer; A: PSingle; var B, C, D: Single);
begin
  Self := Self; Self := Self; A := A; S := S;
  if dep_0040BE30(S, 'InitialVelocity') then
    with F18 do begin
      A^ := F1C;
      B := F20;
      C := F24;
      D := F28;
    end
  else begin
    A^ := 0;
    B := 0;
    C := 0;
    D := 0;
  end;
end;
end.
