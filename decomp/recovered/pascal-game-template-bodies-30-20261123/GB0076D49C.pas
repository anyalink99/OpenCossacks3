unit GB0076D49C;
{$G+}
interface
uses GC0076D49C;
type
TV0076D49C = class;
TW0076D49C_1 = class;
TW0076D49C_2 = class;
TV0076D49C = class(TObject)
  Pad0: array[0..699] of Byte;
  F2C0: TW0076D49C_1;
  Pad1: array[0..103] of Byte;
  F32C: Integer;
  procedure dep_0076C95C;
  procedure sub_0076D49C(A: Integer; B: TW0076D49C_2);
end;
TW0076D49C_1 = class(TObject)
  procedure dep_00863FD0(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00863A38(P0: Integer);
end;
TW0076D49C_2 = class(TObject)
  function dep_0040C758: AnsiString;
end;
implementation
procedure TV0076D49C.dep_0076C95C;
begin end;
procedure TW0076D49C_1.dep_00863FD0(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TW0076D49C_1.dep_00863A38(P0: Integer);
begin end;
function TW0076D49C_2.dep_0040C758: AnsiString;
begin Result := ''; end;
procedure TV0076D49C.sub_0076D49C(A: Integer; B: TW0076D49C_2);
begin
  if F32C = 0 then Exit;
  if F2C0 = nil then Exit;
  dep_009048F0 := 2;
  F2C0.dep_00863FD0('tag', B.dep_0040C758);
  F2C0.dep_00863A38(F32C);
  dep_0076C95C;
end;
end.
