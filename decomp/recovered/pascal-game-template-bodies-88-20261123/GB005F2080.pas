unit GB005F2080;
interface
type
PSingle = ^Single;
TC = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TC;
  procedure sub_005F2080(N: Pointer; A, B, C, D: PSingle);
end;
function dep_0040BE30(A: Pointer; const B: AnsiString): Boolean;
implementation
function dep_0040BE30(A: Pointer; const B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_005F2080(N: Pointer; A, B, C, D: PSingle);
begin
  Self := Self; Self := Self; Self := Self; Self := Self;
  A := A; A := A;
  N := N; N := N;
  if dep_0040BE30(N, 'TranslationSpeed') then
    with F10 do begin
      A^ := F1C;
      B^ := F20;
      C^ := F24;
      D^ := F28;
    end
  else begin
    A^ := 0;
    B^ := 0;
    C^ := 0;
    D^ := 0;
  end;
end;
end.
