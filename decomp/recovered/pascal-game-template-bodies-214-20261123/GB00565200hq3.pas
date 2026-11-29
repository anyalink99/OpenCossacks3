unit GB00565200hq3;
interface
type
TVec3 = record X, Y, Z: Single; end;
TM = class(TObject)
  procedure dep_004AA0B4(const V: TVec3);
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TM;
end;
TOb = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004FB2F0(K: Integer): TE;
end;
TG = class(TObject)
  function dep_00562434: Integer;
end;
TL = class(TObject)
  function dep_0089DF30(I: Integer): TG;
end;
TC = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TS = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC;
  Pad1: array[0..$158-$CC-1] of Byte;
  F158: TL;
  function dep_0056554C: Integer;
  function dep_005657B0(I, J: Integer): TOb;
  procedure sub_00565200;
end;
procedure dep_004A22F4(var R: TVec3; X, Y, Z: Single);
implementation
procedure TM.dep_004AA0B4(const V: TVec3); begin end;
function TOb.dep_004FB2F0(K: Integer): TE; begin Result := nil; end;
function TG.dep_00562434: Integer; begin Result := 0; end;
function TL.dep_0089DF30(I: Integer): TG; begin Result := nil; end;
function TS.dep_0056554C: Integer; begin Result := 0; end;
function TS.dep_005657B0(I, J: Integer): TOb; begin Result := nil; end;
procedure dep_004A22F4(var R: TVec3; X, Y, Z: Single); begin end;
procedure TS.sub_00565200;
var
  I, J, K: Integer;
  V: TVec3;
  O: TOb;

begin

  if (FC8.F1C <> 1) or (FC8.F20 <> 1) or (FC8.F24 <> 1) then
  begin
    dep_004A22F4(V, FC8.F1C, FC8.F20, FC8.F24);
    for I := 0 to dep_0056554C - 1 do
      for J := 0 to F158.dep_0089DF30(I).dep_00562434 - 1 do
      begin
        O := dep_005657B0(I, J);
        if O <> nil then
          for K := 0 to O.FC - 1 do
            O.dep_004FB2F0(K).FC.dep_004AA0B4(V);
      end;
  end;
end;
end.

