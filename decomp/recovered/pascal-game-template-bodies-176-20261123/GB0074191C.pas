unit GB0074191C;
interface
type
  TBtn = (b0, b1, b2);
  TSh = set of (s0, s1, s2, s3, s4, s5, s6);
  TH = class(TObject)
    function dep_00776040(V: Integer): Single;
    function dep_00776118(V: Integer): Single;
  end;
  TG = class(TObject)
    FPad: array[0..173] of Integer;
    F2BC: TH;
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
    procedure V38; virtual;
    procedure V39; virtual;
    procedure V40; virtual;
    procedure V41; virtual;
    procedure V42; virtual;
    procedure V43; virtual;
    procedure V44; virtual;
    procedure V45; virtual;
    procedure V46; virtual;
    procedure V47; virtual;
    procedure V48; virtual;
    procedure V49; virtual;
    procedure V50; virtual;
    procedure V51; virtual;
    procedure V52; virtual;
    procedure V53; virtual;
    procedure V54; virtual;
    procedure V55; virtual;
    procedure V56; virtual;
    procedure V57; virtual;
    procedure V58; virtual;
    procedure V59; virtual;
    procedure V60; virtual;
    procedure V61; virtual;
    procedure V62; virtual;
    procedure V63; virtual;
    procedure V64; virtual;
    procedure V65; virtual;
    procedure V66; virtual;
    procedure V67; virtual;
    procedure V68; virtual;
    procedure V69; virtual;
    procedure V70; virtual;
    procedure V71; virtual;
    procedure V72(P: Integer; Button: TBtn; Shift: TSh; X, Y: Integer); virtual;
    procedure dep_007704C8;
    procedure dep_0076CD04(A: Integer; Button: TBtn; Shift: TSh; X, Y: Integer);
  end;
  TC005A2184 = class(TObject)
    class procedure dep_005A24B4(W: Word);
  end;
  TRec = record A, B, C: Integer; end;
  TF = class(TObject)
    FPad: array[0..35] of Integer;
    F94, F98: Integer;
    FPad2: array[0..9] of Integer;
    FC4: TRec;
  end;
  TX = class(TObject)
    F4: TF;
    FPad: array[0..50] of Integer;
    FD4: Byte;
    FPad2: array[0..46] of Byte;
    F104: Byte;
    FPad3: array[0..14] of Byte;
    F114: TSh;
    FPad4: array[0..19] of Byte;
    F129: Byte;
    function dep_007406D0: TG;
    function dep_007413D0: Boolean;
    procedure dep_007413D4(V: Byte);
    procedure dep_00741494(V: Byte);
    procedure dep_007414D4(const R: TRec);
    procedure dep_00741538(V: Byte);
    procedure dep_007415B4(P: Integer; Shift: TSh; X, Y: Integer);
    procedure dep_0074209C(const R: TRec; A, B: Integer);
    procedure dep_007422B8(V: Byte);
    procedure dep_00742918;
    procedure M(P: Integer; Button: TBtn; Shift: TSh; X, Y: Integer);
  end;
