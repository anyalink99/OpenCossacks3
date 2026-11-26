unit GB007A0EA8;
//va=7A0EA8
//size=405
//sym=TX.sub_007A0EA8
//keep=@TX.sub_007A0EA8
interface
type
TVec = record X, Y, Z: Single; end;
PVec = ^TVec;
TVO = TVec;
TQ = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Single;
end;
TOb = class(TObject)
  Pad: array[0..$14-5] of Byte;
  F14: TQ;
  Pad1: array[0..$48-$18-1] of Byte;
  F48: TVec;
  Pad2: array[0..$E4-$54-1] of Byte;
  FE4, FE8, FEC, FF0, FF4, FF8, FFC, F100: Single;
  F104: Boolean;
  Pad3: array[0..$150-$105-1] of Byte;
  F150: Boolean;
  Pad4: array[0..$1A0-$151-1] of Byte;
  F1A0: Boolean;
  function dep_007B1F4C: Integer;
  procedure dep_00791DE8;
end;
TL = class(TObject)
  F4: Integer;
  F8: Boolean;
  Pad: array[0..$14-9-1] of Byte;
  F14: Boolean;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure vm10(I: Integer); virtual; abstract;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TOb;
end;
TX = class(TObject)
  Pad: array[0..$28-5] of Byte;
  F28: TVec;
  F34: TL;
  procedure sub_007A0EA8(L: TL);
end;
var dep_008FC358: PVec;
function dep_00510528(const A, B: TVec): TVO;
function dep_004A3528(const A: TVec; const B: TVO): Single;
function dep_004A67B8(A: Single): Single;
function dep_004A2A60(const A: TVec; B: PVec): TVec;
function dep_004A6520(A: Single): Single;
procedure dep_004A3C30(const A: TVO; var B: TVec; C: Single);
implementation
function TOb.dep_007B1F4C: Integer; begin Result := 0; end;
procedure TOb.dep_00791DE8; begin end;
function TL.dep_0079AF6C: Integer; begin Result := 0; end;
function TL.dep_0079AF38(I: Integer): TOb; begin Result := nil; end;
function dep_00510528(const A, B: TVec): TVO; begin end;
function dep_004A3528(const A: TVec; const B: TVO): Single; begin Result := 0; end;
function dep_004A67B8(A: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A: TVec; B: PVec): TVec; begin end;
function dep_004A6520(A: Single): Single; begin Result := 0; end;
procedure dep_004A3C30(const A: TVO; var B: TVec; C: Single); begin end;
procedure TX.sub_007A0EA8(L: TL);
var V, W: TVec; I: Integer; O: TOb;
begin
  for I := 0 to L.dep_0079AF6C - 1 do begin
    L.dep_0079AF38(I).F150 := True;
    L.dep_0079AF38(I).F104 := L.F14;
    L.dep_0079AF38(I).F1A0 := False;
  end;
  F34 := L;
  F34.F8 := False;
  if L.dep_0079AF6C <> 0 then begin
    for I := F34.dep_0079AF6C - 1 downto 0 do begin
      O := F34.dep_0079AF38(I);
      O := O; O := O; O := O; O := O; O := O; O := O;
      if O.dep_007B1F4C <= 0 then
        F34.vm10(I)
      else begin
        O.dep_00791DE8;
        O.FE4 := O.F14.F10;
        O.FE8 := F28.X;
        O.FEC := F28.Y;
        O.FF0 := F28.Z;
        V := dep_00510528(F28, O.F48);
        O.FF4 := dep_004A67B8(dep_004A3528(dep_008FC358^, V));
        W := dep_004A2A60(V, @dep_008FC358^);
        if W.Y >= 0 then O.FF4 := 2 * Pi - O.FF4;
        O.FF4 := dep_004A6520(O.FF4);
        dep_004A3C30(V, W, 1.5707964);
        O.FF8 := W.X;
        O.FFC := W.Y;
        O.F100 := W.Z;
        O.F104 := L.F14;
      end;
    end;
    F34.F8 := True;
  end;
end;
end.
