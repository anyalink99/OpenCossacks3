unit GB0086444C;
//SYM TX.sub_0086444C
interface
type
TA = class(TObject) procedure dep_00865418(P: Pointer; const S: AnsiString); end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TA;
  procedure sub_0086444C(P: Pointer; B: Boolean);
end;
implementation
procedure TA.dep_00865418(P: Pointer; const S: AnsiString); begin end;
procedure TX.sub_0086444C(P: Pointer; B: Boolean);
begin
  if B then F18.dep_00865418(P, '1') else F18.dep_00865418(P, '0');
end;
end.
