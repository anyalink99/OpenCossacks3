unit GB005859A0;
interface
type
TV005859A0 = class;
TW005859A0_1 = class;
TV005859A0 = class(TObject)
  procedure dep_005859E4;
  function dep_005859FC: Integer;
  procedure sub_005859A0(A: TW005859A0_1);
end;
TW005859A0_1 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): Integer;
end;
procedure dep_00584C14(P0: Integer; P1: Integer);
implementation
procedure TV005859A0.dep_005859E4;
begin end;
function TV005859A0.dep_005859FC: Integer;
begin Result := 0; end;
function TW005859A0_1.dep_008959B0: Integer;
begin Result := 0; end;
function TW005859A0_1.dep_00895D5C(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00584C14(P0: Integer; P1: Integer);
begin end;
procedure TV005859A0.sub_005859A0(A: TW005859A0_1);
var L0: Integer; I1: Integer;
begin
  dep_005859E4;
  if A = nil then Exit;
  L0 := A.dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
dep_00584C14(dep_005859FC, A.dep_00895D5C(I1));
end;
end;
end.
