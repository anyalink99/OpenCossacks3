unit GB0072ADC4;
interface
type
TRec = record A, B, C: Integer; end;
PRec = ^TRec;
TCnt = class(TObject)
  function dep_00425DDC: Integer;
end;
TE = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  F14: Integer;
end;
TE44 = class(TCnt)
  function dep_0072945C(I: Integer): TE;
end;
TG = class(TObject)
  function dep_007492EC(X: Integer): Integer;
end;
TF = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TG;
end;
TB = class(TObject)
  F4: Pointer;
  F8: Integer;
  FC: TF;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  Pad0: array[0..$44-$30-1] of Byte;
  F44: TE44;
end;
TC3 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_005777D0(I: Integer): TB;
end;
TA2 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_007298E0(I: Integer): TB;
end;
TA10 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00729A30(I: Integer): TA2;
end;
TA = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TA10;
end;
TL44 = class(TCnt)
  function dep_00729D08(I: Integer): TA;
  function dep_00729D30(I: Integer): Integer;
end;
TC2 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TC3;
end;
TC10 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0072A064(I: Integer): TC2;
end;
TC = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TC10;
end;
TL48 = class(TCnt)
  function dep_0072A260(I: Integer): TC;
  function dep_0072A288(I: Integer): Integer;
end;
TD = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TC3;
end;
TL4C = class(TCnt)
  function dep_0072A570(I: Integer): TD;
  function dep_0072A598(I: Integer): Integer;
end;
TL50 = class(TObject)
  function dep_005E03FC(I: Integer): Integer;
end;
TL54 = class(TCnt)
  function dep_0072A960(I: Integer): TB;
end;
TH = class(TObject)
  function dep_00749D14(I: Integer): TF;
end;
TEE = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TH;
end;
TS2C = class(TObject)
  function dep_0074A2E4(P: Pointer): TEE;
end;
TS168 = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: TS2C;
end;
TT = class(TObject)
  function dep_0075D11C(var R: TRec): Integer;
end;
TS50 = class(TObject)
  Pad0: array[0..$168-5] of Byte;
  F168: TT;
end;
TU = class(TObject)
  function dep_00806D40(I: Integer): Integer;
end;
TS1AC = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TU;
end;
TS = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TS50;
  Pad1: array[0..$168-$54-1] of Byte;
  F168: TS168;
  Pad2: array[0..$1AC-$16C-1] of Byte;
  F1AC: TS1AC;
end;
TX = class(TObject)
  F4: TS;
  Pad0: array[0..$44-$8-1] of Byte;
  F44: TL44;
  F48: TL48;
  F4C: TL4C;
  F50: TL50;
  F54: TL54;
  Pad1: array[0..$90-$58-1] of Byte;
  F90: Integer;
  F94: Integer;
  procedure sub_0072ADC4;
end;
implementation
function TCnt.dep_00425DDC: Integer; begin Result := 0; end;
function TE44.dep_0072945C(I: Integer): TE; begin Result := nil; end;
function TG.dep_007492EC(X: Integer): Integer; begin Result := 0; end;
function TC3.dep_005777D0(I: Integer): TB; begin Result := nil; end;
function TA2.dep_007298E0(I: Integer): TB; begin Result := nil; end;
function TA10.dep_00729A30(I: Integer): TA2; begin Result := nil; end;
function TL44.dep_00729D08(I: Integer): TA; begin Result := nil; end;
function TL44.dep_00729D30(I: Integer): Integer; begin Result := 0; end;
function TC10.dep_0072A064(I: Integer): TC2; begin Result := nil; end;
function TL48.dep_0072A260(I: Integer): TC; begin Result := nil; end;
function TL48.dep_0072A288(I: Integer): Integer; begin Result := 0; end;
function TL4C.dep_0072A570(I: Integer): TD; begin Result := nil; end;
function TL4C.dep_0072A598(I: Integer): Integer; begin Result := 0; end;
function TL50.dep_005E03FC(I: Integer): Integer; begin Result := 0; end;
function TL54.dep_0072A960(I: Integer): TB; begin Result := nil; end;
function TH.dep_00749D14(I: Integer): TF; begin Result := nil; end;
function TS2C.dep_0074A2E4(P: Pointer): TEE; begin Result := nil; end;
function TT.dep_0075D11C(var R: TRec): Integer; begin Result := 0; end;
function TU.dep_00806D40(I: Integer): Integer; begin Result := 0; end;
procedure TX.sub_0072ADC4;
var J, K, I, L: Integer; B: TB; E: TEE;
begin
  for I := 0 to F44.dep_00425DDC - 1 do
    for J := 0 to F44.dep_00729D08(I).F10.FC - 1 do
      for K := 0 to F44.dep_00729D08(I).F10.dep_00729A30(J).FC - 1 do begin
        B := F44.dep_00729D08(I).F10.dep_00729A30(J).dep_007298E0(K);
        E := F4.F168.F2C.dep_0074A2E4(B.F4);
        if E <> nil then begin
          B.FC := E.F1C.dep_00749D14(B.F8);
          if B.FC <> nil then
            for L := 0 to B.F44.dep_00425DDC - 1 do
              B.F44.dep_0072945C(L).F14 := B.FC.F48.dep_007492EC(B.F44.dep_0072945C(L).F10);
        end;
      end;
  for J := 0 to F48.dep_00425DDC - 1 do
    for L := 0 to F48.dep_0072A260(J).F10.FC - 1 do
      for K := 0 to F48.dep_0072A260(J).F10.dep_0072A064(L).F14.FC - 1 do begin
        B := F48.dep_0072A260(J).F10.dep_0072A064(L).F14.dep_005777D0(K);
        B.F8 := F4.F50.F168.dep_0075D11C(PRec(B.F4)^);
      end;
  for J := 0 to F4C.dep_00425DDC - 1 do
    for L := 0 to F4C.dep_0072A570(J).F10.FC - 1 do begin
      B := F4C.dep_0072A570(J).F10.dep_005777D0(L);
      B.F8 := F4.F50.F168.dep_0075D11C(PRec(B.F4)^);
    end;
  for J := 0 to F54.dep_00425DDC - 1 do begin
    B := F54.dep_0072A960(J);
    B.F20 := F44.dep_00729D30(B.F10);
    B.F24 := F48.dep_0072A288(B.F14);
    B.F28 := F4C.dep_0072A598(B.F18);
    B.F2C := F50.dep_005E03FC(B.F1C);
  end;
  F94 := F4.F1AC.F20.dep_00806D40(F90);
end;
end.
