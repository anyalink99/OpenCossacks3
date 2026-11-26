unit GB0073FD54;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
T130 = class(TObject) Pad0: array[0..$8-$4-1] of Byte; F8: Boolean;
  function dep_0079B1E0(X: Single): Single; function dep_0079B24C(X: Single): Single; procedure dep_0079B074; function dep_0079AF6C: Integer; end;
TE = class(TObject) Pad0: array[0..$10-$4-1] of Byte; F10: TVec3; Pad1: array[0..$28-$1C-1] of Byte; F28: TVec3; Pad2: array[0..$54-$34-1] of Byte; F54: Integer; Pad3: array[0..$74-$58-1] of Byte; F74: Boolean;
  procedure V0; virtual; abstract; procedure V1(C: T130); virtual; abstract;
  procedure dep_007A1BB0(C: T130; B: Boolean); end;
TC007918A4 = class(TE) end;
TF = class(TObject) Pad0: array[0..$20-$4-1] of Byte; F20: TVec3; F2C: TVec3; Pad1: array[0..$48-$38-1] of Byte; F48: Boolean; Pad2: array[0..$4C-$49-1] of Byte; F4C: Single;
  procedure V0; virtual; abstract; procedure V1(C: T130); virtual; abstract;
  procedure dep_0079ABC8(E: TE); end;
TH = class(TObject) Pad0: array[0..$48-$4-1] of Byte; F48: TF; end;
TG = class(TObject) Pad0: array[0..$F7-$4-1] of Byte; FF7: Boolean; procedure dep_00795E18(C: T130); end;
TOb = class(TObject) function dep_004CA428: TVec4; end;
T4 = class(TObject) Pad0: array[0..$C4-$4-1] of Byte; FC4: Single; FC8: Single; FCC: Single; function dep_00710280: TOb; end;
TX = class(TObject) F4: T4; Pad0: array[0..$BC-$8-1] of Byte; FBC: TVec3; FC8: TVec3; Pad1: array[0..$108-$D4-1] of Byte; F108: Pointer; Pad2: array[0..$120-$10C-1] of Byte; F120: TE; Pad3: array[0..$130-$124-1] of Byte; F130: T130; F134: Boolean; Pad4: array[0..$138-$135-1] of Byte; F138: TVec3; F144: TVec3; F150: Single; F154: TVec3; F160: Boolean; Pad5: array[0..$164-$161-1] of Byte; F164: TVec3; F170: TVec3; F17C: Single; F180: TVec3; F18C: Pointer;
  function dep_007415A0(B: Byte): Boolean; function dep_00742094: Byte; procedure dep_00742890(B: Boolean); function dep_00742A48: Boolean;
  function dep_0073FA38(A: Pointer; const V: TVec3; var P: TVec3; var S: Single; var Q: TVec3): Boolean;
  function dep_00740868: TH; function dep_00742070: TG; procedure dep_0073FC60(C: T130); procedure dep_007422B8(B: Byte);
  procedure sub_0073FD54;
