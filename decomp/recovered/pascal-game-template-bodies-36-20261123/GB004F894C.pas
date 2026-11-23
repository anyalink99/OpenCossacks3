unit GB004F894C;
interface
type
TV004F894C = class;
TV004F894C = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Integer;
  procedure dep_004F8540;
  procedure sub_004F894C(A: Integer);
end;
implementation
procedure TV004F894C.dep_004F8540;
begin end;
procedure TV004F894C.sub_004F894C(A: Integer);
begin
  if A = F64 then Exit;
  dep_004F8540;
end;
end.
