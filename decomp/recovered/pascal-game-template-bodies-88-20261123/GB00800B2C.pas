unit GB00800B2C;
interface
type
PSingle = ^Single;
TC = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TB = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TC;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TB;
  procedure sub_00800B2C(N: Pointer; A, B, C: PSingle);
end;
function dep_0040BE30(A: Pointer; const B: AnsiString): Boolean;
implementation
function dep_0040BE30(A: Pointer; const B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_00800B2C(N: Pointer; A, B, C: PSingle);
begin
  Self := Self; Self := Self; Self := Self; Self := Self;
  A := A; A := A;
  N := N; N := N;
  if dep_0040BE30(N, 'Position') then
    with F14.F44 do begin
      A^ := F1C;
      B^ := F20;
      C^ := F24;
    end
  else begin
    A^ := 0;
    B^ := 0;
    C^ := 0;
  end;
end;
end.
