unit GB007D6968;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPt = packed record X, Y: Integer; end;
TNode = record Pad0: Integer; Pos: TVec3; Pad1: Integer; F14: Boolean; end;
PNode = ^TNode;
TE = packed record A: Integer; B: Byte; Pad: array[5..11] of Byte; end;
TU = class(TObject)
  Pad0: array[4..$13] of Byte;
  F14: Integer;
  Pad1: array[$18..$27] of Byte;
  F28: Byte;
  function dep_0084A930(const V: TVec3): Boolean;
  function dep_0084D05C(Index: Integer; const A, B: TVec3): Boolean;
end;
TW = class(TObject)
  Pad0: array[4..$53] of Byte;
  F54: TU;
  Pad1: array[$58..$67] of Byte;
  F68: array of TE;
  function dep_007D9374(const V: TVec3): TPt;
end;
TG2 = class(TObject) F4: TW; end;
TGame = class(TObject) Pad0: array[4..$5B] of Byte; F5C: TG2; end;
TF44 = class(TObject) procedure dep_00890D28(var V: TVec3); end;
TF8 = class(TObject) Pad0: array[4..$43] of Byte; F44: TF44; end;
TCnt = class(TObject) Pad0: array[4..$B] of Byte; FC: Integer; end;
TX = class(TObject)
  F4: Integer;
  F8: TF8;
  FC: TCnt;
  Pad0: array[$10..$43] of Byte;
  F44: Integer;
  Pad1: array[$48..$16B] of Byte;
  F16C: Single;
  F170: Single;
  function dep_007D5A2C(I: Integer): PNode;
  function dep_007D1E20: Integer;
  function dep_007D6460(Index: Integer; const A, B: TVec3; N: Integer): Boolean;
  procedure dep_007D1D34(I: Integer);
  procedure dep_007D223C;
  procedure sub_007D6968(Index: Integer);
end;
var
  dep_008FC414: ^TGame;
  dep_008FA5E8: Single;
function dep_0050FBA0(X, Lo, Hi: Integer): Boolean;
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A2504(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_004A27A4(const A, B: TVec3; S: Single): TVec3;
procedure dep_004A35D4(var V: TVec3; S: Single);
function dep_004A3214(const V: TVec3): Single;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
function dep_0050FBA0(X, Lo, Hi: Integer): Boolean; begin Result := False; end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A27A4(const A, B: TVec3; S: Single): TVec3; begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
function dep_004A3214(const V: TVec3): Single; begin Result := 0; end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function TU.dep_0084A930(const V: TVec3): Boolean; begin Result := False; end;
function TU.dep_0084D05C(Index: Integer; const A, B: TVec3): Boolean; begin Result := False; end;
function TW.dep_007D9374(const V: TVec3): TPt; begin end;
procedure TF44.dep_00890D28(var V: TVec3); begin end;
function TX.dep_007D5A2C(I: Integer): PNode; begin Result := nil; end;
function TX.dep_007D1E20: Integer; begin Result := 0; end;
function TX.dep_007D6460(Index: Integer; const A, B: TVec3; N: Integer): Boolean; begin Result := False; end;
procedure TX.dep_007D1D34(I: Integer); begin end;
procedure TX.dep_007D223C; begin end;
procedure TX.sub_007D6968(Index: Integer);
var
  L0, S4: Integer;
  S8: Byte;
  Pt1, Pt2: TPt;
  B19: Boolean;
  F1C, F20: Single;
  K: Integer;
  W: TW;
  V28, V34, V40, V4C, V58, V64: TVec3;
begin
  if (F8 = nil) or (Index < 0) or (Index > High(dep_008FC414^.F5C.F4.F68)) then Exit;
  if dep_007D5A2C(F44).F14 then Exit;
  F8.F44.dep_00890D28(V28);
  V40 := dep_007D5A2C(F44).Pos;
  B19 := True;
  W := dep_008FC414^.F5C.F4;
  S4 := W.F54.F14;
  S8 := W.F54.F28;
  W.F54.F14 := W.F68[Index].A;
  W.F54.F28 := W.F68[Index].B;
  if W.F54.dep_0084A930(V28) then begin
    if (F16C = 0) or (FC.FC - 1 = F44) then begin
      V34 := V40;
      if not dep_007D6460(Index, V28, V34, F44) and (dep_008FA5E8 > 0) then begin
        F20 := 0;
        for K := F44 to dep_007D1E20 - 2 do begin
          V58 := dep_007D5A2C(K).Pos;
          V64 := dep_007D5A2C(K + 1).Pos;
          F1C := dep_005103E0(V58, V64);
          if F1C + F20 < dep_008FA5E8 then
            dep_007D6460(Index, V58, V64, K + 1)
          else begin
            V4C := dep_004A2504(V64, V58);
            V4C.Y := 0;
            dep_004A328C(V4C);
            F1C := dep_008FA5E8 - F20;
            V64 := dep_004A27A4(V58, V4C, F1C);
            dep_007D6460(Index, V58, V64, K + 1);
            Break;
          end;
          F20 := F20 + dep_005103E0(V58, V64);
        end;
      end;
    end
    else if F16C < 1 then begin
      V4C := dep_004A2504(dep_007D5A2C(F44 + 1).Pos, dep_007D5A2C(F44).Pos);
      dep_004A35D4(V4C, F16C);
      F20 := dep_004A3214(V4C);
      if F20 > F170 then begin
        V34 := dep_004A2338(dep_007D5A2C(F44).Pos, V4C);
        if W.F54.dep_0084D05C(Index, V28, V34) then begin
          dep_007D5A2C(F44).Pos := V34;
          F16C := 1;
        end else
          F16C := F16C / 2;
      end else
        F16C := 0;
    end else begin
      B19 := False;
      L0 := F44;
      for K := F44 + 1 to FC.FC - 1 do begin
        if dep_007D5A2C(K).F14 then Break;
        V34 := dep_007D5A2C(K).Pos;
        Pt1 := dep_008FC414^.F5C.F4.dep_007D9374(V34);
        Pt2 := dep_008FC414^.F5C.F4.dep_007D9374(V40);
        if not W.F54.dep_0084D05C(Index, V28, V34) then begin
          if K = F44 + 1 then F16C := F16C / 2
          else dep_007D1D34(L0);
          B19 := True;
          Break;
        end;
        L0 := K;
        V40 := V34;
      end;
      if not B19 then
        if L0 > F44 then dep_007D1D34(L0)
        else F16C := 0;
    end;
    W.F54.F14 := S4;
    W.F54.F28 := S8;
  end
  else if dep_0050FBA0(F44 + 1, 0, FC.FC - 1) then begin
    V58 := dep_007D5A2C(F44 + 1).Pos;
    dep_007D6460(Index, V40, V58, F44 + 1);
  end;
  if not B19 and (F16C < 1) then dep_007D5A2C(F44).Pos := V40;
  dep_007D223C;
end;
end.
