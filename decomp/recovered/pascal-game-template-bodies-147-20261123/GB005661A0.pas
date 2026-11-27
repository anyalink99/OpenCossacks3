unit GB005661A0;
{$G+}
interface
uses GC005661A0;
type
TVec3Arr = array[0..1000000] of TVec3;
PVec3Arr = ^TVec3Arr;
TVec4Arr = array[0..1000000] of TVec4;
PVec4Arr = ^TVec4Arr;
TIntArr = array[0..1000000] of Integer;
PIntArr = ^TIntArr;
TMatArr = array[0..100000] of TMatrix;
PMatArr = ^TMatArr;
TBuf = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PVec3Arr;
  procedure dep_004A95B4(N: Integer);
end;
TIdx = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PIntArr;
end;
TRend = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18, F1C, F20, F24: TBuf;
  F28: Integer;
end;
TGRec = record
  F0: TRend;
end;
TP2 = class(TObject)
  Pad0: array[0..$102-5] of Byte;
  F102: Byte;
end;
TSub = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TIdx;
  F20: Integer;
  F24: TBuf;
  function V0: Integer; virtual;
  function V1: Integer; virtual;
  function V2: Integer; virtual;
  function V3: Integer; virtual;
  function V4: Integer; virtual;
  function V5: Integer; virtual;
  function V6: Integer; virtual;
  function V7: Integer; virtual;
  function V8: Integer; virtual;
  function V9: Integer; virtual;
  function V10: Integer; virtual;
  function V11: Integer; virtual;
  function V12: Integer; virtual;
  function V13: Integer; virtual;
  function V14: Integer; virtual;
  function V15: Integer; virtual;
  function V16: Integer; virtual;
  function V17: Integer; virtual;
  function V18: Integer; virtual;
  function V19: Integer; virtual;
end;
PSub = ^TSub;
TSubList = class(TObject)
  F4: Integer;
  F8: PSub;
  function dep_00509074(I: Integer): TSub;
end;
TLod = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC, F10: TBuf;
end;
TLodList = class(TObject)
  F4, F8, FC: Integer;
  function dep_004FB73C(I: Integer): TLod;
end;
TObj = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC, F10: TBuf;
  Pad1: array[0..$3C-$14-1] of Byte;
  F3C: TBuf;
  F40: TSubList;
  Pad2: array[0..$60-$44-1] of Byte;
  F60: TLodList;
  procedure dep_004FC3E0(K, Q: Integer; S: Single; const M: TMatrix; D18, D1C, D20: PVec3Arr; var Cnt: Integer; P: TP2);
  procedure dep_00505458(Q: Integer; const M: TMatrix; D18, D1C, D20: PVec3Arr; var Cnt: Integer; P: TP2);
  procedure dep_004FC468(K, T, Q, R: Integer; F, S: Single; const M: TMatrix; D18, D1C, D20: PVec3Arr; var Cnt: Integer; P: TP2);
  procedure dep_00505828(Q, R: Integer; F: Single; const M: TMatrix; D18, D1C, D20: PVec3Arr; var Cnt: Integer; P: TP2);
end;
PObj = ^TObj;
TMeshV = class(TObject)
  F4: Integer;
  F8: PObj;
  Pad0: array[0..$20-$C-1] of Byte;
  F20: Integer;
end;
TState = class(TObject)
  Pad0: array[0..$85-5] of Byte;
  F85: Byte;
end;
TMatSrc = class(TObject)
  function dep_004F7CC8: PMatArr;
