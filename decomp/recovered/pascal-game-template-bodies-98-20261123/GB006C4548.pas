unit GB006C4548;
interface
procedure dep_00402ECC(var A: Integer; B: Integer);
procedure sub_006C4548(var A: Integer; B: Integer); stdcall;
implementation
procedure dep_00402ECC(var A: Integer; B: Integer); begin end;
procedure sub_006C4548(var A: Integer; B: Integer); stdcall;
begin
  try
    dep_00402ECC(A, B);
  except
  end;
end;
end.
