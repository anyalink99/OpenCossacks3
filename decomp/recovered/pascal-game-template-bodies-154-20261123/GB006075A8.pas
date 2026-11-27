unit GB006075A8;
//va=6075A8
//size=42
//sym=TX.sub_006075A8
//keep=@TX.sub_006075A8
interface
type
TX = class(TObject)
  procedure dep_00607564(B: Integer; P: PChar; L, M: Integer);
end;
procedure sub_006075A8(O: TX; B: Integer; const S: string);
implementation
procedure TX.dep_00607564(B: Integer; P: PChar; L, M: Integer); begin end;
procedure sub_006075A8(O: TX; B: Integer; const S: string);
begin
  O.dep_00607564(B, PChar(S), Length(S) + 1, 1);
end;
end.
