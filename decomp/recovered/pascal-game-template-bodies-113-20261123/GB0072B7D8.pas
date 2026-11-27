unit GB0072B7D8;
interface
type
TV3 = record X, Y, Z: Single; end;
TByteArr = array[0..65535] of Boolean;
PByteArr = ^TByteArr;
TPtrArr = array[0..65535] of PByteArr;
PPtrArr = ^TPtrArr;
TStrObj = class(TObject)
  F4: AnsiString;
  F8: AnsiString;
end;
TItem1 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$1C-$10-1] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  function dep_007298E0(I: Integer): TStrObj;
end;
TList1 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00729A30(I: Integer): TItem1;
end;
TLst = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  WC: AnsiString;
  W10: TList1;
end;
TItem2 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
end;
TLst2 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  WCnt: Integer;
  function dep_0072A064(I: Integer): TItem2;
end;
TB24 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TLst2;
end;
TB4 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TLst;
  F24: TB24;
end;
TR30 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
end;
TF2C = class(TObject)
  function dep_0074A444(const S: AnsiString): TR30;
end;
TF168 = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: TF2C;
end;
TF4 = class(TObject)
  Pad0: array[0..$168-5] of Byte;
  F168: TF168;
end;
TOC = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$44-$10-1] of Byte;
  F44: Integer;
end;
TO10 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
end;
TO8 = class(TObject)
  F4, F8, FC: Integer;
  F10, F14: Single;
  F18, F1C, F20, F24: Integer;
end;
TO4 = class(TObject)
  F4: Integer;
  F8, FC: Single;
  F10, F14: Integer;
end;
TM14 = class(TObject)
  procedure dep_00432038(A: Integer);
end;
TMap = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TM14;
  function dep_00432BBC(I, J: Integer): Integer;
  procedure dep_0043270C(I, J, A, B: Integer);
end;
TGrid = class(TObject)
  procedure V00; virtual; abstract;
  procedure V01; virtual; abstract;
  procedure V02; virtual; abstract;
  procedure V03; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V05; virtual; abstract;
  procedure V06; virtual; abstract;
  procedure V07; virtual; abstract;
  function V20: Integer; virtual; abstract;
  procedure V09; virtual; abstract;
  procedure V10; virtual; abstract;
  function V2C: Integer; virtual; abstract;
  function dep_00437600: TMap;
end;
TE38 = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TE = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TE38;
end;
TF58 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_005DFBD8: TO8;
  function dep_005DFBF8(I: Integer): TE;
end;
TF74 = class(TObject)
  function dep_005DFCBC: TO4;
end;
TP24 = class(TObject)
  procedure V00; virtual; abstract;
  procedure V01; virtual; abstract;
  procedure V02; virtual; abstract;
  procedure V03; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V05; virtual; abstract;
  procedure V06; virtual; abstract;
  procedure V07; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V09; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V38(A: Integer); virtual; abstract;
end;
TP28 = class(TObject)
  procedure dep_00424BA4(O: TObject);
end;
TP = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$10-$C-1] of Byte;
  P10: TV3;
  Pad1: array[0..$24-$1C-1] of Byte;
  F24: TP24;
  F28: TP28;
  procedure dep_007E4758(const V: TV3);
end;
TF98 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_007E6120: TP;
  function dep_007E60FC(I: Integer): TP;
end;
TC = class(TObject)
  F4: TF4;
  Pad0: array[0..$30-8-1] of Byte;
  F30: Single;
  Pad1: array[0..$3C-$34-1] of Byte;
  F3C: Integer;
  F40: Integer;
  Pad2: array[0..$58-$44-1] of Byte;
  F58: TF58;
  Pad3: array[0..$60-$5C-1] of Byte;
  F60: TGrid;
  Pad4: array[0..$6C-$64-1] of Byte;
  F6C: Integer;
  F70: Integer;
  F74: TF74;
  F78: Integer;
  F7C: Integer;
  F80: Integer;
  F84: Integer;
  Pad5: array[0..$98-$88-1] of Byte;
  F98: TF98;
  F9C: AnsiString;
  Pad6: array[0..$AC-$A0-1] of Byte;
  FAC: PPtrArr;
  Pad7: array[0..$B4-$B0-1] of Byte;
  FB4: TB4;
  FB8: Pointer;
  procedure dep_0072D1A8;
  function dep_0072C0D8(It: TItem1): TOC;
  function dep_0072C18C(A: Integer): TO10;
  function dep_0072C250(A, B: TE): Boolean;
  function dep_0072CB98(A, B: TP; var C): Boolean;
  procedure sub_0072B7D8;
