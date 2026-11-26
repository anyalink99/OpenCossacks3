unit GB008641D8;
//SYM TX.sub_008641D8
interface
type
TA = class(TObject) procedure dep_00865458(P: Pointer; const S: AnsiString); end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TA;
  procedure sub_008641D8(P: Pointer; B: Boolean);
end;
implementation
procedure TA.dep_00865458(P: Pointer; const S: AnsiString); begin end;
procedure TX.sub_008641D8(P: Pointer; B: Boolean);
begin
  if B then F18.dep_00865458(P, '1') else F18.dep_00865458(P, '0');
end;
end.
