unit GB007D06A4;
interface
uses GC007D06A4;
type
TC00849A4C = class(TObject)
  constructor dep_0084A3E8;
end;
TC007C3160 = class(TObject)
  constructor dep_007C3458(AOwner: TObject);
  procedure dep_007C7180(P: TObject);
end;
TC007D07F0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TC007C3160;
  constructor dep_007D2B88(AOwner: TObject);
end;
TC008375F8 = class(TObject)
  constructor dep_0083E30C(AOwner: TObject);
end;
TC00837834 = class(TObject)
  constructor dep_0083F0B0(AOwner: TObject);
end;
TM = class(TObject)
  function dep_004F0C24: TObject;
end;
TC004E9064 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TM;
  constructor dep_004F0DF4(AOwner: TObject);
end;
var
  { identifiers not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1).
    The unit's TXCollisionInterface (VMT 0x849A98) and TXTrackPoint (VMT 0x7D083C) instances, nil until
    the initialization creates them. }
  CollisionInterface: TC00849A4C = nil;
  TrackPointRoot: TC007D07F0 = nil;
  dep_009051E8: TC008375F8;
  dep_009051EC: TC00837834;
  dep_008FA5D4: TC007C3160;
  dep_008FA5E0: TC004E9064;
  dep_008FA5E4: TObject;
procedure sub_007D06A4;
implementation
constructor TC00849A4C.dep_0084A3E8; begin end;
constructor TC007C3160.dep_007C3458(AOwner: TObject); begin end;
procedure TC007C3160.dep_007C7180(P: TObject); begin end;
constructor TC007D07F0.dep_007D2B88(AOwner: TObject); begin end;
constructor TC008375F8.dep_0083E30C(AOwner: TObject); begin end;
constructor TC00837834.dep_0083F0B0(AOwner: TObject); begin end;
function TM.dep_004F0C24: TObject; begin Result := nil; end;
constructor TC004E9064.dep_004F0DF4(AOwner: TObject); begin end;
procedure sub_007D06A4;
begin end;
initialization
  if CollisionInterface = nil then CollisionInterface := TC00849A4C.dep_0084A3E8;
  if TrackPointRoot = nil then TrackPointRoot := TC007D07F0.dep_007D2B88(nil);
  if dep_009051E8 = nil then dep_009051E8 := TC008375F8.dep_0083E30C(nil);
  if dep_009051EC = nil then dep_009051EC := TC00837834.dep_0083F0B0(nil);
  if dep_008FA5D4 = nil then dep_008FA5D4 := TC007C3160.dep_007C3458(nil);
  TrackPointRoot.F8 := dep_008FA5D4;
  dep_008FA5D4.dep_007C7180(dep_008FA7E4);
  if dep_008FA5E0 = nil then
  begin
    dep_008FA5E0 := TC004E9064.dep_004F0DF4(nil);
    dep_008FA5E4 := dep_008FA5E0.F34.dep_004F0C24;
  end;
end.
