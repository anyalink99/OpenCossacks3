unit GB0084610C;
interface
type
TC = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Byte;
  procedure V0; virtual;
  procedure V1; virtual;
  constructor Create(AOwner: TObject); virtual;
  procedure V3(Src: TC); virtual;
end;
TCC = class of TC;
function sub_0084610C(AOwner: TObject; Cls: TCC; Src: TC): TC;
implementation
procedure TC.V0; begin end;
procedure TC.V1; begin end;
constructor TC.Create(AOwner: TObject); begin end;
procedure TC.V3(Src: TC); begin end;
function sub_0084610C(AOwner: TObject; Cls: TCC; Src: TC): TC;
begin
  Result := Result; Result := Result;
  if Src <> nil then begin
    if (Src.F9 = 0) and (Src.F8 = 1) then begin
      Result := Cls.Create(AOwner);
      Result.V3(Src);
    end else
      Result := Src;
  end else
    Result := Cls.Create(AOwner);
end;
end.
