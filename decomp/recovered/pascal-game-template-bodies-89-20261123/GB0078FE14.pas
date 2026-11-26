unit GB0078FE14;
interface
type
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure dep_0089DEC0(A, B: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TL;
  procedure sub_0078FE14(A, B: Integer);
end;
implementation
procedure TL.dep_0089DEC0(A, B: Integer); begin end;
procedure TX.sub_0078FE14(A, B: Integer);
begin
  if (A >= 0) and (A < F30.FC) and (B >= 0) and (B < F30.FC) then F30.dep_0089DEC0(A, B);
end;
end.
