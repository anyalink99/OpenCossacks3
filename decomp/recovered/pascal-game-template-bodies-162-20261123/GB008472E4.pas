unit GB008472E4;
interface
type
TG = class(TObject)
  function dep_00895358(B: Integer; C: Pointer; D: Integer): Pointer;
end;
var
  dep_008FBE08: TG;
function dep_00895358(A: Pointer; B: Integer; C: Pointer; D: Integer): Pointer;
function sub_008472E4(P: Pointer): Pointer;
implementation
function TG.dep_00895358(B: Integer; C: Pointer; D: Integer): Pointer; begin Result := nil; end;
function dep_00895358(A: Pointer; B: Integer; C: Pointer; D: Integer): Pointer; begin Result := nil; end;
function sub_008472E4(P: Pointer): Pointer;
begin
  repeat
  Result := dep_00895358(Pointer(Integer(dep_008FBE08) * 1), 0, P, 0);
  until True;
end;
end.
