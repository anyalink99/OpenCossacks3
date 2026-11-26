unit GB0086EF48;
interface
type
TS = set of (s0, s1, s2, s3, s4, s5, s6, s7);
TQ = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TL = class(TObject)
  function dep_0086E560(I: Integer): TQ;
  function dep_0086E5E4: Integer;
end;
TA0 = class;
TA4 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA0;
  Pad1: array[0..$AC-$A4-1] of Byte;
  FAC, FB0, FB4: Integer;
  Pad2: array[0..$BC-$B8-1] of Byte;
  FBC: Integer;
  Pad3: array[0..$C8-$C0-1] of Byte;
  FC8, FCC: Integer;
  Pad4: array[0..$F0-$D0-1] of Byte;
  FF0: Integer;
  procedure dep_005688DC;
end;
TA0 = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TA4;
  Pad1: array[0..$E4-$9C-1] of Byte;
  FE4, FE8: Integer;
  Pad2: array[0..3] of Byte;
  FF0: Integer;
  Pad3: array[0..$124-$F4-1] of Byte;
  F124, F128, F12C: Integer;
end;
TF8 = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA4;
  procedure dep_007C8090(X: Integer; B: Boolean; C: Integer);
end;
TV = class(TObject)
  F4: TS;
  Pad0: array[0..2] of Byte;
  F8: TF8;
  Pad1: array[0..3] of Byte;
  F10: TL;
  F14, F18: Integer;
  F1C: Byte;
  Pad2: array[0..$28-$1D-1] of Byte;
  F28: TL;
  F2C, F30: Integer;
  procedure dep_0086F470(I: Integer);
  procedure dep_0086F6E8;
  procedure dep_0086F200;
  procedure dep_0086F238(L: TL);
  procedure dep_0086F4D0(I: Integer);
  function dep_0086EE68: Integer;
  procedure dep_0086F694;
  function dep_0086EEC4: Integer;
  procedure dep_0086F190;
  procedure dep_0086F168(I: Integer);
  procedure dep_0086F1C8;
  procedure sub_0086EF48;
end;
implementation
function TL.dep_0086E560(I: Integer): TQ; begin Result := nil; end;
function TL.dep_0086E5E4: Integer; begin Result := 0; end;
procedure TA4.dep_005688DC; begin end;
procedure TF8.dep_007C8090(X: Integer; B: Boolean; C: Integer); begin end;
procedure TV.dep_0086F470(I: Integer); begin end;
procedure TV.dep_0086F6E8; begin end;
procedure TV.dep_0086F200; begin end;
procedure TV.dep_0086F238(L: TL); begin end;
procedure TV.dep_0086F4D0(I: Integer); begin end;
function TV.dep_0086EE68: Integer; begin Result := 0; end;
procedure TV.dep_0086F694; begin end;
function TV.dep_0086EEC4: Integer; begin Result := 0; end;
procedure TV.dep_0086F190; begin end;
procedure TV.dep_0086F168(I: Integer); begin end;
procedure TV.dep_0086F1C8; begin end;
procedure TV.sub_0086EF48;
var W: TA4; Old, X: Integer; D: TA0;
begin
  if (s0 in F4) and (F1C <> 0) then begin
    if F28 <> nil then begin
      if F28.dep_0086E560(F2C) <> nil then begin
        Inc(F30);
        if F28.dep_0086E560(F2C).FC < F30 then begin
          F30 := 1;
          dep_0086F470(F2C + 1);
        end;
      end;
      if F28.dep_0086E5E4 - 1 < F2C then begin
        dep_0086F6E8;
        dep_0086F200;
        if F10 <> nil then begin
          dep_0086F238(F10);
          if F10 <> nil then begin
            dep_0086F4D0(F14);
            if F10.dep_0086E560(F14) <> nil then
              F8.dep_007C8090(dep_0086EE68, s1 in F4, 0)
            else
              dep_0086F694;
          end;
        end;
        W := F8.FA4;
        if W.FA0.F98 = W then
        begin
          D := TA4(Pointer(W)).FA0;
          D.F128 := W.FC8;
          D.F12C := W.FCC;
          D.F124 := W.FBC;
          D.FE4 := W.FAC;
          D.FE8 := W.FB0;
          D.FF0 := W.FB4;
        end;
      end else
        F8.dep_007C8090(dep_0086EEC4, False, 0);
    end else if F10 <> nil then begin
      Old := F14;
      if F10.dep_0086E560(F14) <> nil then begin
        Inc(F18);
        if F10.dep_0086E560(F14).FC < F18 then begin
          F18 := 1;
          dep_0086F4D0(F14 + 1);
        end;
      end;
      if F10.dep_0086E5E4 - 1 < F14 then begin
        dep_0086F190;
        if F1C = 1 then begin
          dep_0086F168(0);
          F14 := Old;
          F8.FA4.FB4 := F8.FA4.FB0;
          F8.FA4.dep_005688DC;
          Exit;
        end;
        dep_0086F4D0(0);
      end;
      X := dep_0086EE68;
      if X <> F8.FA4.FF0 then F8.dep_007C8090(X, False, 0);
      if (F18 = 1) and (F14 = 0) then dep_0086F1C8;
    end;
  end;
end;
end.