end;
TV = class(TObject)
  Pad0: array[0..$E4-5] of Byte;
  FE4, FE8: Integer;
  FEC: Byte;
  FF0: Integer;
  FF4: Single;
  Pad1: array[0..$104-$F8-1] of Byte;
  F104: Byte;
  Pad2: array[0..$124-$105-1] of Byte;
  F124, F128, F12C: Integer;
  Pad3: array[0..$144-$130-1] of Byte;
  F144: TMatSrc;
  F148: Boolean;
  Pad4: array[0..$14C-$149-1] of Byte;
  F14C: Integer;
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
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure V42; virtual;
  procedure V43; virtual;
  procedure V44; virtual;
  procedure V45; virtual;
  procedure V46; virtual;
  function V47: TMeshV; virtual;
  procedure dep_00566E78(P: TP2);
  function dep_00565734: TState;
  function dep_00551BD8: Integer;
  function dep_00551BA0: Integer;
  function dep_00552E8C(A, B: Integer; S: Single): TMatrix;
  procedure M(P: TP2; var MM: TMatrix);
end;
var dep_008F6328: TRend;
function dep_004A6E64(X, A, B: Single): Single;
function dep_004A2C34(const A, B: TMatrix; S: Single): TMatrix;
function dep_004A405C(const A, B: TMatrix): TMatrix;
procedure dep_004A4964(var D: TVec3; const S: TVec3; const M: TMatrix);
procedure dep_004A4A04(var D: TVec3; const S: TVec3; const M: TMatrix);
implementation
function TSub.V0: Integer; begin Result := 0; end;
function TSub.V1: Integer; begin Result := 0; end;
function TSub.V2: Integer; begin Result := 0; end;
function TSub.V3: Integer; begin Result := 0; end;
function TSub.V4: Integer; begin Result := 0; end;
function TSub.V5: Integer; begin Result := 0; end;
function TSub.V6: Integer; begin Result := 0; end;
function TSub.V7: Integer; begin Result := 0; end;
function TSub.V8: Integer; begin Result := 0; end;
function TSub.V9: Integer; begin Result := 0; end;
function TSub.V10: Integer; begin Result := 0; end;
function TSub.V11: Integer; begin Result := 0; end;
function TSub.V12: Integer; begin Result := 0; end;
function TSub.V13: Integer; begin Result := 0; end;
function TSub.V14: Integer; begin Result := 0; end;
function TSub.V15: Integer; begin Result := 0; end;
function TSub.V16: Integer; begin Result := 0; end;
function TSub.V17: Integer; begin Result := 0; end;
function TSub.V18: Integer; begin Result := 0; end;
function TSub.V19: Integer; begin Result := 0; end;
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V16; begin end;
procedure TV.V17; begin end;
procedure TV.V18; begin end;
procedure TV.V19; begin end;
procedure TV.V20; begin end;
procedure TV.V21; begin end;
procedure TV.V22; begin end;
procedure TV.V23; begin end;
procedure TV.V24; begin end;
procedure TV.V25; begin end;
procedure TV.V26; begin end;
procedure TV.V27; begin end;
procedure TV.V28; begin end;
procedure TV.V29; begin end;
procedure TV.V30; begin end;
procedure TV.V31; begin end;
procedure TV.V32; begin end;
procedure TV.V33; begin end;
procedure TV.V34; begin end;
procedure TV.V35; begin end;
procedure TV.V36; begin end;
procedure TV.V37; begin end;
procedure TV.V38; begin end;
procedure TV.V39; begin end;
procedure TV.V40; begin end;
procedure TV.V41; begin end;
procedure TV.V42; begin end;
procedure TV.V43; begin end;
procedure TV.V44; begin end;
procedure TV.V45; begin end;
procedure TV.V46; begin end;
function TV.V47: TMeshV; begin Result := nil; end;
procedure TBuf.dep_004A95B4(N: Integer); begin end;
function TSubList.dep_00509074(I: Integer): TSub; begin Result := nil; end;
function TLodList.dep_004FB73C(I: Integer): TLod; begin Result := nil; end;
procedure TObj.dep_004FC3E0(K, Q: Integer; S: Single; const M: TMatrix; D18, D1C, D20: PVec3Arr; var Cnt: Integer; P: TP2); begin end;
procedure TObj.dep_00505458(Q: Integer; const M: TMatrix; D18, D1C, D20: PVec3Arr; var Cnt: Integer; P: TP2); begin end;
procedure TObj.dep_004FC468(K, T, Q, R: Integer; F, S: Single; const M: TMatrix; D18, D1C, D20: PVec3Arr; var Cnt: Integer; P: TP2); begin end;
procedure TObj.dep_00505828(Q, R: Integer; F: Single; const M: TMatrix; D18, D1C, D20: PVec3Arr; var Cnt: Integer; P: TP2); begin end;
function TMatSrc.dep_004F7CC8: PMatArr; begin Result := nil; end;
procedure TV.dep_00566E78(P: TP2); begin end;
function TV.dep_00565734: TState; begin Result := nil; end;
function TV.dep_00551BD8: Integer; begin Result := 0; end;
function TV.dep_00551BA0: Integer; begin Result := 0; end;
function TV.dep_00552E8C(A, B: Integer; S: Single): TMatrix; begin end;
function dep_004A6E64(X, A, B: Single): Single; begin Result := 0; end;
function dep_004A2C34(const A, B: TMatrix; S: Single): TMatrix; begin end;
function dep_004A405C(const A, B: TMatrix): TMatrix; begin end;
procedure dep_004A4964(var D: TVec3; const S: TVec3; const M: TMatrix); begin end;
procedure dep_004A4A04(var D: TVec3; const S: TVec3; const M: TMatrix); begin end;
procedure TV.M(P: TP2; var MM: TMatrix);
var U8, UC, L10: Integer; Q: record V: Integer; end; R, T1C, A20, A24: Integer; S: Single; L2C, L30, L34: PVec3Arr; L38: PIntArr; L3C: PVec4Arr;
  B40: Boolean; Lo, Hi: Integer; L4C, L50: ^TMatrix;
  Mesh: TMeshV; Obj, O2: TObj; Sub, S2: TSub; K, I: Integer;
  ZZ: array[0..5] of Integer;
  L70, LB0, TF0, L130, L170: TMatrix;
