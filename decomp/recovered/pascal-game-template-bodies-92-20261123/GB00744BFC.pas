//744BFC 81 @sub_00744BFC sub_00744BFC
unit GB00744BFC;
interface
type
TVec3 = packed record
  X, Y, Z: Single;
end;
TA = class
  function dep_00743E60: Integer;
  function dep_00743E24(I: Integer): TObject;
end;
TB = class
  F4: TObject;
end;
procedure sub_00744BFC(A: TA; B: TB; C: TVec3; D: Integer);
implementation
function TA.dep_00743E60: Integer; begin Result := 0; end;
function TA.dep_00743E24(I: Integer): TObject; begin Result := nil; end;
procedure sub_00744BFC(A: TA; B: TB; C: TVec3; D: Integer);
  procedure dep_00744BA0(X: TObject);
  begin
    if X = nil then begin D := 0; C.X := 0; end;
  end;
var I: Integer;
begin
  if B.F4 <> nil then
    dep_00744BA0(B.F4)
  else
    for I := 0 to A.dep_00743E60 - 1 do
      dep_00744BA0(A.dep_00743E24(I));
end;
end.
