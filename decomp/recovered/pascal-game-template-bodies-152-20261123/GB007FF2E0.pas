unit GB007FF2E0;
interface
uses GC007FF2E0;
type
TVec = record X, Y, Z, W: Single; end;
PVecArr = ^TVecArr;
TVecArr = array[0..65535] of TVec;
PSingleArr = ^TSingleArr;
TSingleArr = array[0..65535] of Single;
TRS = class(TObject)
  Pad0: array[0..$8C-4-1] of Byte;
  F8C: set of 0..15;
  Pad1: array[0..$114-$8E-1] of Byte;
  F114: Boolean;
  procedure dep_0088FAF8(V: Boolean);
  procedure dep_0088F148(V: Byte);
  procedure dep_0088F0F0(V: Byte);
end;
TR = packed record
  Pad0: array[0..8-1] of Byte;
  F8: TVec;
  Pad1: array[0..$28-$18-1] of Byte;
  F28: TVec;
  Pad2: array[0..$64-$38-1] of Byte;
  F64: TRS;
end;
TP007FF2E0 = class(TObject)
  function dep_004CA428: TVec;
  procedure Render(const P1: TR; P2: Byte; P3: Byte); virtual;
end;
TS = class(TP007FF2E0)
  Pad0: array[0..$58-4-1] of Byte;
  F58: Pointer;
  Pad1: array[0..$A0-$5C-1] of Byte;
  FA0: PSingleArr;
  FA4: PSingleArr;
  FA8: PVecArr;
  FAC: PVecArr;
  FB0: Integer;
  Pad2: array[0..$B8-$B4-1] of Byte;
  FB8: Single;
  FBC: Single;
  Pad3: array[0..$CC-$C0-1] of Byte;
  FCC: TP007FF2E0;
  FD0: TP007FF2E0;
  procedure dep_007FFA68(S: TRS);
  procedure Render(const P1: TR; P2: Byte; P3: Byte); override;
