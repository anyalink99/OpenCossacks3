unit GB00577754;
interface
type
TW00577754_0 = class;
TV00577754 = class;
TW00577754_0 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
end;
TV00577754 = class(TObject)
  F4: AnsiString;
  Pad0: array[0..3] of Byte;
  FC: Single;
  procedure sub_00577754(A: TW00577754_0);
end;
implementation
procedure TW00577754_0.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TW00577754_0.dep_0089713C(const P0: AnsiString; P1: Single);
begin end;
procedure TV00577754.sub_00577754(A: TW00577754_0);
begin
  if A = nil then Exit;
  A.dep_008971C4('Pattern', F4);
  A.dep_0089713C('Frequency', FC);
end;
end.
