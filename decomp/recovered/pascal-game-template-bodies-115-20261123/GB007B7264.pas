unit GB007B7264;
interface
type
TAff = record X, Y, Z: Single; end;
TFCC2 = class(TObject)
  function dep_007D1E20: Integer;
  procedure dep_007D5A8C(I: Integer);
  procedure dep_007D5A40(const V: TAff);
  procedure dep_007D223C;
end;
TCell = class(TObject)
  Pad: array[0..$CC-5] of Byte;
  FCC: TFCC2;
end;
TElem = class(TObject)
  Pad: array[0..$CC-5] of Byte;
  FCC: TFCC2;
  function dep_007C7E80: Integer;
end;
TElArr = array[0..10000] of TElem;
TF190 = class(TObject)
  F4: Integer;
  F8: ^TElArr;
  FC: Integer;
  procedure v0; virtual;
  procedure v4; virtual;
  procedure v8(P: Integer); virtual;
  procedure dep_0089DEC0(I, J: Integer);
end;
TF14 = class(TObject)
  Pad: array[0..$3C-5] of Byte;
  F3C, F40, F44, F48: Integer;
  function dep_007C126C(A, B: Integer): TCell;
end;
TF18 = class(TObject)
  function dep_0078EE24: Single;
end;
TF4 = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: TF18;
end;
TG6C = class(TObject)
  function dep_00732BDC(P: TObject): Boolean;
end;
TGame = class(TObject)
  Pad: array[0..$6C-5] of Byte;
  F6C: TG6C;
end;
TG = class(TObject)
  F4: TF4;
  F8, FC, F10: Integer;
  F14: TF14;
  Pad: array[0..$64-$18-1] of Byte;
  F64, F70: TAff;
  Pad2: array[0..$88-$7C-1] of Byte;
  F88, F8C, F90, F94: Single;
  F98: Boolean;
  F9C: Single;
  FA0, FA1, FA2, FA3, FA4: Boolean;
  FA8: Integer;
  Pad3: array[0..$BD-$AC-1] of Byte;
  FBD: Boolean;
  Pad4: array[0..$C8-$BE-1] of Byte;
  FC8: Boolean;
  Pad5: array[0..$190-$C9-1] of Byte;
  F190: TF190;
  function dep_007B1F4C: Integer;
  function dep_007B55D0(const A, B: TAff; S: Single): Boolean;
  function dep_007B5434(const A, B: TAff; S1, S2: Single): TAff;
  procedure sub_007B7264;
end;
var
  dep_008FC414: ^TGame;
  dep_008FA5C8: Single;
function dep_004A698C(A: Single): Integer;
function dep_004A3C30(const V: TAff; A: Single): TAff;
function dep_004A368C(const A: TAff; S: Single): TAff;
function dep_004A2338(const A, B: TAff): TAff;
function dep_004A64B8(A: Extended): Extended;
procedure dep_004A2188(var R: TAff; X, Y, Z: Single);
procedure dep_004A328C(var A: TAff);
function dep_004A3308(const A: TAff): TAff;
function dep_004A3564(const A: TAff): TAff;
function dep_004A2504(const A, B: TAff): TAff;
function dep_004A31FC(const A: TAff): Single;
function dep_004A2C00(const A, B: TAff; T: Single): TAff;
implementation
function TFCC2.dep_007D1E20: Integer; begin Result := 0; end;
procedure TFCC2.dep_007D5A8C(I: Integer); begin end;
procedure TFCC2.dep_007D5A40(const V: TAff); begin end;
procedure TFCC2.dep_007D223C; begin end;
function TElem.dep_007C7E80: Integer; begin Result := 0; end;
procedure TF190.v0; begin end;
procedure TF190.v4; begin end;
procedure TF190.v8(P: Integer); begin end;
procedure TF190.dep_0089DEC0(I, J: Integer); begin end;
function TF14.dep_007C126C(A, B: Integer): TCell; begin Result := nil; end;
function TF18.dep_0078EE24: Single; begin Result := 0; end;
function TG6C.dep_00732BDC(P: TObject): Boolean; begin Result := False; end;
function TG.dep_007B1F4C: Integer; begin Result := 0; end;
function TG.dep_007B55D0(const A, B: TAff; S: Single): Boolean; begin Result := False; end;
function TG.dep_007B5434(const A, B: TAff; S1, S2: Single): TAff; begin end;
function dep_004A698C(A: Single): Integer; begin Result := 0; end;
function dep_004A3C30(const V: TAff; A: Single): TAff; begin end;
function dep_004A368C(const A: TAff; S: Single): TAff; begin end;
function dep_004A2338(const A, B: TAff): TAff; begin end;
function dep_004A64B8(A: Extended): Extended; begin Result := 0; end;
procedure dep_004A2188(var R: TAff; X, Y, Z: Single); begin end;
procedure dep_004A328C(var A: TAff); begin end;
function dep_004A3308(const A: TAff): TAff; begin end;
function dep_004A3564(const A: TAff): TAff; begin end;
function dep_004A2504(const A, B: TAff): TAff; begin end;
function dep_004A31FC(const A: TAff): Single; begin Result := 0; end;
function dep_004A2C00(const A, B: TAff; T: Single): TAff; begin end;

