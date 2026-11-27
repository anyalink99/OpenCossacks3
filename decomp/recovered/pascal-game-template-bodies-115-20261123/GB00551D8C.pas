unit GB00551D8C;
interface
type
TP1 = class(TObject)
  Pad: array[0..$101-4] of Byte;
  F102: Boolean;
end;
TB = class(TObject)
  procedure dep_004FC21C(A, B: Integer; F: Single; P: TP1);
  procedure dep_004FC2E4(A, B, C, D: Integer; F1, F2: Single; P: TP1);
  procedure dep_004FC164(A: Integer; P: TP1);
  procedure dep_004FC1B4(A, B: Integer; F: Single; P: TP1);
end;
TQ = class(TObject)
  procedure w0; virtual;
  procedure w1; virtual;
  procedure w2; virtual;
  procedure w3; virtual;
  procedure w4; virtual;
  procedure w5; virtual;
  procedure w6; virtual;
  procedure w7; virtual;
  procedure w8; virtual;
  procedure w9; virtual;
  procedure w10; virtual;
  procedure w11; virtual;
  procedure w12; virtual;
  procedure w13; virtual;
  procedure w14; virtual;
  procedure w15; virtual;
  procedure w16; virtual;
  procedure w17; virtual;
  procedure w18; virtual;
  procedure w19; virtual;
  procedure w20; virtual;
  procedure v54(P: TP1); virtual;
  procedure dep_004FB024(A: Integer);
  procedure dep_004FB068(A, B: Integer; F: Single);
  function dep_004FB2F0(A: Integer): TB;
end;
TA = class(TObject)
  Pad: array[0..$E4-5] of Byte;
  FE4, FE8: Integer;
  FEC: Boolean;
  FF0: Integer;
  FF4: Single;
  FF8: Byte;
  Pad2: array[0..$124-$F9-1] of Byte;
  F124, F128, F12C: Integer;
  Pad3: array[0..$14C-$130-1] of Byte;
  F14C: Integer;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v14; virtual;
  procedure v15; virtual;
  procedure v16; virtual;
  procedure v17; virtual;
  procedure v18; virtual;
  procedure v19; virtual;
  procedure v20; virtual;
  procedure v21; virtual;
  procedure v22; virtual;
  procedure v23; virtual;
  procedure v24; virtual;
  procedure v25; virtual;
  procedure v26; virtual;
  procedure v27; virtual;
  procedure v28; virtual;
  procedure v29; virtual;
  procedure v30; virtual;
  procedure v31; virtual;
  procedure v32; virtual;
  procedure v33; virtual;
  procedure v34; virtual;
  procedure v35; virtual;
  procedure v36; virtual;
  procedure v37; virtual;
  procedure v38; virtual;
  procedure v39; virtual;
  procedure v40; virtual;
  procedure v41; virtual;
  procedure v42; virtual;
  procedure v43; virtual;
  procedure v44; virtual;
  procedure v45; virtual;
  procedure v46; virtual;
  function GetObj: TQ; virtual;
  function dep_00551BD8: Integer;
  function dep_00551BA0: Integer;
  procedure sub_00551D8C(P1: TP1);
end;
function dep_004A6E64(A, B, C: Single): Single;
implementation
procedure TB.dep_004FC21C(A, B: Integer; F: Single; P: TP1); begin end;
procedure TB.dep_004FC2E4(A, B, C, D: Integer; F1, F2: Single; P: TP1); begin end;
procedure TB.dep_004FC164(A: Integer; P: TP1); begin end;
procedure TB.dep_004FC1B4(A, B: Integer; F: Single; P: TP1); begin end;
procedure TQ.w0; begin end;
procedure TQ.w1; begin end;
procedure TQ.w2; begin end;
procedure TQ.w3; begin end;
procedure TQ.w4; begin end;
procedure TQ.w5; begin end;
procedure TQ.w6; begin end;
procedure TQ.w7; begin end;
procedure TQ.w8; begin end;
procedure TQ.w9; begin end;
procedure TQ.w10; begin end;
procedure TQ.w11; begin end;
procedure TQ.w12; begin end;
procedure TQ.w13; begin end;
procedure TQ.w14; begin end;
procedure TQ.w15; begin end;
procedure TQ.w16; begin end;
procedure TQ.w17; begin end;
procedure TQ.w18; begin end;
procedure TQ.w19; begin end;
procedure TQ.w20; begin end;
procedure TQ.v54(P: TP1); begin end;
procedure TQ.dep_004FB024(A: Integer); begin end;
procedure TQ.dep_004FB068(A, B: Integer; F: Single); begin end;
function TQ.dep_004FB2F0(A: Integer): TB; begin Result := nil; end;
procedure TA.v0; begin end;
procedure TA.v1; begin end;
procedure TA.v2; begin end;
procedure TA.v3; begin end;
procedure TA.v4; begin end;
procedure TA.v5; begin end;
procedure TA.v6; begin end;
procedure TA.v7; begin end;
procedure TA.v8; begin end;
procedure TA.v9; begin end;
procedure TA.v10; begin end;
procedure TA.v11; begin end;
procedure TA.v12; begin end;
procedure TA.v13; begin end;
procedure TA.v14; begin end;
procedure TA.v15; begin end;
procedure TA.v16; begin end;
procedure TA.v17; begin end;
procedure TA.v18; begin end;
procedure TA.v19; begin end;
procedure TA.v20; begin end;
procedure TA.v21; begin end;
procedure TA.v22; begin end;
procedure TA.v23; begin end;
procedure TA.v24; begin end;
procedure TA.v25; begin end;
procedure TA.v26; begin end;
procedure TA.v27; begin end;
procedure TA.v28; begin end;
procedure TA.v29; begin end;
procedure TA.v30; begin end;
procedure TA.v31; begin end;
procedure TA.v32; begin end;
procedure TA.v33; begin end;
procedure TA.v34; begin end;
procedure TA.v35; begin end;
procedure TA.v36; begin end;
procedure TA.v37; begin end;
procedure TA.v38; begin end;
procedure TA.v39; begin end;
procedure TA.v40; begin end;
procedure TA.v41; begin end;
procedure TA.v42; begin end;
procedure TA.v43; begin end;
procedure TA.v44; begin end;
procedure TA.v45; begin end;
procedure TA.v46; begin end;
function TA.GetObj: TQ; begin Result := nil; end;
function TA.dep_00551BD8: Integer; begin Result := 0; end;
function TA.dep_00551BA0: Integer; begin Result := 0; end;
function dep_004A6E64(A, B, C: Single): Single; begin Result := 0; end;