end;
function dep_004A2144(X, Y, Z: Single): TV3;
function dep_004A368C(const V: TV3; S: Single): TV3;
implementation
function TItem1.dep_007298E0(I: Integer): TStrObj; begin Result := nil; end;
function TList1.dep_00729A30(I: Integer): TItem1; begin Result := nil; end;
function TLst2.dep_0072A064(I: Integer): TItem2; begin Result := nil; end;
function TF2C.dep_0074A444(const S: AnsiString): TR30; begin Result := nil; end;
procedure TM14.dep_00432038(A: Integer); begin end;
function TMap.dep_00432BBC(I, J: Integer): Integer; begin Result := 0; end;
procedure TMap.dep_0043270C(I, J, A, B: Integer); begin end;
function TGrid.dep_00437600: TMap; begin Result := nil; end;
procedure TE38.dep_0089DD90(O: TObject); begin end;
function TF58.dep_005DFBD8: TO8; begin Result := nil; end;
function TF58.dep_005DFBF8(I: Integer): TE; begin Result := nil; end;
function TF74.dep_005DFCBC: TO4; begin Result := nil; end;
procedure TP28.dep_00424BA4(O: TObject); begin end;
procedure TP.dep_007E4758(const V: TV3); begin end;
function TF98.dep_007E6120: TP; begin Result := nil; end;
function TF98.dep_007E60FC(I: Integer): TP; begin Result := nil; end;
procedure TC.dep_0072D1A8; begin end;
function TC.dep_0072C0D8(It: TItem1): TOC; begin Result := nil; end;
function TC.dep_0072C18C(A: Integer): TO10; begin Result := nil; end;
function TC.dep_0072C250(A, B: TE): Boolean; begin Result := False; end;
function TC.dep_0072CB98(A, B: TP; var C): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TV3; begin end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;

procedure TC.sub_0072B7D8;
var
  O4: TO4;
  O8: TO8;
  OC: TOC;
  O10: TO10;
  Code, R, G, Bl, I, J, K2, K3: Integer;
  S: AnsiString;
  V: TV3;
  K: Integer;
  A, B: TE;
  T: Integer;
