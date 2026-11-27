unit GB005A9748;
interface
uses Types;
type
TP1 = class(TObject)
  Pad0: array[4..$101] of Byte;
  F102: Boolean;
end;
TF44 = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C, F20: Single;
  procedure dep_00890D34(I: Integer; V: Single);
end;
{$A-}
TV = class(TObject)
  Pad0: array[4..$43] of Byte;
  F44: TF44;
  Pad1: array[$48..$5B] of Byte;
  F5C: Integer;
  Pad2: array[$60..$63] of Byte;
  F64: Boolean;
  Pad3: array[$65..$9F] of Byte;
  FA0, FA4, FA8, FAC: Integer;
  Pad4: array[$B0..$C5] of Byte;
  FC6: Boolean;
  Pad5: array[$C7..$F3] of Byte;
  FF4, FF8: Single;
  Pad6: array[$FC..$101] of Byte;
  F102: TRect;
  Pad7: array[$112..$277] of Byte;
  F278: Boolean;
  procedure W0; virtual;
  procedure W1; virtual;
  procedure W2; virtual;
  procedure W3; virtual;
  procedure W4; virtual;
  procedure W5; virtual;
  procedure W6; virtual;
  procedure W7; virtual;
  procedure W8; virtual;
  procedure W9; virtual;
  procedure W10; virtual;
  procedure W11; virtual;
  procedure W12; virtual;
  procedure W13; virtual;
  procedure V38(B: Boolean); virtual;
  procedure W15; virtual;
  procedure W16; virtual;
  procedure W17; virtual;
  procedure W18; virtual;
  procedure W19; virtual;
  procedure W20; virtual;
  procedure W21; virtual;
  procedure W22; virtual;
  procedure W23; virtual;
  procedure W24; virtual;
  procedure W25; virtual;
  procedure W26; virtual;
  procedure W27; virtual;
  procedure W28; virtual;
  procedure W29; virtual;
  procedure W30; virtual;
  procedure W31; virtual;
  procedure W32; virtual;
  procedure W33; virtual;
  procedure W34; virtual;
  procedure W35; virtual;
  procedure W36; virtual;
  procedure W37; virtual;
  procedure V98(P: TP1; B1, B2: Boolean); virtual;
  procedure V9C(A, B: Integer; P: TP1); virtual;
  procedure W40; virtual;
  procedure W41; virtual;
  procedure W42; virtual;
  procedure W43; virtual;
  procedure VB0(X: Integer); virtual;
  procedure VB4(X: Integer); virtual;
  procedure VB8(P: TP1); virtual;
  function dep_004C9D90: Integer;
  procedure dep_00869264;
  function dep_00868138: Integer;
  function dep_0086835C: Integer;
  procedure dep_00869330(P1: TP1; P2: Byte; P3: Boolean);
end;
{$A+}
TXGuiLayer = class(TV)
  function dep_005A9D1C: TV;
  function dep_005A9D8C: TV;
  procedure sub_005A9748(P1: TP1; P2: Byte; P3: Boolean);
