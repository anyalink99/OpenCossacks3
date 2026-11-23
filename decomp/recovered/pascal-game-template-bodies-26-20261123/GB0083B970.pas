unit GB0083B970;
interface
type
TV0083B970 = class;
TV0083B970 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: AnsiString;
  Pad1: array[0..135] of Byte;
  FC4: Integer;
  procedure sub_0083B970(A: AnsiString; B: Integer);
end;
function dep_0040BE30(const P0: AnsiString; const P1: AnsiString): Boolean;
implementation
function dep_0040BE30(const P0: AnsiString; const P1: AnsiString): Boolean;
begin Result := False; end;
procedure TV0083B970.sub_0083B970(A: AnsiString; B: Integer);
begin
  if dep_0040BE30(A, F38) then Exit;
  FC4 := 0;
  F38 := A;
end;
end.
