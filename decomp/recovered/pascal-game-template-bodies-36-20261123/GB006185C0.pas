unit GB006185C0;
interface
type
TW006185C0_0 = class;
TV006185C0 = class;
TW006185C0_2 = class;
TW006185C0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006185C0 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW006185C0_2;
  procedure dep_00617FCC(P0: Integer);
  procedure sub_006185C0(A: TW006185C0_0; B: Integer);
end;
TW006185C0_2 = class(TObject)
  procedure dep_00617AA0(P0: TObject; P1: Integer);
end;
implementation
function TW006185C0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006185C0.dep_00617FCC(P0: Integer);
begin end;
procedure TW006185C0_2.dep_00617AA0(P0: TObject; P1: Integer);
begin end;
procedure TV006185C0.sub_006185C0(A: TW006185C0_0; B: Integer);
begin
  if A.dep_0040BE30('StateName') then begin
dep_00617FCC(B);
end else begin
F20.dep_00617AA0(A, B);
end;
end;
end.
