//@TS.sub_00546020
unit GB00546020;
interface
type
TD00545EF8 = class(TObject)
  F4: Integer;
  F8: Integer;
  constructor dep_00545EF8;
end;
TD00545EF8C = class of TD00545EF8;
TL = class(TObject)
  procedure dep_0089DD90(P: Pointer);
end;
TS = class(TObject)
  F4: TL;
  function dep_00545FF4(K: Integer): TD00545EF8;
  function sub_00546020(K: Integer): TD00545EF8;
end;
var dep_00545A4C: TD00545EF8C;
implementation
constructor TD00545EF8.dep_00545EF8; begin end;
procedure TL.dep_0089DD90(P: Pointer); begin end;
function TS.dep_00545FF4(K: Integer): TD00545EF8; begin Result := nil; end;
function TS.sub_00546020(K: Integer): TD00545EF8;
begin
  Result := dep_00545FF4(K);
  if Result = nil then begin
    Result := dep_00545A4C.dep_00545EF8;
    Result.F8 := K;
    F4.dep_0089DD90(Result);
  end;
end;
end.