procedure TG.sub_007B7264;
var S0, S4, S8, SC, S10: Single; I14, I18: Integer; S1C: Single; Zq1, Zq2, Zq3, Zq4, Zq5, Zq6, Zq7, Z20: Single; S24: Single;
  Z28, Z2C, Z30, Z34, Z38, Z3C, Z40, Z44, Z48: Single;
  I4C, I50, N54: Integer;
  V60, V6C, V78, V84, V90, V9C, VA8, VB4, VC0: TAff;
  J, I, X: Integer;
begin
  if False then begin
    Zq1 := 0; Zq2 := 0; Zq3 := 0; Zq4 := 0; Zq5 := 0; Zq6 := 0; Zq7 := 0; Z20 := 0; Z28 := 0; Z2C := 0; Z30 := 0; Z34 := 0; Z38 := 0; Z3C := 0; Z40 := 0; Z44 := 0; Z48 := 0;
  end;
  if not dep_008FC414^.F6C.dep_00732BDC(Self) then Exit;
  FA8 := 0;
  FA4 := FA3;
  FC8 := False;
  if FA4 then begin
    J := 1;
    N54 := 0;
    while dep_007B1F4C > N54 do begin
      Inc(J);
      N54 := N54 + dep_004A698C(2 * Pi * F8C * J / F88);
    end;
    S0 := J * F8C;
    N54 := dep_004A698C(2 * Pi * S0 / F88);
    for I50 := 0 to N54 - 1 do begin
      V9C := dep_004A2338(dep_004A368C(dep_004A3C30(F70, I50 * (2 * Pi) / N54), S0), F64);
      if not dep_007B55D0(F64, V9C, 0.5) then begin
        FA4 := False;
        Break;
      end;
    end;
  end;
  if not FA4 then begin
    if FBD then
      dep_004A2188(F70, Cos(dep_004A64B8(F9C + 90)), 0, -Sin(dep_004A64B8(F9C + 90)));
    dep_004A328C(F70);
    V60 := dep_004A3308(dep_004A3C30(F70, 1.5707963705062866));
    V6C := dep_004A3308(dep_004A3C30(F70, -1.5707963705062866));
    with F14 do begin
      I14 := F3C;
      I18 := F40;
      I := F48;
      J := F44;
    end;
    S1C := (I14 + I18) / 2;
    VA8 := F64;
    SC := (J - I + 1) * F8C;
    VB4 := dep_007B5434(F64, dep_004A3564(F70), SC * 2, dep_008FA5C8);
    S4 := dep_004A31FC(dep_004A2504(F64, VB4));
    VC0 := dep_007B5434(F64, F70, SC * 2, dep_008FA5C8);
    S8 := dep_004A31FC(dep_004A2504(F64, VC0));
    if not (S4 > SC) then begin
      if not (S8 + S4 > SC) then begin
        SC := S8 + S4;
        VA8 := VC0;
      end else
        VA8 := dep_004A2338(F64, dep_004A368C(F70, SC - S4 - dep_008FA5C8));
      FC8 := True;
    end;
    S10 := SC / (J - I + 1);
    for I := I to J do begin
      S24 := I * S10;
      V90 := dep_004A2338(VA8, dep_004A368C(dep_004A3564(F70), S24));
      if S1C * F88 > 0.5 then begin
        V78 := dep_007B5434(V90, V60, S1C * F88, dep_008FA5C8);
        V84 := dep_007B5434(V90, V6C, S1C * F88, dep_008FA5C8);
      end else begin
        V78 := dep_004A2338(V90, dep_004A368C(V60, S1C * F88));
        V84 := dep_004A2338(V90, dep_004A368C(V6C, S1C * F88));
      end;
      for X := I14 to I18 do
        if F14.dep_007C126C(I, X) <> nil then begin
          if I18 - I14 <> 0 then
            V9C := dep_004A2C00(V84, V78, (I18 - X) / (I18 - I14))
          else
            V9C := dep_004A2C00(V84, V78, 0.5);
          V9C.Y := 0;
          if F98 then begin
            V9C.X := (F4.F18.dep_0078EE24 - 0.5) * 2 * F90 + V9C.X;
            V9C.Z := (F4.F18.dep_0078EE24 - 0.5) * 2 * F94 + V9C.Z;
          end;
          with F14.dep_007C126C(I, X).FCC do begin
            if dep_007D1E20 > 0 then dep_007D5A8C(dep_007D1E20 - 1);
            dep_007D5A40(V9C);
            dep_007D223C;
          end;
        end;
    end;
  end else begin
    F190.v8(F10);
    for I := 0 to F190.FC - 2 do
      for X := I + 1 to F190.FC - 1 do
        if F190.F8^[I].dep_007C7E80 >= 500 then begin
          if F190.F8^[X].dep_007C7E80 < F190.F8^[I].dep_007C7E80 then F190.dep_0089DEC0(I, X);
        end else if F190.F8^[X].dep_007C7E80 < 500 then
          if F190.F8^[X].dep_007C7E80 > F190.F8^[I].dep_007C7E80 then F190.dep_0089DEC0(I, X);
    I := dep_007B1F4C - 1;
    if (I >= 1) and (F190.F8^[I].dep_007C7E80 >= 500) then Dec(I);
    J := 1;
    N54 := 0;
    while I > N54 do begin
      Inc(J);
      N54 := N54 + dep_004A698C(2 * Pi * F8C * J / F88);
    end;
    for I4C := 1 to J do begin
      S0 := I4C * F8C;
      N54 := dep_004A698C(2 * Pi * S0 / F88);
      for I50 := 0 to N54 - 1 do begin
        V9C := dep_004A2338(dep_004A368C(dep_004A3C30(F70, I50 * (2 * Pi) / N54), S0), F64);
        V9C.Y := 0;
        if F98 then
          dep_004A2188(V9C, (F4.F18.dep_0078EE24 - 0.5) * 2 * F90 + V9C.X, V9C.Y, (F4.F18.dep_0078EE24 - 0.5) * 2 * F94 + V9C.Z);
        with F190.F8^[I].FCC do begin
          if dep_007D1E20 > 0 then dep_007D5A8C(dep_007D1E20 - 1);
          dep_007D5A40(V9C);
          dep_007D223C;
        end;
        Dec(I);
        if I < 0 then Break;
      end;
      if I < 0 then Break;
    end;
    if F190.F8^[dep_007B1F4C - 1].dep_007C7E80 >= 500 then begin
      V9C := F64;
      V9C.Y := 0;
      if F98 then
        dep_004A2188(V9C, (F4.F18.dep_0078EE24 - 0.5) * 2 * F90 + V9C.X, V9C.Y, (F4.F18.dep_0078EE24 - 0.5) * 2 * F94 + V9C.Z);
      with F190.F8^[dep_007B1F4C - 1].FCC do begin
        if dep_007D1E20 > 0 then dep_007D5A8C(dep_007D1E20 - 1);
        dep_007D5A40(V9C);
        dep_007D223C;
      end;
    end;
  end;
end;
end.