begin
  begin
    if dep_008F6328.F28 >= 65000 then
    begin
      dep_00566E78(P);
      dep_008F6328.F28 := 0;
    end;
    if False then ZZ[0] := 0;
    Mesh := V47;
    Q.V := FF0 div F14C;
    if FEC <> 2 then
    begin
      Sub := TSub(F14C - 1);
      Lo := (Integer(Sub) + FE4) div F14C;
      Hi := (FE8 - Integer(Sub)) div F14C;
      if Q.V > Hi then Q.V := Hi
      else if Q.V < Lo then Q.V := Lo;
    end;
    if Mesh.F20 = 2 then
    begin
      Obj := Mesh.F8^;
      Sub := Obj.F40.dep_00509074(0);
      if Sub.F1C.F8 + dep_008F6328.F28 >= dep_008F6328.F18.F8 then
      begin
        dep_008F6328.F18.dep_004A95B4(dep_008F6328.F18.F8 + Sub.F1C.F8 * 100);
        dep_008F6328.F1C.dep_004A95B4(dep_008F6328.F1C.F8 + Sub.F1C.F8 * 100);
        dep_008F6328.F20.dep_004A95B4(dep_008F6328.F20.F8 + Sub.F1C.F8 * 100);
        if F148 then dep_008F6328.F24.dep_004A95B4(dep_008F6328.F24.F8 + Sub.F1C.F8 * 100);
      end;
      case dep_00565734.F85 of
        2:
          if F124 > -1 then
          begin
