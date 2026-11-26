unit GB0059A32C;
interface
type
TV3 = record X, Y, Z: Single; end;
TC4 = record R, G, B, A: Single; end;
TH = procedure(X, Z: Single; var Y: Single) of object;
TTex = procedure(S, T: Single); stdcall;
PTex = ^TTex;
TG = class(TObject)
  procedure dep_0088F0F0(B: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088FC8C(A, B: Integer);
end;
TP1 = packed record
  Pad0: array[0..$64-1] of Byte;
  F64: TG;
  Pad1: array[0..$102-$68-1] of Byte;
  F102: Byte;
end;
TM3 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TC4;
end;
TM2 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TM3;
end;
TM1 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TM2;
end;
TM0 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TM1;
end;
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TM2;
  Pad1: array[0..$44-$1C-1] of Byte;
  F44: TM0;
  procedure dep_004EF810(const P: TP1);
  function dep_004EFAFC(const P: TP1): Boolean;
end;
TA0 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TQ;
end;
TA4 = class(TObject)
  procedure dep_00877478(const P: TP1);
  procedure dep_00877624(const P: TP1);
end;
TOb = class(TObject)
  function dep_00890D28: TV3;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA0;
  FA4: TA4;
  FA8: TH;
  FB0: TOb;
  FB4: TOb;
  FB8: Single;
  FBC: Single;
  FC0: Single;
  FC4: Single;
  FC8: Single;
  FCC: Single;
  FD0: Single;
  FD4: Single;
  FD8: TV3;
  FE4: TV3;
  FF0: Boolean;
  Pad1: array[0..2] of Byte;
  FF4: Single;
  FF8: TOb;
  FFC: TOb;
  F100: Boolean;
  Pad2: array[0..$10C-$101-1] of Byte;
  F10C: Boolean;
  Pad3: array[0..2] of Byte;
  F110: Single;
  procedure dep_0059B130(X, Z: Single; var Y: Single);
  procedure sub_0059A32C(const P1: TP1);
end;
function dep_004A2504(const A, B: TV3): TV3;
function dep_004A2338(const A, B: TV3): TV3;
function dep_004A31FC(const V: TV3): Single;
function dep_004A3308(const V: TV3): TV3;
procedure dep_004A2188(var V: TV3; X, Y, Z: Single);
function dep_004A3C30(const V: TV3; A: Single): TV3;
procedure dep_004A328C(var V: TV3);
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A2C00(const A, B: TV3; T: Single): TV3;
function dep_004A3910(const A, B: TV3): Single;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFD94(T: Cardinal); stdcall;
var
  dep_008FC6BC: Cardinal;
  dep_008FBB5C: ^Integer;

implementation
procedure TG.dep_0088F0F0(B: Byte); begin end;
procedure TG.dep_0088FB78(A, B: Byte); begin end;
procedure TG.dep_0088FC8C(A, B: Integer); begin end;
procedure TQ.dep_004EF810(const P: TP1); begin end;
function TQ.dep_004EFAFC(const P: TP1): Boolean; begin Result := False; end;
procedure TA4.dep_00877478(const P: TP1); begin end;
procedure TA4.dep_00877624(const P: TP1); begin end;
function TOb.dep_00890D28: TV3; begin end;
procedure TX.dep_0059B130(X, Z: Single; var Y: Single); begin end;
function dep_004A2504(const A, B: TV3): TV3; begin end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
function dep_004A31FC(const V: TV3): Single; begin Result := 0; end;
function dep_004A3308(const V: TV3): TV3; begin end;
procedure dep_004A2188(var V: TV3; X, Y, Z: Single); begin end;
function dep_004A3C30(const V: TV3; A: Single): TV3; begin end;
procedure dep_004A328C(var V: TV3); begin end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
function dep_004A2C00(const A, B: TV3; T: Single): TV3; begin end;
function dep_004A3910(const A, B: TV3): Single; begin Result := 0; end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFD94(T: Cardinal); stdcall; begin end;
procedure TX.sub_0059A32C(const P1: TP1);
var
  I: Integer;
  M: TH;
  V10: TV3;
  V1C: TV3;
  V28: TV3;
  V34: TV3;
  V40: TV3;
  Dir: TV3;
  Up: TV3;
  Q0: TV3;
  Q1: TV3;
  Q2: TV3;
  Q3: TV3;
  Q4: TV3;
  Q5: TV3;
  Q6: TV3;
  Q7: TV3;
  Q8: TV3;
  Q9: TV3;
  VDC: TV3;
  VE8: TV3;
  C: TC4;
  J: Integer;
begin
  if P1.F102 <> 0 then
    Exit;
  if Assigned(FA8) then
    M := FA8
  else
    M := dep_0059B130;
  Dir := dep_004A2504(FB4.dep_00890D28, FB0.dep_00890D28);
  FD8 := FB0.dep_00890D28;
  FE4 := FB4.dep_00890D28;
  if dep_004A31FC(Dir) > 1E-5 then
    Dir := dep_004A3308(Dir)
  else
  begin
    Dir := dep_004A3308(dep_004A2504(FFC.dep_00890D28, FF8.dep_00890D28));
    FD8 := FF8.dep_00890D28;
    FE4 := FFC.dep_00890D28;
    if dep_004A31FC(Dir) < 1E-5 then
    begin
      dep_004A2188(Dir, 0, 0, 1);
      dep_004A2188(FE4, 0, 0, 1);
      dep_004A2188(FD8, 0, 0, 0);
    end;
  end;
  Dir.Y := 0;
  Up := Dir;
  Up := dep_004A3C30(Up, -Pi / 2);
  dep_004A328C(Dir);
  dep_004A328C(Up);
  if F100 or (FA0 = nil) then
  begin
    V10 := dep_004A368C(Dir, FD4);
    V1C := dep_004A368C(Dir, FD0);
    V28 := dep_004A368C(Up, FC8);
    V34 := dep_004A368C(Up, FC0);
    V40 := dep_004A368C(Up, FC4);
    Up := dep_004A368C(Up, FB8);
    Dir := dep_004A368C(Dir, FBC);
    Q0 := dep_004A2338(FB0.dep_00890D28, V34);
    Q2 := dep_004A2338(FB4.dep_00890D28, V28);
    Q3 := dep_004A2338(FB4.dep_00890D28, Up);
    Q3 := dep_004A2504(Q3, V10);
    Q4 := dep_004A2338(FB4.dep_00890D28, Dir);
    Q5 := dep_004A2504(FB4.dep_00890D28, Up);
    Q5 := dep_004A2504(Q5, V10);
    Q6 := dep_004A2504(FB4.dep_00890D28, V28);
    Q8 := dep_004A2504(FB0.dep_00890D28, V34);
    Q9 := dep_004A2338(FB0.dep_00890D28, V1C);
    Q1 := dep_004A2C00(FB0.dep_00890D28, FB4.dep_00890D28, 0.5);
    Q7 := Q1;
    Q1 := dep_004A2338(Q1, V40);
    Q7 := dep_004A2504(Q7, V40);
    FA4.dep_00877478(P1);
    dep_004AFC6C(3);
    if FF0 then
    begin
      Q9.Y := FF4;
      dep_004AFE9C(@Q9);
      Q0.Y := FF4;
      dep_004AFE9C(@Q0);
      Q1.Y := FF4;
      dep_004AFE9C(@Q1);
      Q2.Y := FF4;
      dep_004AFE9C(@Q2);
      Q3.Y := FF4;
      dep_004AFE9C(@Q3);
      Q4.Y := FF4;
      dep_004AFE9C(@Q4);
      Q5.Y := FF4;
      dep_004AFE9C(@Q5);
      Q6.Y := FF4;
      dep_004AFE9C(@Q6);
      Q7.Y := FF4;
      dep_004AFE9C(@Q7);
      Q8.Y := FF4;
      dep_004AFE9C(@Q8);
    end
    else
    begin
      M(Q9.X, -Q9.Z, Q9.Y);
      dep_004AFE9C(@Q9);
      M(Q0.X, -Q0.Z, Q0.Y);
      dep_004AFE9C(@Q0);
      M(Q1.X, -Q1.Z, Q1.Y);
      dep_004AFE9C(@Q1);
      M(Q2.X, -Q2.Z, Q2.Y);
      dep_004AFE9C(@Q2);
      M(Q3.X, -Q3.Z, Q3.Y);
      dep_004AFE9C(@Q3);
      M(Q4.X, -Q4.Z, Q4.Y);
      dep_004AFE9C(@Q4);
      M(Q5.X, -Q5.Z, Q5.Y);
      dep_004AFE9C(@Q5);
      M(Q6.X, -Q6.Z, Q6.Y);
      dep_004AFE9C(@Q6);
      M(Q7.X, -Q7.Z, Q7.Y);
      dep_004AFE9C(@Q7);
      M(Q8.X, -Q8.Z, Q8.Y);
      dep_004AFE9C(@Q8);
    end;
    dep_004AFE9C(@Q9);
    dep_004AFCD4;
    FA4.dep_00877624(P1);
  end
  else
  begin
    VDC := dep_004A368C(Up, FCC / 2);
    VE8 := dep_004A368C(Dir, dep_004A3910(FB4.dep_00890D28, FB0.dep_00890D28));
    FA0.F18.dep_004EF810(P1);
    if F10C then
    begin
      P1.F64.dep_0088F0F0(2);
      P1.F64.dep_0088F0F0(0);
      P1.F64.dep_0088FB78(6, 7);
      P1.F64.dep_0088FC8C($408, $1602);
      if FA0.F18.F44 <> nil then
        C := FA0.F18.F44.F18.F18.F1C.F18
      else
        C := FA0.F18.F18.F1C.F18;
      C.A := C.A * F110;
      dep_004AFCA4(@C);
    end;
    repeat
      for I := 0 to 3 do
      begin
        Q0 := dep_004A2504(FD8, VDC);
        Q0 := dep_004A2338(Q0, dep_004A368C(VDC, I * 2 / 4));
        Q1 := dep_004A2338(Q0, dep_004A368C(VDC, 0.5));
        if FF0 then
        begin
          Q0.Y := FF4;
          Q1.Y := FF4;
        end
        else
        begin
          M(Q0.X, -Q0.Z, Q0.Y);
          M(Q1.X, -Q1.Z, Q1.Y);
        end;
        dep_004AFC6C(5);
        dep_004AFD94(dep_008FC6BC);
        TTex(dep_008FBB5C^ + 0)((I + 1) / 4, 0);
        dep_004AFE9C(@Q1);
        TTex(dep_008FBB5C^ + 0)(I / 4, 0);
        dep_004AFE9C(@Q0);
        for J := 0 to 3 do
        begin
          Q2 := dep_004A2338(Q1, dep_004A368C(VE8, 0.25));
          Q3 := dep_004A2338(Q0, dep_004A368C(VE8, 0.25));
          if FF0 then
          begin
            Q2.Y := FF4;
            Q3.Y := FF4;
          end
          else
          begin
            M(Q2.X, -Q2.Z, Q2.Y);
            M(Q3.X, -Q3.Z, Q3.Y);
          end;
          TTex(dep_008FBB5C^ + 0)((I + 1) / 4, (J + 1) / 4);
          dep_004AFE9C(@Q2);
          TTex(dep_008FBB5C^ + 0)(I / 4, (J + 1) / 4);
          dep_004AFE9C(@Q3);
          Q0 := Q3;
          Q1 := Q2;
        end;
        dep_004AFCD4;
      end;
    until not FA0.F18.dep_004EFAFC(P1);
  end;
end;
end.