procedure TA.sub_00551D8C(P1: TP1);
var Lo, Hi, E, W, Lo2, Hi2: Integer; F: Single; D, V, V2: Integer;
begin
  if not FEC then begin
    case FF8 of
    0: begin
      D := F14C;
      if D = 1 then V := FF0
      else begin
        V := FF0 div D;
      Lo := (D - 1 + FE4) div D;
      Hi := (FE8 - (D - 1)) div D;
        if V > Hi then V := Hi else if V < Lo then V := Lo;
      end;
      GetObj.dep_004FB024(V);
      GetObj.v54(P1);
    end;
    1: begin
      D := F14C;
      if D = 1 then begin V := FF0; V2 := dep_00551BD8; end
      else begin
      Lo := (D - 1 + FE4) div D;
      Hi := (FE8 - (D - 1)) div D;
        V := FF0 div D;
        if V > Hi then V := Hi else if V < Lo then V := Lo;
        V2 := dep_00551BD8 div F14C;
        if V2 > Hi then V2 := Hi else if V2 < Lo then V2 := Lo;
      end;
      if (V = V2) or P1.F102 then GetObj.dep_004FB024(V)
      else GetObj.dep_004FB068(V, V2, FF4);
      GetObj.v54(P1);
    end;
    2: if F124 > -1 then begin
      D := F14C;
      if D = 1 then begin V := FF0; W := F124; Lo2 := F128; Hi2 := F12C; end
      else begin
      Lo := (D - 1 + FE4) div D;
      Hi := (FE8 - (D - 1)) div D;
        V := FF0 div D;
        if V > Hi then V := Hi else if V < Lo then V := Lo;
        Lo2 := (D - 1 + F128) div D;
        Hi2 := (F12C - (D - 1)) div D;
        W := F124 div D;
        if W > Hi2 then W := Hi2 else if W < Lo2 then W := Lo2;
      end;
      F := dep_004A6E64((Hi2 - (W + FF4)) / (Hi2 - Lo2), 0, 1);
      GetObj.dep_004FB2F0(0).dep_004FC21C(W, V, F, P1);
    end else begin
      D := F14C;
      if D = 1 then V := FF0
      else begin
      Lo := (D - 1 + FE4) div D;
      Hi := (FE8 - (D - 1)) div D;
        V := FF0 div D;
        if V > Hi then V := Hi else if V < Lo then V := Lo;
      end;
      GetObj.dep_004FB2F0(0).dep_004FC164(V, P1);
    end;
    3: if F124 > -1 then begin
      D := F14C;
      if D = 1 then begin V := FF0; V2 := dep_00551BD8; W := F124; E := dep_00551BA0; Lo2 := F128; Hi2 := F12C; end
      else begin
      Lo := (D - 1 + FE4) div D;
      Hi := (FE8 - (D - 1)) div D;
        V := FF0 div D;
        if V > Hi then V := Hi else if V < Lo then V := Lo;
        V2 := dep_00551BD8 div F14C;
        if V2 > Hi then V2 := Hi else if V2 < Lo then V2 := Lo;
        Lo2 := (F14C - 1 + F128) div F14C;
        Hi2 := (F12C - (F14C - 1)) div F14C;
        W := F124 div F14C;
        if W > Hi2 then W := Hi2 else if W < Lo2 then W := Lo2;
        E := dep_00551BA0 div F14C;
        if E > Hi2 then E := Hi2 else if E < Lo2 then E := Lo2;
      end;
      F := dep_004A6E64((Hi2 - (W + FF4)) / (Hi2 - Lo2), 0, 1);
      if V = V2 then GetObj.dep_004FB2F0(0).dep_004FC21C(W, V, F, P1)
      else GetObj.dep_004FB2F0(0).dep_004FC2E4(W, E, V, V2, FF4, F, P1);
    end else begin
      D := F14C;
      if D = 1 then begin V := FF0; V2 := dep_00551BD8; end
      else begin
      Lo := (D - 1 + FE4) div D;
      Hi := (FE8 - (D - 1)) div D;
        V := FF0 div D;
        if V > Hi then V := Hi else if V < Lo then V := Lo;
        V2 := dep_00551BD8 div F14C;
        if V2 > Hi then V2 := Hi else if V2 < Lo then V2 := Lo;
      end;
      if (V = V2) or P1.F102 then GetObj.dep_004FB2F0(0).dep_004FC164(V, P1)
      else GetObj.dep_004FB2F0(0).dep_004FC1B4(V, V2, FF4, P1);
    end;
    end;
  end else
    GetObj.v54(P1);
end;

end.
