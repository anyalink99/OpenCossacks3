unit GB0051DB14;
// sym: TL0051DB14.sub_0051DB14
// binds: {"Variants.@VarAddRef": "420064", "Variants.@VarClr": "419B00"}
// keep: ["TC0051EDD8"]
interface
type
TL0051DB14 = class;
TC0051EDD8 = class(TObject)
  constructor dep_005205FC(A: TObject; B: Integer; S: TL0051DB14; P: Pointer; const V: Variant);
end;
TL0051DB14 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Byte;
  function dep_0051FC68(A: TObject): TObject;
  procedure dep_005203D0(O: TC0051EDD8);
  function sub_0051DB14(A: TObject; B: Integer; P: Pointer; V: Variant): TC0051EDD8;
end;
implementation
constructor TC0051EDD8.dep_005205FC(A: TObject; B: Integer; S: TL0051DB14; P: Pointer; const V: Variant); begin end;
function TL0051DB14.dep_0051FC68(A: TObject): TObject; begin Result := nil; end;
procedure TL0051DB14.dep_005203D0(O: TC0051EDD8); begin end;
function TL0051DB14.sub_0051DB14(A: TObject; B: Integer; P: Pointer; V: Variant): TC0051EDD8;
begin
  Result := nil;
  if (P <> nil) and (F10 and 4 = 0) then
    if (A = nil) or (dep_0051FC68(A) = nil) then
    begin
      Result := TC0051EDD8.dep_005205FC(A, B, Self, P, V);
      if Result <> nil then dep_005203D0(Result);
    end;
end;
end.