function dep_004A6A5C(V: Single): Integer;
implementation
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
function TH.dep_00776040(V: Integer): Single; begin Result := 0; end;
function TH.dep_00776118(V: Integer): Single; begin Result := 0; end;
procedure TG.V0; begin end;
procedure TG.V1; begin end;
procedure TG.V2; begin end;
procedure TG.V3; begin end;
procedure TG.V4; begin end;
procedure TG.V5; begin end;
procedure TG.V6; begin end;
procedure TG.V7; begin end;
procedure TG.V8; begin end;
procedure TG.V9; begin end;
procedure TG.V10; begin end;
procedure TG.V11; begin end;
procedure TG.V12; begin end;
procedure TG.V13; begin end;
procedure TG.V14; begin end;
procedure TG.V15; begin end;
procedure TG.V16; begin end;
procedure TG.V17; begin end;
procedure TG.V18; begin end;
procedure TG.V19; begin end;
procedure TG.V20; begin end;
procedure TG.V21; begin end;
procedure TG.V22; begin end;
procedure TG.V23; begin end;
procedure TG.V24; begin end;
procedure TG.V25; begin end;
procedure TG.V26; begin end;
procedure TG.V27; begin end;
procedure TG.V28; begin end;
procedure TG.V29; begin end;
procedure TG.V30; begin end;
procedure TG.V31; begin end;
procedure TG.V32; begin end;
procedure TG.V33; begin end;
procedure TG.V34; begin end;
procedure TG.V35; begin end;
procedure TG.V36; begin end;
procedure TG.V37; begin end;
procedure TG.V38; begin end;
procedure TG.V39; begin end;
procedure TG.V40; begin end;
procedure TG.V41; begin end;
procedure TG.V42; begin end;
procedure TG.V43; begin end;
procedure TG.V44; begin end;
procedure TG.V45; begin end;
procedure TG.V46; begin end;
procedure TG.V47; begin end;
procedure TG.V48; begin end;
procedure TG.V49; begin end;
procedure TG.V50; begin end;
procedure TG.V51; begin end;
procedure TG.V52; begin end;
procedure TG.V53; begin end;
procedure TG.V54; begin end;
procedure TG.V55; begin end;
procedure TG.V56; begin end;
procedure TG.V57; begin end;
procedure TG.V58; begin end;
procedure TG.V59; begin end;
procedure TG.V60; begin end;
procedure TG.V61; begin end;
procedure TG.V62; begin end;
procedure TG.V63; begin end;
procedure TG.V64; begin end;
procedure TG.V65; begin end;
procedure TG.V66; begin end;
procedure TG.V67; begin end;
procedure TG.V68; begin end;
procedure TG.V69; begin end;
procedure TG.V70; begin end;
procedure TG.V71; begin end;
procedure TG.V72(P: Integer; Button: TBtn; Shift: TSh; X, Y: Integer); begin end;
procedure TG.dep_007704C8; begin end;
procedure TG.dep_0076CD04(A: Integer; Button: TBtn; Shift: TSh; X, Y: Integer); begin end;
class procedure TC005A2184.dep_005A24B4(W: Word); begin end;
function TX.dep_007406D0: TG; begin Result := nil; end;
function TX.dep_007413D0: Boolean; begin Result := False; end;
procedure TX.dep_007413D4(V: Byte); begin end;
procedure TX.dep_00741494(V: Byte); begin end;
procedure TX.dep_007414D4(const R: TRec); begin end;
procedure TX.dep_00741538(V: Byte); begin end;
procedure TX.dep_007415B4(P: Integer; Shift: TSh; X, Y: Integer); begin end;
procedure TX.dep_0074209C(const R: TRec; A, B: Integer); begin end;
procedure TX.dep_007422B8(V: Byte); begin end;
procedure TX.dep_00742918; begin end;
procedure TX.M(P: Integer; Button: TBtn; Shift: TSh; X, Y: Integer);
begin
  F114 := Shift;
  dep_007406D0.V72(P, Button, Shift, X, Y);
  if Button = b1 then
  begin
    case F104 of
      5, 12:
        begin
          dep_007414D4(F4.FC4);
          dep_00741494(3);
          if F104 = 12 then
          begin
            dep_00741538(7);
            F104 := 0;
          end;
        end;
      1, 3:
        begin
          dep_0074209C(F4.FC4, F4.F94, F4.F98);
          if FD4 = 1 then dep_00742918;
          dep_007422B8(3);
          if F104 = 3 then F104 := 0;
        end;
      9:
        begin
          dep_00741538(8);
          F104 := 0;
        end;
      10:
        begin
          dep_00741538(7);
          F104 := 0;
        end;
      11:
        begin
          dep_00741538(8);
          dep_00741538(7);
          F104 := 0;
        end;
    end;
  end
  else if Button = b0 then
    if dep_007413D0 then dep_007413D4(3);
  dep_007415B4(P, Shift, X, Y);
  if F129 = 1 then
  begin
    case Button of
      b0: TC005A2184.dep_005A24B4(1);
      b1: TC005A2184.dep_005A24B4(2);
      b2: TC005A2184.dep_005A24B4(4);
    end;
    dep_007406D0.dep_007704C8;
  end
  else if F129 = 2 then
    dep_007406D0.dep_0076CD04(1, Button, Shift, dep_004A6A5C(dep_007406D0.F2BC.dep_00776040(X)), dep_004A6A5C(dep_007406D0.F2BC.dep_00776118(Y)));
  F129 := 0;
end;
end.