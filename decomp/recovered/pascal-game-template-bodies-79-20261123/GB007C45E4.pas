unit GB007C45E4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TEv = function(Sender: TObject; D: Single): Integer of object;
TE = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: TEv;
  F18: TEv;
end;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TR = class(TObject)
  F4: TL;
  Pad0: array[0..$14-$8-1] of Byte;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TP = class(TObject)
  F4: Integer;
  F8: TVec3;
  Pad0: array[0..$102-$14-1] of Byte;
  F102: Boolean;
end;
TV007C45E4 = class(TObject)
  Pad0: array[0..$180-$4-1] of Byte;
  F180: TR;
  F184: TE;
  function dep_004CA480: Pointer;
  function sub_007C45E4(P: TP): Integer;
end;
function dep_004A396C(const V: TVec3; W: Pointer): Single;
implementation
function dep_004A396C(const V: TVec3; W: Pointer): Single; begin Result := 0; end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TV007C45E4.dep_004CA480: Pointer; begin Result := nil; end;
function TV007C45E4.sub_007C45E4(P: TP): Integer;
var D: Single;
begin
  Result := -1;
  Result := Result; Result := Result; Result := Result;
  if (F180 = nil) and (F184 = nil) then Exit;
  D := dep_004A396C(P.F8, dep_004CA480);
  if P.F102 then
  begin
    if (F180 <> nil) and (D >= F180.F20) then
    begin
      if D < F180.F24 then F180.F4.dep_0089DD90(Self);
    end
    else if F184 <> nil then
      Result := F184.F18(Self, D);
  end
  else
  begin
    if (F180 <> nil) and (D >= F180.F14) then
    begin
      if D < F180.F1C then F180.F4.dep_0089DD90(Self);
    end
    else if F184 <> nil then
      Result := F184.F10(Self, D);
  end;
end;
end.
