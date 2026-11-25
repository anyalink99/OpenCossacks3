unit GB00826B30;
{$R-}
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TY = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TVec4;
end;
TX = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TY;
end;
TRA = record
  F0: TX;
  Pad0: array[0..$60-5] of Byte;
  F60: Byte;
  Pad1: array[0..$102-$61-1] of Byte;
  F102: Boolean;
end;
PRA = ^TRA;
TP = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$34-$10-1] of Byte;
  F34: Integer;
end;
TPArr = array[0..0] of TP;
PPArr = ^TPArr;
TPPArr = array[0..0] of PPArr;
PPPArr = ^TPPArr;
TL2 = class(TObject)
  F4: Integer;
  F8: PPArr;
  FC: Integer;
end;
TR = class(TObject)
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
  procedure V38(const R: TRA; B: Boolean; N: Integer); virtual;
end;
TC = class(TObject)
  F4: Integer;
  F8: TL2;
  FC: TR;
end;
TCArr = array[0..0] of TC;
PCArr = ^TCArr;
TL = class(TObject)
  F4: Integer;
  F8: PCArr;
  FC: Integer;
end;
TB = class(TObject)
  F4: TL;
end;
TQ = class(TObject)
  function dep_0085600C: Boolean;
  function dep_00855FE0: Boolean;
end;
TM = class(TObject)
  F4: Byte;
  Pad0: array[0..$10-6] of Byte;
  F10: TQ;
  procedure dep_008520A8(V: TObject; const A: TRA);
  procedure dep_0085224C(V: TObject; const A: TRA);
end;
TF3 = class(TObject)
  Pad0: array[0..$E0-5] of Byte;
  FE0: TM;
end;
TF2 = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: TF3;
end;
TF1 = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TF2;
end;
TS = class(TObject)
  procedure dep_0089E0F0(I: Integer);
  procedure dep_0089DD90(P: TP);
end;
TV = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TF1;
  Pad1: array[0..$64-$5C-1] of Byte;
  F64: Boolean;
  Pad2: array[0..$BC-$65-1] of Byte;
  FBC: PPPArr;
  Pad3: array[0..$C8-$C0-1] of Byte;
  FC8, FCC, FD0, FD4: Integer;
  Pad4: array[0..$150-$D8-1] of Byte;
  F150: Integer;
  Pad5: array[0..$1C0-$154-1] of Byte;
  F1C0: TS;
  procedure sub_00826B30(const A: TRA; B: TB);
end;
procedure dep_004AFD74(M: Integer); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFD54(const V: TVec4); stdcall;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall;
procedure dep_004AFC6C(M: Integer); stdcall;
implementation
procedure TR.V0; begin end;
procedure TR.V1; begin end;
procedure TR.V2; begin end;
procedure TR.V3; begin end;
procedure TR.V4; begin end;
procedure TR.V5; begin end;
procedure TR.V6; begin end;
procedure TR.V7; begin end;
procedure TR.V8; begin end;
procedure TR.V9; begin end;
procedure TR.V10; begin end;
procedure TR.V11; begin end;
procedure TR.V12; begin end;
procedure TR.V13; begin end;
procedure TR.V14; begin end;
procedure TR.V15; begin end;
procedure TR.V16; begin end;
procedure TR.V17; begin end;
procedure TR.V18; begin end;
procedure TR.V19; begin end;
procedure TR.V20; begin end;
procedure TR.V21; begin end;
procedure TR.V22; begin end;
procedure TR.V23; begin end;
procedure TR.V24; begin end;
procedure TR.V25; begin end;
procedure TR.V26; begin end;
procedure TR.V27; begin end;
procedure TR.V28; begin end;
procedure TR.V29; begin end;
procedure TR.V30; begin end;
procedure TR.V31; begin end;
procedure TR.V32; begin end;
procedure TR.V33; begin end;
procedure TR.V34; begin end;
procedure TR.V35; begin end;
procedure TR.V36; begin end;
procedure TR.V37; begin end;
procedure TR.V38(const R: TRA; B: Boolean; N: Integer); begin end;
function TQ.dep_0085600C: Boolean; begin Result := False; end;
function TQ.dep_00855FE0: Boolean; begin Result := False; end;
procedure TM.dep_008520A8(V: TObject; const A: TRA); begin end;
procedure TM.dep_0085224C(V: TObject; const A: TRA); begin end;
procedure TS.dep_0089E0F0(I: Integer); begin end;
procedure TS.dep_0089DD90(P: TP); begin end;
procedure dep_004AFD74(M: Integer); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFD54(const V: TVec4); stdcall; begin end;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall; begin end;
procedure dep_004AFC6C(M: Integer); stdcall; begin end;
procedure TV.sub_00826B30(const A: TRA; B: TB);
var M: TM; C: TC; I, K, J, X: Integer; P: TP;
begin
  M := F58.F58.FB4.FE0;
  if (not A.F102) and (M <> nil) and (F64 or (M.F4 = 0)) then begin
    dep_004AFD74($1700);
    dep_004AFDCC;
    dep_004AFD54(A.F0.F50.F68);
    M.dep_008520A8(Self, A);
    if not M.F10.dep_0085600C or not M.F10.dep_00855FE0 then dep_004AFC9C(1, 1, 1, 1);
    dep_004AFC6C(4);
    if (M.F4 > 1) and (A.F60 <> 2) and M.F10.dep_0085600C and M.F10.dep_00855FE0 then begin
      F1C0.dep_0089E0F0(0);
      Inc(F150);
      for I := B.F4.FC - 1 downto 0 do begin
        C := B.F4.F8[I];
        if C.F8.FC > 0 then begin
          if C.F8.FC < (FD0 - FC8) * (FD4 - FCC) then begin
            for J := 0 to C.F8.FC - 1 do begin
              P := C.F8.F8[J];
              if (P.FC > 1) and (P.F34 <> F150) then begin
                F1C0.dep_0089DD90(P);
                P.F34 := F150;
              end;
            end;
          end else
            for K := FCC to FD4 do
              for X := FC8 to FD0 do begin
                P := FBC[X][K];
                if (P.FC > 0) and (P.F34 <> F150) then begin
                  F1C0.dep_0089DD90(P);
                  P.F34 := F150;
                end;
              end;
        end;
        C.FC.V38(A, True, 1);
      end;
    end else
      for I := B.F4.FC - 1 downto 0 do
        B.F4.F8[I].FC.V38(A, True, 1);
    dep_004AFCD4;
    M.dep_0085224C(Self, A);
    dep_004AFD74($1700);
    dep_004AFDBC;
  end;
end;

end.
