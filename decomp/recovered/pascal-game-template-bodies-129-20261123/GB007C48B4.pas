unit GB007C48B4;
interface
{$G+}
uses GC007C48B4;
type
TPR = record
  Pad0: array[0..$101] of Byte;
  F102: Boolean;
end;
PPR = ^TPR;
TR8 = record A, B: Integer; end;
TR5 = class(TObject)
  function dep_00562394: Integer;
end;
TM = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$9C-$10-1] of Byte;
  F9C: Single;
  Pad2: array[0..$164-$A0-1] of Byte;
  F164: Single;
  Pad3: array[0..$189-$168-1] of Byte;
  F189: Byte;
  Pad4: array[0..$190-$18A-1] of Byte;
  F190: Single;
  Pad5: array[0..$1A8-$194-1] of Byte;
  F1A8: Single;
  function dep_005658F4(X: Pointer; T: Single): TR5;
  procedure dep_005524C0(const R: TR8);
  procedure dep_005661A0(P: PPR; X: Integer);
end;
TA4 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TM;
  FA4: Pointer;
  FA8: Integer;
  Pad1: array[0..$108-$AC-1] of Byte;
  F108: TR8;
  F110: Double;
  F118: Double;
  procedure dep_00568A78;
  procedure dep_00568920;
end;
TCC = class(TObject)
  procedure dep_004CCF70(P: PPR);
  procedure dep_004CCFBC(P: PPR);
end;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
T180 = class(TObject)
  F4: TL;
  Pad0: array[0..$C-8-1] of Byte;
  FC: Integer;
  Pad1: array[0..$14-$10-1] of Byte;
  F14: Single;
  Pad2: array[0..$1C-$18-1] of Byte;
  F1C: Single;
  Pad3: array[0..$24-$20-1] of Byte;
  F24: Single;
end;
TC3C = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Byte;
end;
TC8 = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TC3C;
end;
TS = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$A0-$65-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..2] of Byte;
  FA4: TA4;
  Pad3: array[0..$C8-$A8-1] of Byte;
  FC8: TC8;
  Pad4: array[0..$180-$CC-1] of Byte;
  F180: T180;
  procedure dep_007CBFE4;
  function dep_004CC458: Boolean;
  function dep_004CC430: TCC;
  function dep_004CA154: Integer;
  function dep_007CCF9C: Integer;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TS;
  procedure sub_007C48B4(const P; T: Single);
end;
implementation
function TR5.dep_00562394: Integer; begin Result := 0; end;
function TM.dep_005658F4(X: Pointer; T: Single): TR5; begin Result := nil; end;
procedure TM.dep_005524C0(const R: TR8); begin end;
procedure TM.dep_005661A0(P: PPR; X: Integer); begin end;
procedure TA4.dep_00568A78; begin end;
procedure TA4.dep_00568920; begin end;
procedure TCC.dep_004CCF70(P: PPR); begin end;
procedure TCC.dep_004CCFBC(P: PPR); begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
procedure TS.dep_007CBFE4; begin end;
function TS.dep_004CC458: Boolean; begin Result := False; end;
function TS.dep_004CC430: TCC; begin Result := nil; end;
function TS.dep_004CA154: Integer; begin Result := 0; end;
function TS.dep_007CCF9C: Integer; begin Result := 0; end;
function TS.dep_004C9D90: Integer; begin Result := 0; end;
function TS.dep_004C9D70(I: Integer): TS; begin Result := nil; end;
procedure TS.sub_007C48B4(const P; T: Single);
var M: TM; K, I: Integer; C: TS; W: TA4;
begin
  W := FA4;
  with W do begin
    if not TPR(P).F102 then begin
      M := FA0;
      M.F164 := T;
      FA8 := M.dep_005658F4(FA4, T).dep_00562394;
    end else begin
      M := FA0;
      if (M.FC = 300) and (T > M.F9C) then Exit;
      M.F164 := M.F190;
      FA8 := M.dep_005658F4(FA4, FA0.F190).dep_00562394;
    end;
    M := FA0;
    if not Self.FA0 then dep_007CBFE4;
    dep_00568A78;
    if (F110 > F118) and (Self.FA0 or (FC8.F3C.F11 = 2)) then begin
      FA0.dep_005524C0(F108);
      F118 := F110;
    end;
    if M = FA0 then begin
      if dep_004CC458 then begin
        dep_004CC430.dep_004CCF70(@P);
        FA0.dep_005661A0(@P, dep_004CA154);
        dep_004CC430.dep_004CCFBC(@P);
      end else
        FA0.dep_005661A0(@P, dep_004CA154);
    end;
    dep_00568920;
    W := W;
  end;
  if FA0 and (T < FA4.FA0.F1A8) and (FA4.FA0.F189 <> 0) then begin
    K := dep_007CCF9C;
    if not TPR(P).F102 then begin
      for I := 1 to dep_004C9D90 - 1 do begin
        C := dep_004C9D70(I);
        if C.F64 and (C.F180 <> nil) and (T >= C.F180.F14) and (T < C.F180.F1C) then
          if C.F180.FC = K then C.sub_007C48B4(P, T)
          else if FA4.FA0.F189 = 2 then C.F180.F4.dep_0089DD90(C);
      end;
    end else begin
      for I := 1 to dep_004C9D90 - 1 do begin
        C := dep_004C9D70(I);
        if C.F64 and (C.F180 <> nil) and (T < C.F180.F24) then
          if C.F180.FC = K then C.sub_007C48B4(P, T)
          else if FA4.FA0.F189 = 2 then C.F180.F4.dep_0089DD90(C);
      end;
    end;
  end;
  Inc(dep_008FA704);
end;
end.
