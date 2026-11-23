unit GB0083B90C;
interface
type
TV0083B90C = class;
TV0083B90C = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: AnsiString;
  Pad1: array[0..135] of Byte;
  FC0: Integer;
  procedure sub_0083B90C(A: AnsiString; B: Integer);
end;
function dep_0040BE30(const P0: AnsiString; const P1: AnsiString): Boolean;
implementation
function dep_0040BE30(const P0: AnsiString; const P1: AnsiString): Boolean;
begin Result := False; end;
procedure TV0083B90C.sub_0083B90C(A: AnsiString; B: Integer);
begin
  if dep_0040BE30(A, F34) then Exit;
  FC0 := 0;
  F34 := A;
end;
end.
