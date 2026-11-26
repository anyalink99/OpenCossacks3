unit GB0081E3FC;
interface
type
TV = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Integer;
  F40: Integer;
end;
TX = class(TObject)
  procedure sub_0081E3FC(P: TV);
end;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall;
procedure dep_004AFD74(M: Integer); stdcall;
procedure dep_004AFDBC; stdcall;
implementation
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall; begin end;
procedure dep_004AFD74(M: Integer); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure TX.sub_0081E3FC(P: TV);
begin
  dep_004AFC5C(0, 0, P.F3C, P.F40);
  dep_004AFD74($1700);
  dep_004AFDBC;
  dep_004AFD74($1701);
  dep_004AFDBC;
  dep_004AFD74($1700);
end;
end.
