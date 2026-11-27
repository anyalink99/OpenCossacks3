unit GB00591534;
interface
uses GC00591534;
type
TVector = record X, Y, Z, W: Single; end;
TWArr = array of Word;
TPar = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: Integer;
  F14, F18, F1C, F20: Single;
  Pad1: array[$24..$27] of Byte;
  F28, F2C: Single;
  Pad2: array[$30..$37] of Byte;
  F38: Single;
  Pad3: array[$3C..$3F] of Byte;
  F40: Single;
end;
TLib = class(TObject)
  function dep_00590364(W: Integer): TPar;
end;
TSnd = class(TObject)
  function dep_00872EC8: Word;
  function dep_00872DBC: Double;
end;
TSrc = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: Word;
  Pad1: array[$E..$17] of Byte;
  F18: TVector;
end;
TA0 = class(TObject)
  procedure dep_004EF2C0(I: Integer);
end;
TF44 = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C, F20, F24: Single;
  procedure dep_00890D00(const V: TAff);
end;
TF48 = class(TObject)
  procedure dep_00890C10(A, B, C: Single);
end;
TEm = class(TObject)
  Pad0: array[4..$43] of Byte;
  F44: TF44;
  F48: TF48;
  Pad1: array[$4C..$63] of Byte;
  F64: Boolean;
  Pad2: array[$65..$9F] of Byte;
  FA0: TA0;
  Pad3: array[$A4..$A7] of Byte;
  FA8: Boolean;
  Pad4: array[$A9..$AB] of Byte;
  FAC: Single;
  FB0: Single;
  Pad5: array[$B4..$BB] of Byte;
  FBC: Single;
  FC0: Single;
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
  procedure V14(B: Boolean); virtual;
  procedure dep_005909D4(B: Boolean);
  procedure dep_005909DC(S: Single);
  procedure dep_005909EC(S: Single);
  procedure dep_00590A0C(S: Single);
end;
TX = class(TObject)
  Pad0: array[4..$A3] of Byte;
  FA4: Single;
  Pad1: array[$A8..$B7] of Byte;
  FB8: TLib;
  FBC: TSrc;
  FC0: TSnd;
  Pad2: array[$C4..$EB] of Byte;
  FEC: array[0..3] of array[0..99] of TWArr;
  F72C: array[0..15] of Word;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TEm;
  procedure sub_00591534;
end;
procedure dep_004A21A0(var V: TAff; const V4: TVector);
procedure dep_004A328C(var V: TAff);
procedure dep_004A2188(var V: TAff; X, Y, Z: Single);
procedure dep_004A35D4(var V: TAff; S: Single);
function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A3308(const V: TAff): TAff;
function dep_004A3C30(const V: TAff; S: Single): TAff;
function dep_004A2338(const A, B: TAff): TAff;
implementation
function TLib.dep_00590364(W: Integer): TPar; begin Result := nil; end;
function TSnd.dep_00872EC8: Word; begin Result := 0; end;
function TSnd.dep_00872DBC: Double; begin Result := 0; end;
procedure TA0.dep_004EF2C0(I: Integer); begin end;
procedure TF44.dep_00890D00(const V: TAff); begin end;
procedure TF48.dep_00890C10(A, B, C: Single); begin end;
procedure TEm.V0; begin end; procedure TEm.V1; begin end; procedure TEm.V2; begin end; procedure TEm.V3; begin end;
procedure TEm.V4; begin end; procedure TEm.V5; begin end; procedure TEm.V6; begin end; procedure TEm.V7; begin end;
procedure TEm.V8; begin end; procedure TEm.V9; begin end; procedure TEm.V10; begin end; procedure TEm.V11; begin end;
procedure TEm.V12; begin end; procedure TEm.V13; begin end;
procedure TEm.V14(B: Boolean); begin end;
procedure TEm.dep_005909D4(B: Boolean); begin end;
procedure TEm.dep_005909DC(S: Single); begin end;
procedure TEm.dep_005909EC(S: Single); begin end;
procedure TEm.dep_00590A0C(S: Single); begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TEm; begin Result := nil; end;
procedure dep_004A21A0(var V: TAff; const V4: TVector); begin end;
procedure dep_004A328C(var V: TAff); begin end;
procedure dep_004A2188(var V: TAff; X, Y, Z: Single); begin end;
procedure dep_004A35D4(var V: TAff; S: Single); begin end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function dep_004A3308(const V: TAff): TAff; begin end;
function dep_004A3C30(const V: TAff; S: Single): TAff; begin end;
function dep_004A2338(const A, B: TAff): TAff; begin end;
procedure TX.sub_00591534;
var
  P: TPar;
  B4: Byte;
  W6: Word;
  S8: record B: Byte; Z: Integer; end;
  V18, V24, V30: TAff;
  I, J, K: Integer;
  E: TEm;
  E1: TEm;
begin
  while False and (@P = nil) do ;
  if FC0 <> nil then
  begin
    if FC0.dep_00872EC8 <> 12 then
      B4 := FC0.dep_00872EC8 div 3
    else
      B4 := 0;
    FC0.dep_00872DBC;
  end
  else
    B4 := 0;
  if FBC <> nil then
  begin
    W6 := FBC.FC;
    dep_004A21A0(V18, FBC.F18);
    V18.Y := 0;
    dep_004A328C(V18);
  end
  else
  begin
    W6 := 40;
    dep_004A2188(V18, 1, 0, 0);
  end;
  dep_004A35D4(V18, -FA4);
  S8.B := W6 div 10;
  for I := 0 to dep_004C9D90 - 1 do
  begin
    E1 := dep_004C9D70(I);
    E1.dep_005909D4(False);
    E1.V14(False);
  end;
  for I := 0 to dep_004C9D90 - 1 do
    for J := 0 to F72C[S8.B] - 1 do
    begin
      if Length(FEC[B4][W6]) <> 0 then
        P := FB8.dep_00590364(FEC[B4][W6][Random(Length(FEC[B4][W6]))])
      else
        P := nil;
      if P <> nil then
      begin
        E := nil;
        for K := 0 to dep_004C9D90 - 1 do
          if not dep_004C9D70(K).FA8 and not dep_004C9D70(K).F64 then
          begin
            E := dep_004C9D70(K);
            Break;
          end;
        if E = nil then Exit; Self := Self; Self := Self; Self := Self;
        Randomize;
        E.V14(True);
        E.dep_005909D4(True);
        E.FC0 := dep_004A2B6C(P.F1C, P.F20, Random);
        E.FBC := dep_004A2B6C(P.F14, P.F18, Random);
        E.FA0.dep_004EF2C0(P.F10);
        E.dep_005909DC(dep_004A2B6C(P.F28, P.F2C, Random));
        E.dep_005909EC(P.F38);
        E.dep_00590A0C(P.F40);
        V24 := dep_004A3C30(dep_004A3308(V18), dep_008F4BEC);
        dep_004A35D4(V24, (Random - 0.5) * FA4 * 2);
        V30 := dep_004A2338(V18, V24);
        E.F44.dep_00890D00(V30);
        E.F44.F1C := E.F44.F1C + (Random - 0.5) * FBC.F18.X * FA4 * 2;
        E.F44.F24 := E.F44.F24 + (Random - 0.5) * FBC.F18.Z * FA4 * 2;
        E.F44.F20 := E.FAC;
        E.F48.dep_00890C10(E.F44.F1C, E.F44.F20 + E.FB0, E.F44.F24);
      end;
    end;
end;
end.