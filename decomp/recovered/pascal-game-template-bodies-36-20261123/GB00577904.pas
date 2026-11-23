unit GB00577904;
interface
type
TV00577904 = class;
TW00577904_1 = class;
TV00577904 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Single;
  procedure dep_00577754(P0: TObject);
  procedure sub_00577904(A: TW00577904_1);
end;
TW00577904_1 = class(TObject)
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
end;
implementation
procedure TV00577904.dep_00577754(P0: TObject);
begin end;
procedure TW00577904_1.dep_0089713C(const P0: AnsiString; P1: Single);
begin end;
procedure TV00577904.sub_00577904(A: TW00577904_1);
begin
  dep_00577754(A);
  if A = nil then Exit;
  A.dep_0089713C('Size', F14);
end;
end.
