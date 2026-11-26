unit GB006C7700;
interface
type TK = class(TObject)
  function dep_00737548(A: Integer): Integer;
end;
TH = class(TObject)
  Pad: array[0..$190-5] of Byte;
  F190: TK;
end;
TG = class(TObject)
  Pad: array[0..$4C-5] of Byte;
  F4C: TH;
end;
function dep_00705944: TG;
function sub_006C7700(A: Integer): Integer; stdcall;
implementation
function TK.dep_00737548(A: Integer): Integer; begin Result := 0; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_006C7700(A: Integer): Integer; stdcall;
begin
  try
    Result := dep_00705944.F4C.F190.dep_00737548(A);
  except
    Result := 0;
  end;
end;
end.
