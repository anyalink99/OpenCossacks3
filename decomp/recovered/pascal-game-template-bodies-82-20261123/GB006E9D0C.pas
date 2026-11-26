unit GB006E9D0C;
interface
type
TG = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: TObject;
  function dep_0070643C(P: Pointer): Pointer;
end;
function dep_00705944: TG;
procedure sub_006E9D0C(P: Pointer); stdcall;
implementation
function TG.dep_0070643C(P: Pointer): Pointer; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_006E9D0C(P: Pointer); stdcall;
begin
  if dep_00705944.dep_0070643C(P) <> nil then begin
    if dep_00705944.F74 = TObject(P) then
      dep_00705944.F74 := nil;
    TObject(P).Free;
  end;
end;
end.
