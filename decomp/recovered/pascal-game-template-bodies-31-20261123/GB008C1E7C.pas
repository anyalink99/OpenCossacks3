unit GB008C1E7C;
interface
type
TW008C1E7C_0 = ^TW008C1E7C_0R;
TV008C1E7C = class;
TW008C1E7C_0R = record
  F0: Word;
end;
TV008C1E7C = class(TObject)
  procedure dep_008C17B0;
  procedure sub_008C1E7C(A: Integer; B: TW008C1E7C_0; S0: Integer);
end;
implementation
procedure TV008C1E7C.dep_008C17B0;
begin end;
procedure TV008C1E7C.sub_008C1E7C(A: Integer; B: TW008C1E7C_0; S0: Integer);
begin
  if B.F0 <> 13 then Exit;
  dep_008C17B0;
end;
end.