begin
  T := Integer(S);
  if FB8 <> nil then
  begin
    F6C := F60.V2C;
    F70 := F60.V20;
    dep_0072D1A8;
    for I := 0 to F60.V2C - 1 do
      for J := 0 to F60.V20 - 1 do
      begin
        Code := F60.dep_00437600.dep_00432BBC(I, J);
        Bl := Code div 65536;
        G := Code mod 65536 div 256;
        R := Code mod 256;
        if Code = F40 then FAC^[I]^[J] := True;
        with FB4.F20 do
          for K := 0 to W10.FC - 1 do
            if (W10.dep_00729A30(K).F1C = R) and (W10.dep_00729A30(K).F20 = G) and (W10.dep_00729A30(K).F24 = Bl) and (W10.dep_00729A30(K).FC > 0) then
            begin
              WC := W10.dep_00729A30(K).dep_007298E0(0).F8;
              if F4.F168.F2C.dep_0074A444(WC).F30 then
              begin
                F9C := W10.dep_00729A30(K).dep_007298E0(0).F4;
                OC := dep_0072C0D8(W10.dep_00729A30(K));
                O10 := dep_0072C18C(OC.F44);
                O8 := F58.dep_005DFBD8;
                O8.F4 := R;
                O8.F8 := G;
                O8.FC := Bl;
                for K2 := I to F60.V2C - 1 do
                  if F60.dep_00437600.dep_00432BBC(K2, J) <> Code then Break;
                for K3 := J to F60.V20 - 1 do
                  if F60.dep_00437600.dep_00432BBC(I, K3) <> Code then Break;
                O8.F10 := (I + K2) / 2 - (F60.V2C + 1) / 2;
                O8.F14 := (J + K3) / 2 - (F60.V20 + 1) / 2;
                O8.F18 := (I + K2) div 2;
                O8.F1C := (J + K3) div 2;
                O8.F20 := OC.FC;
                O8.F24 := O10.F14;
                F60.dep_00437600.F14.dep_00432038(F3C);
                F60.dep_00437600.dep_0043270C(I, J, Code, 0);
              end;
            end;
        with FB4.F24.F10 do
          for K := 0 to WCnt - 1 do
            if (dep_0072A064(K).F8 = R) and (dep_0072A064(K).FC = G) and (dep_0072A064(K).F10 = Bl) then
            begin
              O4 := F74.dep_005DFCBC;
              for K2 := I to F60.V2C - 1 do
                if F60.dep_00437600.dep_00432BBC(K2, J) <> Code then Break;
              for K3 := J to F60.V20 - 1 do
                if F60.dep_00437600.dep_00432BBC(I, K3) <> Code then Break;
              O4.F8 := (I + K2) / 2 - (F60.V2C + 1) / 2;
              O4.FC := (J + K3) / 2 - (F60.V20 + 1) / 2;
              O4.F10 := (I + K2) div 2;
              O4.F14 := (J + K3) div 2;
              O4.F4 := dep_0072A064(K).F14;
              F60.dep_00437600.F14.dep_00432038(F3C);
              F60.dep_00437600.dep_0043270C(I, J, Code, 0);
            end;
        if (R = F78) and (G = F7C) and (Bl = F80) then
        begin
          for K2 := I to F60.V2C - 1 do
            if F60.dep_00437600.dep_00432BBC(K2, J) <> Code then Break;
          for K3 := J to F60.V20 - 1 do
            if F60.dep_00437600.dep_00432BBC(I, K3) <> Code then Break;
          with F98.dep_007E6120 do dep_007E4758(dep_004A2144((I + K2) / 2, 0, (J + K3) / 2));
          F60.dep_00437600.F14.dep_00432038(F3C);
          F60.dep_00437600.dep_0043270C(I, J, Code, 0);
        end;
      end;
    for I := 0 to F58.FC - 1 do
      for J := I + 1 to F58.FC - 1 do
      begin
        A := F58.dep_005DFBF8(I);
        B := F58.dep_005DFBF8(J);
        if dep_0072C250(A, B) then
        begin
          A.F38.dep_0089DD90(B);
          B.F38.dep_0089DD90(A);
        end;
      end;
    for I := 0 to F98.FC - 1 do
      for J := I + 1 to F98.FC - 1 do
        if dep_0072CB98(F98.dep_007E60FC(I), F98.dep_007E60FC(J), F84) then
        begin
          F98.dep_007E60FC(I).F28.dep_00424BA4(F98.dep_007E60FC(J));
          F98.dep_007E60FC(I).F24.V38(F98.dep_007E60FC(J).F8);
          F98.dep_007E60FC(J).F28.dep_00424BA4(F98.dep_007E60FC(I));
          F98.dep_007E60FC(J).F24.V38(F98.dep_007E60FC(I).F8);
        end;
    for I := 0 to F98.FC - 1 do
    begin
      V.X := F98.dep_007E60FC(I).P10.X - (F60.V2C + 1) / 2;
      V.Y := 0;
      V.Z := F98.dep_007E60FC(I).P10.Z - (F60.V20 + 1) / 2;
      F98.dep_007E60FC(I).dep_007E4758(V);
      F98.dep_007E60FC(I).dep_007E4758(dep_004A368C(F98.dep_007E60FC(I).P10, F30));
    end;
  end;
end;
end.
