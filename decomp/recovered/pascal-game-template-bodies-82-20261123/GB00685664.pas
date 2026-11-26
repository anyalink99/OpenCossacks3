unit GB00685664;
interface
type
TI = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TM = class(TObject)
  function dep_005BAB34: Integer;
  function dep_005BAAE0(I: Integer): TI;
end;
TN = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TM;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TN;
end;
function dep_00705944: TG;
function sub_00685664(P: Integer): Integer; stdcall;
implementation
function TM.dep_005BAB34: Integer; begin Result := 0; end;
function TM.dep_005BAAE0(I: Integer): TI; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_00685664(P: Integer): Integer; stdcall;
begin
  for Result := dep_00705944.F4C.F6C.dep_005BAB34 - 1 downto 0 do
    if P = dep_00705944.F4C.F6C.dep_005BAAE0(Result).F10 then
      Exit;
  Result := -1;
end;
end.
