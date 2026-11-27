unit GB00560F80;
interface
type
TVec3 = array[0..2] of Single;
TBox = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec3;
  F24: TVec3;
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
  procedure V20; virtual;
end;
TList8 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004FB2F0(I: Integer): TObject;
end;
T60 = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: TList8;
  function dep_004FB73C(I: Integer): TBox;
end;
TX = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: T60;
  Pad1: array[0..$68-$64-1] of Byte;
  F68: Integer;
  procedure sub_00560F80(A: Integer; var V1: TVec3; var V2: TVec3);
end;
TC004F6480 = class(TObject)
  procedure dep_00505D98(K: Integer; var V1: TVec3; var V2: TVec3);
end;
TC004F6368 = class(TX) end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
procedure dep_004A21B4(var V: TVec3; const S: TVec3);
implementation
procedure TBox.V0; begin end;
procedure TBox.V1; begin end;
procedure TBox.V2; begin end;
procedure TBox.V3; begin end;
procedure TBox.V4; begin end;
procedure TBox.V5; begin end;
procedure TBox.V6; begin end;
procedure TBox.V7; begin end;
procedure TBox.V8; begin end;
procedure TBox.V9; begin end;
procedure TBox.V10; begin end;
procedure TBox.V11; begin end;
procedure TBox.V12; begin end;
procedure TBox.V13; begin end;
procedure TBox.V14; begin end;
procedure TBox.V15; begin end;
procedure TBox.V16; begin end;
procedure TBox.V17; begin end;
procedure TBox.V18; begin end;
procedure TBox.V19; begin end;
procedure TBox.V20; begin end;
function TList8.dep_004FB2F0(I: Integer): TObject; begin Result := nil; end;
function T60.dep_004FB73C(I: Integer): TBox; begin Result := nil; end;
procedure TC004F6480.dep_00505D98(K: Integer; var V1: TVec3; var V2: TVec3); begin end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure dep_004A21B4(var V: TVec3; const S: TVec3); begin end;
procedure TX.sub_00560F80(A: Integer; var V1: TVec3; var V2: TVec3);
var K: Integer; W: TC004F6368; B: TBox;
begin
  dep_004A2188(V1, 3.4E38, 3.4E38, 3.4E38);
  dep_004A2188(V2, 1.5E-45, 1.5E-45, 1.5E-45);
  if F60.F8.FC = 0 then
  begin
    dep_004A2188(V1, -0.5, -0.5, -0.5);
    dep_004A2188(V2, 0.5, 0.5, 0.5);
  end
  else
  begin
    K := A div F68;
    if F60.F8.dep_004FB2F0(0) is TC004F6480 then
      with TC004F6480(F60.F8.dep_004FB2F0(0)) do dep_00505D98(K, V1, V2)
    else if F60.F8.dep_004FB2F0(0) is TC004F6368 then
    begin
      W := TC004F6368(F60.F8.dep_004FB2F0(0));
      W.F60.dep_004FB73C(K).V20;
      dep_004A21B4(V1, W.F60.dep_004FB73C(K).F18);
      dep_004A21B4(V2, W.F60.dep_004FB73C(K).F24);
    end
    else
    begin
      B := TBox(F60.F8.dep_004FB2F0(0));
      B.V20;
      dep_004A21B4(V1, B.F18);
      dep_004A21B4(V2, B.F24);
    end;
  end;
end;
end.