A20 := (F14C - 1 + F128) div F14C;
A24 := (F12C - (F14C - 1)) div F14C;
K := F124 div F14C;
if K > A24 then K := A24
else if K < A20 then K := A20;
K := K; S := dep_004A6E64((A24 - (K + FF4)) / (A24 - A20), 0, 1);
            Obj.dep_004FC3E0(K, Q.V, S, MM, dep_008F6328.F18.F24, dep_008F6328.F1C.F24, dep_008F6328.F20.F24, dep_008F6328.F28, P);
          end
          else
            Obj.dep_00505458(Q.V, MM, dep_008F6328.F18.F24, dep_008F6328.F1C.F24, dep_008F6328.F20.F24, dep_008F6328.F28, P);
        3:
          begin
            R := dep_00551BD8 div F14C;
            if R > Hi then R := Hi
            else if R < Lo then R := Lo;
            if F124 > -1 then
            begin
A20 := (F14C - 1 + F128) div F14C;
A24 := (F12C - (F14C - 1)) div F14C;
K := F124 div F14C;
if K > A24 then K := A24
else if K < A20 then K := A20;
T1C := dep_00551BA0 div F14C;
if T1C > A24 then T1C := A24
else if T1C < A20 then T1C := A20;
K := K; S := dep_004A6E64((A24 - (K + FF4)) / (A24 - A20), 0, 1);
              if Q.V = R then
                Obj.dep_004FC3E0(K, Q.V, S, MM, dep_008F6328.F18.F24, dep_008F6328.F1C.F24, dep_008F6328.F20.F24, dep_008F6328.F28, P)
              else
                Obj.dep_004FC468(K, T1C, Q.V, R, FF4, S, MM, dep_008F6328.F18.F24, dep_008F6328.F1C.F24, dep_008F6328.F20.F24, dep_008F6328.F28, P);
            end
            else if Q.V = R then
              Obj.dep_00505458(Q.V, MM, dep_008F6328.F18.F24, dep_008F6328.F1C.F24, dep_008F6328.F20.F24, dep_008F6328.F28, P)
            else
              Obj.dep_00505828(Q.V, R, FF4, MM, dep_008F6328.F18.F24, dep_008F6328.F1C.F24, dep_008F6328.F20.F24, dep_008F6328.F28, P);
          end;
      end;
      Inc(dep_008F61FC, Obj.F40.F8^.V19);
      Exit;
    end;
    L70 := MM;
    L70[3] := dep_008F4AD4;
    if FEC = 3 then
    begin
      if (dep_00565734.F85 = 0) or (F104 = 0) then
      begin
        if F124 > -1 then
        begin
A20 := (F14C - 1 + F128) div F14C;
A24 := (F12C - (F14C - 1)) div F14C;
K := F124 div F14C;
if K > A24 then K := A24
else if K < A20 then K := A20;
K := K; S := dep_004A6E64((A24 - (K + FF4)) / (A24 - A20), 0, 1);
          L4C := @F144.dep_004F7CC8^[Q.V];
          L50 := @F144.dep_004F7CC8^[K];
          TF0 := dep_004A2C34(L4C^, L50^, S);
          L70 := dep_004A405C(TF0, L70);
          LB0 := dep_004A405C(TF0, MM);
          Inc(dep_008F6204);
        end
        else
        begin
          L70 := dep_004A405C(F144.dep_004F7CC8^[Q.V], L70);
          LB0 := dep_004A405C(F144.dep_004F7CC8^[Q.V], MM);
        end;
      end
      else
      begin
        R := dep_00551BD8 div F14C;
        if R > Hi then R := Hi
        else if R < Lo then R := Lo;
        if F124 > -1 then
        begin