end;
function dep_004A257C(const A, B: TVec): TVec;
function dep_004A357C(const A: TVec): TVec;
procedure dep_004A3418(var A: TVec);
function dep_004A2A94(const A, B: TVec): TVec;
function dep_004A34A0(const A: TVec): TVec;
function dep_004A3224(const A: TVec): Single;
function dep_004A7B80(A, B: Single): Single;
procedure dep_004A28D4(const A, B: TVec; X, Y: Single; var R: TVec);
procedure dep_004AFC6C(Mode: Cardinal); stdcall;
procedure dep_004AFCA4(V: Pointer); stdcall;
procedure dep_004AFE9C(V: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
procedure U(const X);
implementation
procedure TRS.dep_0088FAF8(V: Boolean); begin end;
procedure TRS.dep_0088F148(V: Byte); begin end;
procedure TRS.dep_0088F0F0(V: Byte); begin end;
function TP007FF2E0.dep_004CA428: TVec; begin end;
procedure TP007FF2E0.Render(const P1: TR; P2: Byte; P3: Byte); begin end;
procedure TS.dep_007FFA68(S: TRS); begin end;
function dep_004A257C(const A, B: TVec): TVec; begin end;
function dep_004A357C(const A: TVec): TVec; begin end;
procedure dep_004A3418(var A: TVec); begin end;
function dep_004A2A94(const A, B: TVec): TVec; begin end;
function dep_004A34A0(const A: TVec): TVec; begin end;
function dep_004A3224(const A: TVec): Single; begin Result := 0; end;
function dep_004A7B80(A, B: Single): Single; begin Result := 0; end;
procedure dep_004A28D4(const A, B: TVec; X, Y: Single; var R: TVec); begin end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFCA4(V: Pointer); stdcall; begin end;
procedure dep_004AFE9C(V: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure U(const X); begin end;
procedure TS.Render(const P1: TR; P2: Byte; P3: Byte);
var
  Scale: Single;
  Dir: TVec;
  Rel: TVec;
  procedure dep_007FF020;
  begin
    U(Scale); U(Self); U(Dir);
  end;
  function dep_007FF218(const A: TVec; B: Boolean): TVec;
  begin
    U(Rel); U(Self);
  end;
var
  H: Single;
  Other: Integer;
  Lit: ByteBool;
  S8: Boolean;
  S2: Boolean;
  I, J, Off: Integer;
  D: TVec;
  N1, N2, N3: TVec;
begin
  if (FCC <> nil) and (FBC > FB8) then
  begin
    if (F58 = nil) and (FD0 <> nil) then
    begin
      D := dep_004A257C(FCC.dep_004CA428, FD0.dep_004CA428);
      Rel := dep_004A257C(P1.F8, FD0.dep_004CA428);
    end
    else
    begin
      D := dep_004A257C(FCC.dep_004CA428, dep_004CA428);
      Rel := dep_004A257C(P1.F8, dep_004CA428);
    end;
    N1 := dep_004A357C(Rel);
    dep_004A3418(N1);
    N2 := dep_004A2A94(P1.F28, N1);
    dep_004A3418(N2);
    N3 := dep_004A2A94(N1, N2);
    dep_004A3418(N3);
    Scale := 1 / (FBC - FB8);
    Dir := dep_004A34A0(D);
    Lit := P1.F64.F114;
    S8 := 8 in P1.F64.F8C;
    S2 := 2 in P1.F64.F8C;
    P1.F64.dep_0088FAF8(False);
    P1.F64.dep_0088F148(8);
    P1.F64.dep_0088F0F0(2);
    dep_007FFA68(P1.F64);
    for I := 0 to 13 do
    begin
      if I < 5 then
        H := Sqrt(I * 0.2) * FB8
      else
        H := (FBC - FB8) * (I - 5.1) * (1 / 6.9) + FB8;
      H := dep_004A7B80(dep_004A3224(Rel), H);
      Off := (I and 1) * (FB0 + 1);
      Other := (FB0 + 1) - Off;
      for J := 0 to FB0 do
      begin
        dep_004A28D4(N2, N3, FA0^[J] * H, FA4^[J] * H, FA8^[Off + J]);
        if I < 13 then
          FAC^[Off + J] := dep_007FF218(FA8^[Off + J], I <= 7);
        if I = 0 then Break;
      end;
      if I > 1 then
      begin
        if I = 13 then
        begin
          dep_004AFC6C(8);
          for J := FB0 downto 0 do
          begin
            dep_004AFCA4(@FAC^[Other + J]);
            dep_004AFE9C(@FA8^[Other + J]);
            dep_004AFCA4(@dep_008F58BC);
            dep_004AFE9C(@FA8^[Off + J]);
          end;
          dep_004AFCD4;
        end
        else
        begin
          dep_004AFC6C(8);
          for J := FB0 downto 0 do
          begin
            dep_004AFCA4(@FAC^[Other + J]);
            dep_004AFE9C(@FA8^[Other + J]);
            dep_004AFCA4(@FAC^[Off + J]);
            dep_004AFE9C(@FA8^[Off + J]);
          end;
          dep_004AFCD4;
        end;
      end
      else if I = 1 then
      begin
        dep_004AFC6C(6);
        dep_004AFCA4(@FAC^[Other]);
        dep_004AFE9C(@FA8^[Other]);
        for J := FB0 + Off downto Off do
        begin
          dep_004AFCA4(@FAC^[J]);
          dep_004AFE9C(@FA8^[J]);
        end;
        dep_004AFCD4;
      end;
    end;
    if not S2 then P1.F64.dep_0088F148(2);
    if S8 then P1.F64.dep_0088F0F0(8);
    P1.F64.dep_0088FAF8(Lit);
  end;
  inherited Render(P1, P2, P3);
end;
end.
