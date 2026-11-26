unit GB006C460C;
interface
procedure dep_004039EC(P: Pointer; A, B: Integer);
procedure sub_006C460C(P: PPointer; A, B: Integer); stdcall;
implementation
procedure dep_004039EC(P: Pointer; A, B: Integer); begin end;
procedure sub_006C460C(P: PPointer; A, B: Integer); stdcall;
begin
  try
    if PInteger(P)^ <> 0 then dep_004039EC(P^, A, B);
  except
  end;
end;
end.
