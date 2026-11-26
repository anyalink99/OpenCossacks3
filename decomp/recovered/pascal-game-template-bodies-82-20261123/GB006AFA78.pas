unit GB006AFA78;
interface
type
TM = class(TObject)
  procedure dep_007AA9D0(A: Integer; B: Boolean);
end;
TA = class(TObject)
  function dep_00710270: TM;
end;
TOb = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TA;
end;
function dep_00705944: TOb;
procedure sub_006AFA78(A: Integer; B: Boolean); stdcall;
implementation
procedure TM.dep_007AA9D0(A: Integer; B: Boolean); begin end;
function TA.dep_00710270: TM; begin Result := nil; end;
function dep_00705944: TOb; begin Result := nil; end;
procedure sub_006AFA78(A: Integer; B: Boolean); stdcall;
begin
  try
    dep_00705944.F4C.dep_00710270.dep_007AA9D0(A, B);
  finally
  end;
end;
end.
