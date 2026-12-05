unit GB00509758;
interface
type
TVec = array[0..2] of Single;
TItem = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19(var A, B: TVec); virtual;
end;
TList = class(TObject)
  Pad: array[4..$B] of Byte;
  FC: Integer;
  function dep_004FB2F0(I: Integer): TItem;
end;
TX = class(TObject)
  procedure W00; virtual;
  procedure W01; virtual;
  procedure W02; virtual;
  procedure W03; virtual;
  procedure W04; virtual;
  procedure W05; virtual;
  procedure W06; virtual;
  procedure W07; virtual;
  procedure W08; virtual;
  procedure W09; virtual;
  procedure W10; virtual;
  procedure W11; virtual;
  procedure W12; virtual;
  procedure W13; virtual;
  procedure W14; virtual;
  procedure W15; virtual;
  procedure W16; virtual;
  procedure W17; virtual;
  procedure W18; virtual;
  procedure W19; virtual;
  procedure W20; virtual;
  procedure W21; virtual;
  procedure W22; virtual;
  procedure W23; virtual;
  procedure W24; virtual;
  procedure W25; virtual;
  procedure W26; virtual;
  procedure W27; virtual;
  procedure W28; virtual;
  procedure W29; virtual;
  procedure W30; virtual;
  procedure W31; virtual;
  procedure W32; virtual;
  procedure W33; virtual;
  procedure W34; virtual;
  procedure W35; virtual;
  procedure W36; virtual;
  procedure W37; virtual;
  procedure W38; virtual;
  procedure W39; virtual;
  procedure W40; virtual;
  procedure W41; virtual;
  procedure W42; virtual;
  procedure W43; virtual;
  procedure W44; virtual;
  procedure W45; virtual;
  procedure W46; virtual;
  function W47: TList; virtual;
  procedure sub_00509758(var AMin, AMax: TVec);
end;
procedure dep_004A2188(var V: TVec; X, Y, Z: Single);
const
  { GLScene's extent seeds (GLMesh/GLVectorFileObjects GetExtents: names, type and values; 1e50 overflows Single
    to +/-Inf as natively). GLScene declares them local to GetExtents; declared at unit level here so that the
    compile publishes them; values, type and placement proved by the compile. }
  cBigValue: Single = 1e50;
  cSmallValue: Single = -1e50;
implementation
procedure TItem.V00; begin end; procedure TItem.V01; begin end; procedure TItem.V02; begin end; procedure TItem.V03; begin end;
procedure TItem.V04; begin end; procedure TItem.V05; begin end; procedure TItem.V06; begin end; procedure TItem.V07; begin end;
procedure TItem.V08; begin end; procedure TItem.V09; begin end; procedure TItem.V10; begin end; procedure TItem.V11; begin end;
procedure TItem.V12; begin end; procedure TItem.V13; begin end; procedure TItem.V14; begin end; procedure TItem.V15; begin end;
procedure TItem.V16; begin end; procedure TItem.V17; begin end; procedure TItem.V18; begin end;
procedure TItem.V19(var A, B: TVec); begin end;
function TList.dep_004FB2F0(I: Integer): TItem; begin Result := nil; end;
procedure TX.W00; begin end; procedure TX.W01; begin end; procedure TX.W02; begin end; procedure TX.W03; begin end;
procedure TX.W04; begin end; procedure TX.W05; begin end; procedure TX.W06; begin end; procedure TX.W07; begin end;
procedure TX.W08; begin end; procedure TX.W09; begin end; procedure TX.W10; begin end; procedure TX.W11; begin end;
procedure TX.W12; begin end; procedure TX.W13; begin end; procedure TX.W14; begin end; procedure TX.W15; begin end;
procedure TX.W16; begin end; procedure TX.W17; begin end; procedure TX.W18; begin end; procedure TX.W19; begin end;
procedure TX.W20; begin end; procedure TX.W21; begin end; procedure TX.W22; begin end; procedure TX.W23; begin end;
procedure TX.W24; begin end; procedure TX.W25; begin end; procedure TX.W26; begin end; procedure TX.W27; begin end;
procedure TX.W28; begin end; procedure TX.W29; begin end; procedure TX.W30; begin end; procedure TX.W31; begin end;
procedure TX.W32; begin end; procedure TX.W33; begin end; procedure TX.W34; begin end; procedure TX.W35; begin end;
procedure TX.W36; begin end; procedure TX.W37; begin end; procedure TX.W38; begin end; procedure TX.W39; begin end;
procedure TX.W40; begin end; procedure TX.W41; begin end; procedure TX.W42; begin end; procedure TX.W43; begin end;
procedure TX.W44; begin end; procedure TX.W45; begin end; procedure TX.W46; begin end;
function TX.W47: TList; begin Result := nil; end;
procedure dep_004A2188(var V: TVec; X, Y, Z: Single); begin end;
procedure TX.sub_00509758(var AMin, AMax: TVec);
var I, J: Integer; P, Q: TVec;
begin
  dep_004A2188(AMin, cBigValue, cBigValue, cBigValue);
  dep_004A2188(AMax, cSmallValue, cSmallValue, cSmallValue);
  for I := 0 to W47.FC - 1 do
  begin
    W47.dep_004FB2F0(I).V19(P, Q);
    for J := 0 to 2 do
    begin
      if P[J] < AMin[J] then AMin[J] := P[J];
      if Q[J] > AMax[J] then AMax[J] := Q[J];
    end;
  end;
end;
end.
