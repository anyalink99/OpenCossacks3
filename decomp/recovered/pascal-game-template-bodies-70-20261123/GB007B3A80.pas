unit GB007B3A80;
{$G+}
interface
uses GC007B3A80;
type
TW1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  Pad1: array[0..3] of Byte;
  F24: Single;
end;
TW2 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW1;
end;
TA2 = array[0..100000] of TW2;
PA2 = ^TA2;
TW3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PA2;
end;
TV007B3A80 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW3;
  Pad1: array[0..51] of Byte;
  F48: TVec;
  F54: TVec;
  Pad2: array[0..15] of Byte;
  F70: TVec;
  Pad3: array[0..147] of Byte;
  F110: TPair;
  function dep_007B1F4C: Integer;
  procedure sub_007B3A80;
end;
procedure dep_007CC1B8(P0: TObject; var P1);
procedure dep_004A35D4(var P0: TVec; P1: Single);
function dep_0050FD4C(var P0: TVec; const P1: TVec): Boolean;
procedure dep_004A328C(var P0: TVec);
implementation
function TV007B3A80.dep_007B1F4C: Integer;
begin Result := 0; end;
procedure dep_007CC1B8(P0: TObject; var P1);
begin end;
procedure dep_004A35D4(var P0: TVec; P1: Single);
begin end;
function dep_0050FD4C(var P0: TVec; const P1: TVec): Boolean;
begin Result := False; end;
procedure dep_004A328C(var P0: TVec);
begin end;
procedure TV007B3A80.sub_007B3A80;
var I: Integer; XY: record X, Y: Single; end; Z: Single;
begin
  if dep_007B1F4C <= 0 then Exit;
  F48 := dep_008F4A98;
  F54 := dep_008F4A98;
  for I := 0 to dep_007B1F4C - 1 do begin
    F48.X := F48.X + F10.F8[I].F44.F1C;
    F48.Z := F48.Z + F10.F8[I].F44.F24;
    dep_007CC1B8(F10.F8[I], XY);
    F54.X := F54.X + XY.X;
    F54.Z := F54.Z + Z;
  end;
  dep_004A35D4(F48, 1 / dep_007B1F4C);
  if dep_0050FD4C(F54, dep_008F4A98) then
    F54 := F70
  else
    dep_004A328C(F54);
  F110 := dep_008FA508.FE0;
end;
end.