end;
function dep_004A215C(const V: TVec4): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A3308(const A: TVec3): TVec3;
function dep_0050E688(const A, B, C: TVec3): TVec3;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
implementation
function dep_004A215C(const V: TVec4): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A3308(const A: TVec3): TVec3; begin end;
function dep_0050E688(const A, B, C: TVec3): TVec3; begin end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
function T130.dep_0079B1E0(X: Single): Single; begin Result := 0; end;
function T130.dep_0079B24C(X: Single): Single; begin Result := 0; end;
procedure T130.dep_0079B074; begin end;
function T130.dep_0079AF6C: Integer; begin Result := 0; end;
procedure TE.dep_007A1BB0(C: T130; B: Boolean); begin end;
procedure TF.dep_0079ABC8(E: TE); begin end;
procedure TG.dep_00795E18(C: T130); begin end;
function TOb.dep_004CA428: TVec4; begin end;
function T4.dep_00710280: TOb; begin Result := nil; end;
function TX.dep_007415A0(B: Byte): Boolean; begin Result := False; end;
function TX.dep_00742094: Byte; begin Result := 0; end;
procedure TX.dep_00742890(B: Boolean); begin end;
function TX.dep_00742A48: Boolean; begin Result := False; end;
function TX.dep_0073FA38(A: Pointer; const V: TVec3; var P: TVec3; var S: Single; var Q: TVec3): Boolean; begin Result := False; end;
function TX.dep_00740868: TH; begin Result := nil; end;
function TX.dep_00742070: TG; begin Result := nil; end;
procedure TX.dep_0073FC60(C: T130); begin end;
procedure TX.dep_007422B8(B: Byte); begin end;
procedure TX.sub_0073FD54;
var B: Boolean; L0: Single; L4, L10, L1C: TVec3;
begin
  if not dep_007415A0(2) then Exit;
  if F108 = nil then Exit;
  B := False;
  if F120 is TC007918A4 then begin
    if dep_00742094 = 2 then begin
      B := True;
      with F120 do begin
        F28 := Self.FBC;
        F10 := dep_004A2504(Self.FC8, Self.FBC);
        dep_007A1BB0(Self.F130, F74);
        if F74 then Self.FBC := F28;
        if F54 = 0 then Self.dep_00742890(True);
      end;
    end;
  end else begin
    B := True;
    if not dep_00742A48 then begin
      if F120 = nil then Exit;
      FBC.X := F130.dep_0079B1E0(FBC.X);
      FBC.Z := F130.dep_0079B24C(FBC.Z);
      dep_004A2188(F138, F4.FC4, F4.FCC, -F4.FC8);
      F150 := 0;
      if dep_0073FA38(F18C, dep_004A215C(F4.dep_00710280.dep_004CA428), F138, F150, F154) then begin
        if F160 then begin
          L10 := dep_004A2338(F164, dep_004A368C(F180, F17C));
          L1C := dep_004A2338(F170, dep_004A368C(F180, F17C));
          F120.F28 := dep_0050E688(F154, L10, dep_004A3308(dep_004A2504(L1C, L10)));
        end else F120.F28 := F154;
      end else begin
        if F160 then begin
          L10 := dep_004A2338(F164, dep_004A368C(F180, F17C));
          L1C := dep_004A2338(F170, dep_004A368C(F180, F17C));
          F120.F28 := dep_0050E688(FBC, L10, dep_004A3308(dep_004A2504(L1C, L10)));
        end else F120.F28 := FBC;
      end;
      if F160 then begin
        dep_00740868.F48.dep_0079ABC8(F120);
        dep_00740868.F48.F48 := F160;
        dep_00740868.F48.F20 := F164;
        dep_00740868.F48.F2C := F170;
        dep_00740868.F48.F4C := F150;
        dep_00740868.F48.V1(F130);
      end else F120.V1(F130);
      F130.dep_0079B074;
      dep_00742070.FF7 := F134;
    end else begin
      FBC.X := F130.dep_0079B1E0(FBC.X);
      FBC.Z := F130.dep_0079B24C(FBC.Z);
      FC8.X := F130.dep_0079B1E0(FC8.X);
      FC8.Z := F130.dep_0079B24C(FC8.Z);
      dep_004A2188(F144, F4.FC4, F4.FCC, -F4.FC8);
      F150 := 0;
      if dep_0073FA38(F18C, dep_004A215C(F4.dep_00710280.dep_004CA428), F138, F150, F154) then begin
        if F160 then begin
          L10 := dep_004A2338(F164, dep_004A368C(F180, F17C));
          L1C := dep_004A2338(F170, dep_004A368C(F180, F17C));
          dep_00740868.F48.F20 := dep_0050E688(F154, L10, dep_004A3308(dep_004A2504(L1C, L10)));
        end else dep_00740868.F48.F20 := F154;
      end else begin
        if F160 then begin
          L10 := dep_004A2338(F164, dep_004A368C(F180, F17C));
          L1C := dep_004A2338(F170, dep_004A368C(F180, F17C));
          dep_00740868.F48.F20 := dep_0050E688(FBC, L10, dep_004A3308(dep_004A2504(L1C, L10)));
        end else dep_00740868.F48.F20 := FBC;
      end;
      if dep_0073FA38(F18C, dep_004A215C(F4.dep_00710280.dep_004CA428), F144, L0, L4) then begin
        if F160 then begin
          L10 := dep_004A2338(F164, dep_004A368C(F180, F17C));
          L1C := dep_004A2338(F170, dep_004A368C(F180, F17C));
          dep_00740868.F48.F2C := dep_0050E688(L4, L10, dep_004A3308(dep_004A2504(L1C, L10)));
        end else dep_00740868.F48.F2C := L4;
      end else begin
        if F160 then begin
          L10 := dep_004A2338(F164, dep_004A368C(F180, F17C));
          L1C := dep_004A2338(F170, dep_004A368C(F180, F17C));
          dep_00740868.F48.F2C := dep_0050E688(FC8, L10, dep_004A3308(dep_004A2504(L1C, L10)));
        end else dep_00740868.F48.F2C := FC8;
      end;
      dep_00740868.F48.dep_0079ABC8(F120);
      dep_00740868.F48.F48 := F160;
      dep_00740868.F48.F4C := F150;
      dep_00740868.F48.V1(F130);
      F130.dep_0079B074;
      dep_00742070.FF7 := False;
    end;
    dep_0073FC60(F130);
  end;
  if B then dep_00742070.dep_00795E18(F130);
  if not F130.F8 and (F130.dep_0079AF6C = 0) then dep_007422B8(3);
end;

end.