A20 := (F14C - 1 + F128) div F14C;
A24 := (F12C - (F14C - 1)) div F14C;
K := F124 div F14C;
if K > A24 then K := A24
else if K < A20 then K := A20;
T1C := dep_00551BA0 div F14C;
if T1C > A24 then T1C := A24
else if T1C < A20 then T1C := A20;
K := K; S := dep_004A6E64((A24 - (K + FF4)) / (A24 - A20), 0, 1);
          L130 := dep_00552E8C(Q.V, R, FF4);
          L170 := dep_00552E8C(K, T1C, FF4);
          TF0 := dep_004A2C34(L130, L170, S);
          L70 := dep_004A405C(TF0, L70);
          LB0 := dep_004A405C(TF0, MM);
          Inc(dep_008F6208);
        end
        else
        begin
          TF0 := dep_00552E8C(Q.V, R, FF4);
          L70 := dep_004A405C(TF0, L70);
          LB0 := dep_004A405C(TF0, MM);
        end;
      end;
    end
    else
      LB0 := MM;
    Obj := Mesh.F8^;
    L3C := PVec4Arr(Obj.F3C.F24);
    if ((Q.V = 0) and (Obj.F60.FC <= 1)) or (Obj.F60.FC <= Q.V) then
    begin
      L2C := TBuf(Integer(Obj.FC) * 1).F24;
      L30 := TBuf(Integer(Obj.F10) * 1).F24;
      B40 := Obj.FC.F8 = Obj.F10.F8;
    end
    else
    begin
      O2 := Obj;
      O2 := O2;
      O2 := O2;
      with O2 do
      begin
        L2C := F60.dep_004FB73C(Q.V).FC.F24;
        L30 := F60.dep_004FB73C(Q.V).F10.F24;
        B40 := F60.dep_004FB73C(Q.V).FC.F8 = F60.dep_004FB73C(Q.V).F10.F8;
      end;
    end;
    Sub := Obj.F40.dep_00509074(0);
    Sub := Sub;
    Sub := Sub;
    S2 := Sub;
    with S2 do
    begin
    L34 := F24.F24;
    L38 := F1C.F24;
    if F1C.F8 + dep_008F6328.F28 >= dep_008F6328.F18.F8 then
    begin
      dep_008F6328.F18.dep_004A95B4(dep_008F6328.F18.F8 + Sub.F1C.F8 * 100);
      dep_008F6328.F1C.dep_004A95B4(dep_008F6328.F1C.F8 + F1C.F8 * 100);
      dep_008F6328.F20.dep_004A95B4(dep_008F6328.F20.F8 + F1C.F8 * 100);
      if F148 then dep_008F6328.F24.dep_004A95B4(dep_008F6328.F24.F8 + F1C.F8 * 100);
    end;
    if P.F102 = 0 then
    begin
      if B40 then
        for I := 0 to F1C.F8 - 1 do
        begin
          L10 := L38^[I];
          dep_004A4964(dep_008F6328.F18.F24^[dep_008F6328.F28], L2C^[L10], LB0);
          dep_004A4A04(dep_008F6328.F1C.F24^[dep_008F6328.F28], L30^[L10], L70);
          dep_008F6328.F20.F24^[dep_008F6328.F28] := L34^[I];
          if F148 then PVec4Arr(dep_008F6328.F24.F24)^[dep_008F6328.F28] := L3C^[L10];
          Inc(dep_008F6328.F28);
        end
      else
        for I := 0 to F1C.F8 - 1 do
        begin
          dep_004A4964(dep_008F6328.F18.F24^[dep_008F6328.F28], L2C^[L38^[I]], LB0);
          dep_008F6328.F20.F24^[dep_008F6328.F28] := L34^[I];
          if F148 then PVec4Arr(dep_008F6328.F24.F24)^[dep_008F6328.F28] := L3C^[L10];
          Inc(dep_008F6328.F28);
        end;
    end
    else
      for I := 0 to F1C.F8 - 1 do
      begin
        dep_004A4964(dep_008F6328.F18.F24^[dep_008F6328.F28], L2C^[L38^[I]], LB0);
        dep_008F6328.F20.F24^[dep_008F6328.F28] := L34^[I];
        Inc(dep_008F6328.F28);
      end;
    end;
    Inc(dep_008F61FC, Sub.V19);
  end;
end;
end.
