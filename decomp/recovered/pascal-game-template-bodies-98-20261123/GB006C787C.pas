unit GB006C787C;
interface
type TG = class(TObject)
  procedure dep_007375EC(A, B: Boolean);
  function dep_0073791C(A: Integer): Integer;
  function dep_00737844(A: Integer): Integer;
end;
TH = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: TG;
end;
TF = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TH;
end;
function dep_00705944: TF;
function sub_006C787C(A, B: Boolean): Boolean; stdcall;
implementation
procedure TG.dep_007375EC(A, B: Boolean); begin end;
function TG.dep_0073791C(A: Integer): Integer; begin Result := 0; end;
function TG.dep_00737844(A: Integer): Integer; begin Result := 0; end;
function dep_00705944: TF; begin Result := nil; end;
function sub_006C787C(A, B: Boolean): Boolean; stdcall;
begin
  try
    dep_00705944.F4C.F190.dep_007375EC(A, B);
    Result := True;
  except
    Result := False;
  end;
end;
end.
