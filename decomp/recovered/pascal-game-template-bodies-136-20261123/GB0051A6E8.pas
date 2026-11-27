unit GB0051A6E8;
interface
uses Variants;
type
TSet = set of 0..31;
TC0051EDD8 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  constructor dep_005205FC(AOwner: TObject; S: TSet; A, B: Integer; const V: Variant);
end;
TM = class(TObject)
  function dep_0051FC68(B: TObject): Pointer;
  procedure dep_005203D0(R: TC0051EDD8);
end;
function sub_0051A6E8(A: TM; B: TObject; C: Integer; V: Variant): TC0051EDD8;
implementation
procedure TC0051EDD8.V0; begin end;
procedure TC0051EDD8.V1; begin end;
procedure TC0051EDD8.V2; begin end;
procedure TC0051EDD8.V3; begin end;
procedure TC0051EDD8.V4; begin end;
procedure TC0051EDD8.V5; begin end;
procedure TC0051EDD8.V6; begin end;
procedure TC0051EDD8.V7; begin end;
procedure TC0051EDD8.V8; begin end;
constructor TC0051EDD8.dep_005205FC(AOwner: TObject; S: TSet; A, B: Integer; const V: Variant); begin end;
function TM.dep_0051FC68(B: TObject): Pointer; begin Result := nil; end;
procedure TM.dep_005203D0(R: TC0051EDD8); begin end;
function sub_0051A6E8(A: TM; B: TObject; C: Integer; V: Variant): TC0051EDD8;
begin
  Result := nil;
  if (B = nil) or (A.dep_0051FC68(B) = nil) then begin
    Result := TC0051EDD8.dep_005205FC(B, [7, 8], Integer(A), C, V);
    if Result <> nil then begin
      A := A;
      A := A;
      Result := Result;
      Result := Result;
      Result.V8;
      A.dep_005203D0(Result);
    end;
  end;
end;
end.
