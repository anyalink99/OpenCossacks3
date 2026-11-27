unit GB00547048;
interface
type
PPtrArr = ^TPtrArr;
TPtrArr = array[0..1000] of Pointer;
TL = class(TObject)
  F4: Integer; F8: PPtrArr; FC: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure dep_0089E0F0(N: Integer);
end;
TV = class(TObject)
  function dep_00546B4C: Integer;
end;
TE = class(TObject)
  constructor dep_00546FE0;
end;
TEC = class of TE;
TEvt = procedure of object;
TX = class(TObject)
  F4: TV; F8: TL; FC: Integer;
  F10: TEvt; F18: TEvt; F20: TEvt; F28: TEvt;
  function dep_00547014: Boolean;
  procedure dep_00547138;
  procedure dep_00547384;
  procedure dep_00547228;
  procedure dep_00547454;
  procedure dep_005471B0;
  procedure dep_005473EC;
  procedure dep_005472A8;
  procedure dep_005474C8;
  procedure dep_00547330;
  procedure dep_00547530;
  procedure dep_005472EC;
  procedure dep_005474FC;
  procedure sub_00547048(V: TV);
end;
var dep_00546448: TEC;
implementation
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
procedure TL.V5; begin end;
procedure TL.V6; begin end;
procedure TL.V7; begin end;
procedure TL.V8; begin end;
procedure TL.V9; begin end;
procedure TL.V10; begin end;
procedure TL.V11; begin end;
procedure TL.V12; begin end;
procedure TL.V13; begin end;
procedure TL.V14; begin end;
procedure TL.V15; begin end;
procedure TL.V16; begin end;
procedure TL.V17; begin end;
procedure TL.V18; begin end;
procedure TL.V19; begin end;
procedure TL.dep_0089E0F0(N: Integer); begin end;
function TV.dep_00546B4C: Integer; begin Result := 0; end;
constructor TE.dep_00546FE0; begin end;
function TX.dep_00547014: Boolean; begin Result := False; end;
procedure TX.dep_00547138; begin end;
procedure TX.dep_00547384; begin end;
procedure TX.dep_00547228; begin end;
procedure TX.dep_00547454; begin end;
procedure TX.dep_005471B0; begin end;
procedure TX.dep_005473EC; begin end;
procedure TX.dep_005472A8; begin end;
procedure TX.dep_005474C8; begin end;
procedure TX.dep_00547330; begin end;
procedure TX.dep_00547530; begin end;
procedure TX.dep_005472EC; begin end;
procedure TX.dep_005474FC; begin end;
procedure TX.sub_00547048(V: TV);
var T: TV; I: Integer; B: Boolean;
begin
  F4 := V;
  F8.V19;
  T := F4;
  if T <> nil then
  begin
    F8.dep_0089E0F0(T.dep_00546B4C);
    for I := 0 to F4.dep_00546B4C - 1 do
      F8.F8^[I] := dep_00546448.dep_00546FE0;
  end;
  B := dep_00547014;
  if F8.FC > 1 then
  begin
    F10 := dep_00547138;
    F20 := dep_00547384;
    if B then
    begin
      F18 := dep_00547228;
      F28 := dep_00547454;
    end
    else
    begin
      F18 := dep_005471B0;
      F28 := dep_005473EC;
    end;
  end
  else
  begin
    F10 := dep_005472A8;
    F20 := dep_005474C8;
    if B then
    begin
      F18 := dep_00547330;
      F28 := dep_00547530;
    end
    else
    begin
      F18 := dep_005472EC;
      F28 := dep_005474FC;
    end;
  end;
end;
end.
