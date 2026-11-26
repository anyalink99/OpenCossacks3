unit GB004ED14C;
interface
type
TSet = set of 0..7;
TImg = class(TObject)
  function dep_004354FC: Integer;
  function dep_00435514: Integer;
end;
TK = class(TObject)
  class procedure C00; virtual; class procedure C01; virtual; class procedure C02; virtual; class procedure C03; virtual;
  class procedure C04; virtual; class procedure C05; virtual; class procedure C06; virtual; class procedure C07; virtual;
  class procedure C08; virtual; class procedure C09; virtual; class procedure C10; virtual; class procedure C11; virtual;
  class function C12: Integer; virtual;
end;
TC004E7644 = class(TK)
  function dep_004EB578(I: Byte): TImg;
end;
TR = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: Integer;
end;
TV004ED14C = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TR;
  Pad1: array[0..$22-$1C-1] of Byte;
  F22: TSet;
  Pad2: array[0..$24-$23-1] of Byte;
  F24: TK;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  procedure V3; virtual; procedure V4; virtual; procedure V5; virtual;
  procedure V6(T: Integer); virtual;
  procedure dep_004ED0D8;
  function sub_004ED14C: Integer;
end;
var dep_008FCBB4: ^Boolean;
implementation
function TImg.dep_004354FC: Integer; begin Result := 0; end;
function TImg.dep_00435514: Integer; begin Result := 0; end;
class procedure TK.C00; begin end; class procedure TK.C01; begin end; class procedure TK.C02; begin end; class procedure TK.C03; begin end;
class procedure TK.C04; begin end; class procedure TK.C05; begin end; class procedure TK.C06; begin end; class procedure TK.C07; begin end;
class procedure TK.C08; begin end; class procedure TK.C09; begin end; class procedure TK.C10; begin end; class procedure TK.C11; begin end;
class function TK.C12: Integer; begin Result := 0; end;
function TC004E7644.dep_004EB578(I: Byte): TImg; begin Result := nil; end;
procedure TV004ED14C.V0; begin end; procedure TV004ED14C.V1; begin end; procedure TV004ED14C.V2; begin end;
procedure TV004ED14C.V3; begin end; procedure TV004ED14C.V4; begin end; procedure TV004ED14C.V5; begin end;
procedure TV004ED14C.V6(T: Integer); begin end;
procedure TV004ED14C.dep_004ED0D8; begin end;
function TV004ED14C.sub_004ED14C: Integer;
var X: TC004E7644; N, T, J: Integer; I: Byte; Img: TImg; B: Boolean;
begin
  if (F18.F8 = 0) or (F22 <> []) then
  begin
    dep_004ED0D8;
    T := F24.C12;
    if (T <> $8513) or dep_008FCBB4^ then
      if T = $8513 then
      begin
        X := F24 as TC004E7644;
        N := X.dep_004EB578(0).dep_004354FC;
        B := N > 0;
        if B then
          for I := 0 to 5 do
          begin
            Img := X.dep_004EB578(I);
            B := (N = Img.dep_004354FC) and (N = Img.dep_00435514);
            if not B then Break;
          end;
        if B then
          for J := $8515 to $851A do V6(J);
      end
      else
        V6(T);
  end;
  Result := F18.F8;
end;
end.
