unit GB008D242C;
interface
type
TV008D242C = class;
TW008D242C_1 = class;
TV008D242C = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW008D242C_1;
  procedure sub_008D242C(A: AnsiString; B: Integer);
end;
TW008D242C_1 = class(TObject)
  procedure dep_008990CC(const P0: AnsiString);
end;
implementation
procedure TW008D242C_1.dep_008990CC(const P0: AnsiString);
begin end;
procedure TV008D242C.sub_008D242C(A: AnsiString; B: Integer);
begin
  F34.dep_008990CC(A);
end;
end.