end;
function dep_00867DC4: Integer;
procedure dep_00867F14(var R: TRect);
function dep_00407E64(out R: TRect; const R1, R2: TRect): Boolean;
procedure dep_00867DCC(const R: TRect; X: Integer; var R2: TRect);
procedure dep_00867E84(const R: TRect; X: Integer);
implementation
procedure TF44.dep_00890D34(I: Integer; V: Single); begin end;
procedure TV.W0; begin end;
procedure TV.W1; begin end;
procedure TV.W2; begin end;
procedure TV.W3; begin end;
procedure TV.W4; begin end;
procedure TV.W5; begin end;
procedure TV.W6; begin end;
procedure TV.W7; begin end;
procedure TV.W8; begin end;
procedure TV.W9; begin end;
procedure TV.W10; begin end;
procedure TV.W11; begin end;
procedure TV.W12; begin end;
procedure TV.W13; begin end;
procedure TV.V38(B: Boolean); begin end;
procedure TV.W15; begin end;
procedure TV.W16; begin end;
procedure TV.W17; begin end;
procedure TV.W18; begin end;
procedure TV.W19; begin end;
procedure TV.W20; begin end;
procedure TV.W21; begin end;
procedure TV.W22; begin end;
procedure TV.W23; begin end;
procedure TV.W24; begin end;
procedure TV.W25; begin end;
procedure TV.W26; begin end;
procedure TV.W27; begin end;
procedure TV.W28; begin end;
procedure TV.W29; begin end;
procedure TV.W30; begin end;
procedure TV.W31; begin end;
procedure TV.W32; begin end;
procedure TV.W33; begin end;
procedure TV.W34; begin end;
procedure TV.W35; begin end;
procedure TV.W36; begin end;
procedure TV.W37; begin end;
procedure TV.V98(P: TP1; B1, B2: Boolean); begin end;
procedure TV.V9C(A, B: Integer; P: TP1); begin end;
procedure TV.W40; begin end;
procedure TV.W41; begin end;
procedure TV.W42; begin end;
procedure TV.W43; begin end;
procedure TV.VB0(X: Integer); begin end;
procedure TV.VB4(X: Integer); begin end;
procedure TV.VB8(P: TP1); begin end;
function TV.dep_004C9D90: Integer; begin Result := 0; end;
procedure TV.dep_00869264; begin end;
function TV.dep_00868138: Integer; begin Result := 0; end;
function TV.dep_0086835C: Integer; begin Result := 0; end;
procedure TV.dep_00869330(P1: TP1; P2: Byte; P3: Boolean); begin end;
function TXGuiLayer.dep_005A9D1C: TV; begin Result := nil; end;
function TXGuiLayer.dep_005A9D8C: TV; begin Result := nil; end;
function dep_00867DC4: Integer; begin Result := 0; end;
procedure dep_00867F14(var R: TRect); begin end;
function dep_00407E64(out R: TRect; const R1, R2: TRect): Boolean; begin Result := False; end;
procedure dep_00867DCC(const R: TRect; X: Integer; var R2: TRect); begin end;
procedure dep_00867E84(const R: TRect; X: Integer); begin end;
procedure TXGuiLayer.sub_005A9748(P1: TP1; P2: Byte; P3: Boolean);
var A, B: TV; Old, R: TRect;
begin
  if FC6 then
    dep_00869330(TP1(Integer(P1) * 1), P2, P3)
  else
  begin
    A := dep_005A9D1C;
    B := dep_005A9D8C;
    A.V38((FA0 > FA8) and F278);
    B.V38((FA4 > FAC) and F278);
    if A.F64 or B.F64 then
    begin
      dep_00869264;
      F44.dep_00890D34(0, dep_00868138);
      F44.dep_00890D34(1, dep_0086835C);
      A.VB0(FA8);
      B.VB4(FAC);
      if P1.F102 or FC6 then
      begin
        F102.Left := 0;
        F102.Top := 0;
        F102.Right := -1;
        F102.Bottom := -1;
        Exit;
      end;
      with F44 do
      begin
        R.Left := Round(F1C);
        R.Top := Round(F20);
      end;
      R.Right := Round(FA8 * FF4 + R.Left);
      R.Bottom := Round(FAC * FF8 + R.Top);
      if dep_00867DC4 > 0 then
      begin
        dep_00867F14(Old);
        if not dep_00407E64(R, R, Old) then
        begin
          F102.Left := 0;
          F102.Top := 0;
          F102.Right := -1;
          F102.Bottom := -1;
          Exit;
        end;
      end;
      dep_00867DCC(R, F5C, Old);
      A.FC6 := True;
      B.FC6 := True;
      F102 := R;
      VB8(P1);
      if P3 and (dep_004C9D90 > 0) then
        V9C(0, dep_004C9D90 - 1, P1);
      dep_00867E84(Old, F5C);
      A.FC6 := False;
      B.FC6 := False;
      if A.F64 then A.V98(TP1(Integer(P1) * 1), True, True);
      if B.F64 then B.V98(TP1(Integer(P1) * 1), True, True);
    end
    else
      dep_00869330(TP1(Integer(P1) * 1), P2, P3);
  end;
end;

end.
