unit GB008A0244;
interface
type TMP008A0244_308 = procedure(const P0: AnsiString; const P1: AnsiString) of object;
type
TV008A0244 = class;
TV008A0244 = class(TObject)
  Pad0: array[0..771] of Byte;
  F308: TMP008A0244_308;
  procedure sub_008A0244(A: AnsiString; B: AnsiString);
end;
implementation
procedure TV008A0244.sub_008A0244(A: AnsiString; B: AnsiString);
begin
  if not Assigned(F308) then Exit;
  F308(A, B);
end;
end.
