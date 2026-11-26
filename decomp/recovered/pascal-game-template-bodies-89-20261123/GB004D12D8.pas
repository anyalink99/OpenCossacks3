unit GB004D12D8;
interface
type
TX = class;
T5C = class(TObject)
  procedure dep_004CFE34(X: TX);
end;
T13C = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Pointer;
  Pad1: array[0..$13C-$24-1] of Byte;
  F13C: T13C;
  procedure sub_004D12D8;
end;
procedure dep_0089151C(var P: Pointer);
implementation
procedure T5C.dep_004CFE34(X: TX); begin end;
procedure dep_0089151C(var P: Pointer); begin end;
procedure TX.sub_004D12D8;
begin
  if F20 <> nil then begin
    dep_0089151C(F20);
    if (F13C <> nil) and (F13C.F5C <> nil) then F13C.F5C.dep_004CFE34(Self);
  end;
end;
end.
