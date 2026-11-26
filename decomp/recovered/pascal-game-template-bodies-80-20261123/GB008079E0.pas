unit GB008079E0;
interface
type
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(P: TObject);
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TY = class(TObject)
  procedure dep_00807774(O: TObject);
end;
TX = class(TObject)
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V4C; virtual; abstract;
  function dep_00807960: TY;
  procedure dep_00807AA8;
  procedure sub_008079E0(P: TObject);
end;
var dep_00894E68: TD008986C0C;
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(P: TObject); begin end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TY.dep_00807774(O: TObject); begin end;
function TX.dep_00807960: TY; begin Result := nil; end;
procedure TX.dep_00807AA8; begin end;
procedure TX.sub_008079E0(P: TObject);
var L: TD008986C0; N: TN; Y: TY; I: Integer;
begin

  if P <> nil then
  begin
    L := dep_00894E68.dep_008986C0;
    L.dep_0089917C(P);
    N := L.dep_008990A4(0);
    if N = nil then
    begin
      L.Free;
      Exit;
    end;
    V4C;
    N := N.dep_008959F8('RiverDecalSetList');
    for I := 0 to N.dep_008959B0 - 1 do
    begin
      Y := dep_00807960;
      Y.dep_00807774(N.dep_00895D5C(I));
    end;
    L.Free;
    dep_00807AA8;
  end;
end;
end.
