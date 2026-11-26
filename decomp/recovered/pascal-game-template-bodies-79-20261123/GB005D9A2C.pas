unit GB005D9A2C;
{$G+}
interface
uses GC005D9A2C;
type
TVec3 = record X, Y, Z: Single; end;
TGlTex = procedure(S, T: Single); stdcall;
PGlTex = ^TGlTex;
TG = class(TObject)
  procedure dep_0088F148(B: Byte);
  procedure dep_0088F0F0(B: Byte);
  procedure dep_0088F7BC;
end;
TP = record
  Pad0: array[0..$60-1] of Byte;
  F60: Byte;
  Pad1: array[0..$64-$61-1] of Byte;
  F64: TG;
  Pad2: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TW = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  function V6: Integer; virtual;
  function V7: Integer; virtual;
end;
TZ = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TW;
  function dep_004ED264: Boolean;
end;
TY = class(TObject)
  procedure dep_004EF810(var P: TP);
  function dep_004EF158: TZ;
  function dep_004EFAFC(var P: TP): Boolean;
end;
TI2 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TY;
end;
TCol = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004F0BE4(I: Integer): TI2;
end;
TBC = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TCol;
end;
T44 = class(TObject)
  procedure dep_00890D28(var V: TVec3);
end;
T50 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
end;
TIt = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: T44;
  Pad1: array[0..$50-$48-1] of Byte;
  F50: T50;
end;
TL14 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TIt;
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
end;
TA0 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TL14;
end;
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Byte;
  Pad1: array[0..$64-$3D-1] of Byte;
  F64: Boolean;
  Pad2: array[0..$A0-$65-1] of Byte;
  FA0: Single;
  FA4: TVec3;
  FB0: Boolean;
  Pad3: array[0..$B4-$B1-1] of Byte;
  FB4: Integer;
  FB8: Pointer;
  FBC: TBC;
  FC0: TA0;
  procedure dep_005D9E14;
  procedure dep_005D98CC(B: TBC);
  procedure sub_005D9A2C(var P: TP; X: Single);
end;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFE9C(V: Pointer); stdcall;
function dep_004A6D18(A, B: Integer): Integer;
function dep_0088D8F0: Integer;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
procedure TG.dep_0088F148(B: Byte); begin end;
procedure TG.dep_0088F0F0(B: Byte); begin end;
procedure TG.dep_0088F7BC; begin end;
procedure TW.V0; begin end;
procedure TW.V1; begin end;
procedure TW.V2; begin end;
procedure TW.V3; begin end;
procedure TW.V4; begin end;
procedure TW.V5; begin end;
function TW.V6: Integer; begin Result := 0; end;
function TW.V7: Integer; begin Result := 0; end;
function TZ.dep_004ED264: Boolean; begin Result := False; end;
procedure TY.dep_004EF810(var P: TP); begin end;
function TY.dep_004EF158: TZ; begin Result := nil; end;
function TY.dep_004EFAFC(var P: TP): Boolean; begin Result := False; end;
function TCol.dep_00425DDC: Integer; begin Result := 0; end;
function TCol.dep_004F0BE4(I: Integer): TI2; begin Result := nil; end;
procedure T44.dep_00890D28(var V: TVec3); begin end;
function TL14.dep_0089DF30(I: Integer): TIt; begin Result := nil; end;
procedure TL14.V0; begin end;
procedure TL14.V1; begin end;
procedure TL14.V2; begin end;
procedure TL14.V3; begin end;
procedure TL14.V4; begin end;
procedure TL14.V5; begin end;
procedure TL14.V6; begin end;
procedure TL14.V7; begin end;
procedure TL14.V8; begin end;
procedure TL14.V9; begin end;
procedure TL14.V10; begin end;
procedure TL14.V11; begin end;
procedure TL14.V12; begin end;
procedure TL14.V13; begin end;
procedure TL14.V14; begin end;
procedure TL14.V15; begin end;
procedure TL14.V16; begin end;
procedure TL14.V17; begin end;
procedure TL14.V18; begin end;
function TA0.dep_0089DF30(I: Integer): TL14; begin Result := nil; end;
procedure TX.dep_005D9E14; begin end;
procedure TX.dep_005D98CC(B: TBC); begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFE9C(V: Pointer); stdcall; begin end;
function dep_004A6D18(A, B: Integer): Integer; begin Result := 0; end;
function dep_0088D8F0: Integer; begin Result := 0; end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_005D9A2C(var P: TP; X: Single);
var S: Single; N, I: Integer; L: TL14; J: Integer;
  A, B, C, D, Q1, Q2, Q3, Q4: TVec3;
begin
  if (FB8 = nil) or (FBC = nil) then Exit;
  if P.F102 or (P.F60 = 2) or not F64 then begin
    dep_005D9E14;
    FB8 := nil;
    Exit;
  end;
  if FBC.F34.dep_00425DDC <> FC0.FC then begin
    dep_005D98CC(FBC);
    Exit;
  end;
  if (F3C and 4) <> 0 then P.F64.dep_0088F148(5);
  for I := 0 to FC0.FC - 1 do begin
    L := FC0.dep_0089DF30(I);
    if L.FC > 0 then begin
      FBC.F34.dep_004F0BE4(I).F18.dep_004EF810(P);
      N := dep_004A6D18(FBC.F34.dep_004F0BE4(I).F18.dep_004EF158.F24.V7,
        FBC.F34.dep_004F0BE4(I).F18.dep_004EF158.F24.V6);
      if FBC.F34.dep_004F0BE4(I).F18.dep_004EF158.dep_004ED264 and (Byte(dep_0088D8F0) > 0) then
        N := (dep_0088D8F0 and $7F) * 2 * N;
      if (FB4 > 0) and (N > 0) then
        N := dep_004A6D18(N div FB4, 1)
      else
        N := 1;
      repeat
        dep_004AFC6C(7);
        for J := 0 to L.FC - 1 do begin
          L.dep_0089DF30(J).F44.dep_00890D28(A);
          S := N * FA0;
          if FB0 then S := L.dep_0089DF30(J).F50.F1C * S;
          B := dep_004A368C(FA4, 0.5 * S);
          C := dep_004A368C(dep_004A3C30(FA4, Pi / 2), 0.5 * S);
          D := dep_004A368C(dep_004A3C30(FA4, -Pi / 2), 0.5 * S);
          Q1 := dep_004A2338(dep_004A2504(A, B), C);
          Q2 := dep_004A2338(dep_004A2338(A, B), C);
          Q3 := dep_004A2338(dep_004A2338(A, B), D);
          Q4 := dep_004A2338(dep_004A2504(A, B), D);
          dep_00902E08(0, 0);
          dep_004AFE9C(@Q1);
          dep_00902E08(0, 1);
          dep_004AFE9C(@Q2);
          dep_00902E08(1, 1);
          dep_004AFE9C(@Q3);
          dep_00902E08(1, 0);
          dep_004AFE9C(@Q4);
        end;
        dep_004AFCD4;
      until not FBC.F34.dep_004F0BE4(I).F18.dep_004EFAFC(P);
      L.V18;
    end;
  end;
  if (F3C and 4) <> 0 then P.F64.dep_0088F0F0(5);
  P.F64.dep_0088F7BC;
  FB8 := nil;
end;
end.
