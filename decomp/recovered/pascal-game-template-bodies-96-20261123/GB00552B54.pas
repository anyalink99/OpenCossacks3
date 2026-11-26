unit GB00552B54;
interface
type
TD0089DD0C = class constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TD004C05A4 = class constructor dep_004C05A4; end;
TD004C05A4C = class of TD004C05A4;
TIt = class
  Pad4: Integer; F8: Integer;
  procedure dep_004C06C0;
end;
TL = class
  Pad4: Integer; Pad8: Integer; FC: Integer;
  procedure dep_0089E0F0(N: Integer);
  function dep_0089DF30(I: Integer): TIt;
  procedure dep_0089E030(I: Integer; V: TD004C05A4);
end;
TP = class end;
TB = class
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v21; virtual; abstract;
  procedure v22; virtual; abstract;
  procedure v23; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v25; virtual; abstract;
  procedure v26; virtual; abstract;
  procedure v27; virtual; abstract;
  procedure v28; virtual; abstract;
  procedure v29; virtual; abstract;
  procedure v30; virtual; abstract;
  procedure v31; virtual; abstract;
  procedure v32; virtual; abstract;
  procedure v33; virtual; abstract;
  procedure v34; virtual; abstract;
  procedure v35; virtual; abstract;
  procedure V36(P: TP); virtual; abstract;
  procedure v37; virtual; abstract;
  procedure v38; virtual; abstract;
  procedure v39; virtual; abstract;
  procedure v40; virtual; abstract;
  procedure v41; virtual; abstract;
  procedure v42; virtual; abstract;
  procedure v43; virtual; abstract;
  procedure v44; virtual; abstract;
  procedure v45; virtual; abstract;
  procedure v46; virtual; abstract;
  function V47: TObject; virtual; abstract;
  procedure v48; virtual; abstract;
  procedure v49; virtual; abstract;
  procedure v50; virtual; abstract;
  procedure v51; virtual; abstract;
  procedure v52; virtual; abstract;
  procedure v53; virtual; abstract;
  procedure v54; virtual; abstract;
  procedure v55; virtual; abstract;
  procedure v56; virtual; abstract;
  function V57: TL; virtual; abstract;
  procedure V58(V: TD0089DD0C); virtual; abstract;
end;
TX = class(TB)
  Pad: array[0..$E4-5] of Byte;
  FE4: Integer;
  FE8: Integer;
  FEC: Byte;
  Pad2: array[0..2] of Byte;
  FF0: Integer;
  Pad3: array[0..$140-$F4-1] of Byte;
  F140: set of 0..7;
  Pad4: array[0..$14C-$141-1] of Byte;
  F14C: Integer;
  function dep_004C9928(P: TP): Integer;
  function sub_00552B54(P: TP): Integer;
end;
var dep_0089D1DC: TD0089DD0CC;
var dep_004BF33C: TD004C05A4C;
procedure dep_004AFD84(A, B: Integer); stdcall;
procedure dep_004AFCDC;
function dep_004FB0C0(O: TObject): Integer;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD004C05A4.dep_004C05A4; begin end;
procedure TIt.dep_004C06C0; begin end;
procedure TL.dep_0089E0F0(N: Integer); begin end;
function TL.dep_0089DF30(I: Integer): TIt; begin Result := nil; end;
procedure TL.dep_0089E030(I: Integer; V: TD004C05A4); begin end;
function TX.dep_004C9928(P: TP): Integer; begin Result := 0; end;
procedure dep_004AFD84(A, B: Integer); stdcall; begin end;
procedure dep_004AFCDC; begin end;
function dep_004FB0C0(O: TObject): Integer; begin Result := 0; end;
function TX.sub_00552B54(P: TP): Integer;
var L4: TL; L8: Integer; L10: TObject; L14, L18: Integer;
  procedure dep_00552870(Q: TP);
  begin
    L4 := nil; L8 := 0; F14C := 0; L10 := nil; L14 := 0; L18 := 0;
  end;
  procedure dep_00552748(Q: TP);
  begin
    L4 := nil; L8 := 0; F14C := 0; L10 := nil; L14 := 0; L18 := 0;
  end;
begin
  if ((0 in F140)) and (FEC = 3) then begin
    if V57 = nil then V58(dep_0089D1DC.dep_0089DD0C);
    L4 := V57;
    L10 := V47;
    if L4.FC = 0 then L4.dep_0089E0F0(1);
    if L4.dep_0089DF30(0) = nil then L4.dep_0089E030(0, dep_004BF33C.dep_004C05A4);
    if L4.dep_0089DF30(0).F8 = 0 then begin
      L4.dep_0089DF30(0).dep_004C06C0;
      if L4.dep_0089DF30(0).F8 <> 0 then begin
        dep_004AFD84(L4.dep_0089DF30(0).F8, $1300);
        try
          V36(P);
        finally
          dep_004AFCDC;
        end;
      end;
    end;
    Result := L4.dep_0089DF30(0).F8;
  end else if (0 in F140) then begin
    if V57 = nil then V58(dep_0089D1DC.dep_0089DD0C);
    L4 := V57;
    L10 := V47;
    if dep_004FB0C0(L10) > L4.FC then L4.dep_0089E0F0(dep_004FB0C0(L10));
    L8 := FF0 div F14C;
    L14 := (FE4 + (F14C - 1)) div F14C;
    L18 := (FE8 - (F14C - 1)) div F14C;
    if L8 > L18 then L8 := L18
    else if L8 < L14 then L8 := L14;
    if L4.dep_0089DF30(L8) = nil then L4.dep_0089E030(L8, dep_004BF33C.dep_004C05A4);
    if L4.dep_0089DF30(L8).F8 = 0 then begin
      dep_00552870(P);
      if L4.dep_0089DF30(L8).F8 = 0 then dep_00552748(P);
    end;
    Result := L4.dep_0089DF30(L8).F8;
  end else
    Result := dep_004C9928(P);
end;
end.
