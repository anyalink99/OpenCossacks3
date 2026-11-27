unit GB0061E1B8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TP = class
  function dep_00896BAC(const N, D: string): string;
  function dep_00896B1C(const N: string; D: Single): Single;
  function dep_00896A8C(const N: string; D: Integer): Integer;
  function dep_008974F4(const N: string; const D: TVec3; K: Integer): TVec3;
end;
TC007C3160 = class
  Pad0: array[0..$174-5] of Byte;
  F174: Integer;
  function dep_007C7E58: string;
  function dep_007C7D48: string;
end;
TH = class function dep_00828528(K: Integer): TObject; end;
TJ = class function dep_0078F998(const A, B: string): TObject; end;
TG = class
  Pad0: array[0..$60-5] of Byte;
  F60: TJ;
  function dep_00710238: TH;
end;
TX0061E1B8 = class
  Pad0: array[0..3] of Byte; F8: string; FC: Single; F10: TVec3; F1C: TVec3; F28: Single; F2C: Single; F30: Byte;
  Pad1: array[0..2] of Byte; F34: TVec3; F40: TVec3; F4C: TObject; F50: string; F54: TC007C3160; F58: Single;
  procedure U0; virtual; abstract;
  procedure U1; virtual; abstract;
  procedure U2; virtual; abstract;
  procedure SetName(const S: string); virtual; abstract;
  function dep_004CC5C8: TObject;
  function sub_0061E1B8(P1: TP): Boolean;
end;
function dep_004A64E4(X: Single): Single;
function dep_00895358(const A: array of string; const S: string; D: Integer): Byte;
var dep_008FC414: ^TG;
  dep_008FA310: array[0..4] of string;
implementation
function dep_004A64E4(X: Single): Single; begin Result := 0 end;
function dep_00895358(const A: array of string; const S: string; D: Integer): Byte; begin Result := 0 end;
function TP.dep_00896BAC(const N, D: string): string; begin end;
function TP.dep_00896B1C(const N: string; D: Single): Single; begin Result := 0 end;
function TP.dep_00896A8C(const N: string; D: Integer): Integer; begin Result := 0 end;
function TP.dep_008974F4(const N: string; const D: TVec3; K: Integer): TVec3; begin end;
function TC007C3160.dep_007C7E58: string; begin end;
function TC007C3160.dep_007C7D48: string; begin end;
function TH.dep_00828528(K: Integer): TObject; begin Result := nil end;
function TJ.dep_0078F998(const A, B: string): TObject; begin Result := nil end;
function TG.dep_00710238: TH; begin Result := nil end;
function TX0061E1B8.dep_004CC5C8: TObject; begin Result := nil end;
function TX0061E1B8.sub_0061E1B8(P1: TP): Boolean;
var S1, S2: string; K: Integer;
begin
  Result := False;
  if P1 = nil then Exit;
  SetName(P1.dep_00896BAC('Name', F8));
  FC := P1.dep_00896B1C('Speed', FC);
  F10 := P1.dep_008974F4('UpVector', F10, 3);
  F1C := P1.dep_008974F4('DirVector', F1C, 3);
  F28 := dep_004A64E4(P1.dep_00896B1C('LeftAngle', F28));
  F2C := dep_004A64E4(P1.dep_00896B1C('RightAngle', F2C));
  F34 := P1.dep_008974F4('TargetDir', F34, 3);
  F40 := P1.dep_008974F4('TargetPos', F40, 3);
  F30 := dep_00895358(dep_008FA310, P1.dep_00896BAC('Mode', dep_008FA310[F30]), 0);
  if (F4C <> nil) and (F4C is TC007C3160) then begin
    K := TC007C3160(F4C).F174;
    S1 := TC007C3160(F4C).dep_007C7E58;
    S2 := TC007C3160(F4C).dep_007C7D48;
  end else begin
    K := 0;
    S1 := '';
    S2 := '';
  end;
  K := P1.dep_00896A8C('TargetObjUID', K);
  S1 := P1.dep_00896BAC('TargetObjPlayerName', S1);
  S2 := P1.dep_00896BAC('TargetObjCustomName', S2);
  if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then begin
    if K > 0 then F4C := dep_008FC414^.dep_00710238.dep_00828528(K)
    else if S2 <> '' then F4C := dep_008FC414^.F60.dep_0078F998(S1, S2)
    else F4C := nil;
  end else F4C := nil;
  F50 := P1.dep_00896BAC('ReachedEvent', F50);
  if (F54 <> nil) and (F54 is TC007C3160) then begin
    K := F54.F174;
    S1 := F54.dep_007C7E58;
    S2 := F54.dep_007C7D48;
  end else begin
    K := 0;
    S1 := '';
    S2 := '';
  end;
  K := P1.dep_00896A8C('ReachedObjectUID', K);
  S1 := P1.dep_00896BAC('ReachedObjectPlayerName', S1);
  S2 := P1.dep_00896BAC('ReachedObjectCustomName', S2);
  if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then begin
    if K > 0 then F54 := TC007C3160(dep_008FC414^.dep_00710238.dep_00828528(K))
    else if S2 <> '' then F54 := TC007C3160(dep_008FC414^.F60.dep_0078F998(S1, S2))
    else F54 := nil;
  end else F54 := nil;
  F58 := P1.dep_00896B1C('ReachedEpsilon', 0);
  Result := True;
end;
end.
