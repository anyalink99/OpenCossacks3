unit GB005911CC;
interface
uses GC005911CC;
type
TVec3 = record X, Y, Z: Single; end;
TWA = array of Word;
TT = class(TObject) Pad0: array[0..3] of Byte; F8: Double; end;
TP = class(TObject) Pad0: array[0..$10-5] of Byte; F10: Integer; F14, F18, F1C, F20: Single; Pad1: array[0..3] of Byte;
  F28, F2C: Single; Pad2: array[0..7] of Byte; F38: Single; Pad3: array[0..3] of Byte; F40: Single; end;
TB8 = class(TObject) function dep_00590364(W: Integer): TP; end;
TBC = class(TObject) Pad0: array[0..$C-5] of Byte; FC: Word; Pad1: array[0..9] of Byte; F18: TVec3; end;
TC0 = class(TObject) function dep_00872EC8: Word;
  function dep_00872DBC: Single; end;
TA0 = class(TObject) procedure dep_004EF2C0(X: Integer); end;
T44 = class(TObject) procedure dep_00890D00(const V: TVec3); end;
TBase = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12(P: TT); virtual;
  procedure V13; virtual;
  procedure V14(B: Boolean); virtual;
end;
TQ = class(TBase) Pad0: array[0..$44-5] of Byte; F44: T44; Pad1: array[0..$64-$48-1] of Byte; F64: Boolean;
  Pad2: array[0..$A0-$65-1] of Byte; FA0: TA0; Pad3: array[0..3] of Byte; FA8: Boolean; Pad4: array[0..$BC-$A9-1] of Byte;
  FBC, FC0: Single;
  procedure dep_005909D4(B: Boolean);
  procedure dep_005909DC(F: Single);
  procedure dep_005909EC(F: Single);
  procedure dep_00590A0C(F: Single);
end;
TXCloudsBlock = class(TBase) Pad0: array[0..$A0-5] of Byte; FA0: Boolean; Pad1: array[0..2] of Byte; FA4: Single;
  Pad2: array[0..7] of Byte; FB0: Single; Pad3: array[0..3] of Byte; FB8: TB8; FBC: TBC; FC0: TC0; Pad4: array[0..$E0-$C4-1] of Byte;
  FE0: Double; Pad5: array[0..3] of Byte; FEC: array[0..3, 0..99] of TWA; F72C: array[0..9] of Word; F740: array[0..9] of Single;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TQ;
  procedure V12(P: TT); override;
end;
procedure dep_004A21A0(var D: TVec3; const S: TVec3);
function dep_004A2188(X, Y, Z: Single): TVec3;
procedure dep_004A328C(var V: TVec3);
procedure dep_004A35D4(var V: TVec3; F: Single);
function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A3308(const V: TVec3): TVec3;
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
procedure TBase.V00; begin end; procedure TBase.V01; begin end; procedure TBase.V02; begin end; procedure TBase.V03; begin end;
procedure TBase.V04; begin end; procedure TBase.V05; begin end; procedure TBase.V06; begin end; procedure TBase.V07; begin end;
procedure TBase.V08; begin end; procedure TBase.V09; begin end; procedure TBase.V10; begin end; procedure TBase.V11; begin end;
procedure TBase.V12(P: TT); begin end; procedure TBase.V13; begin end; procedure TBase.V14(B: Boolean); begin end;
function TB8.dep_00590364(W: Integer): TP; begin Result := nil; end;
function TC0.dep_00872EC8: Word; begin Result := 0; end;
function TC0.dep_00872DBC: Single; begin Result := 0; end;
procedure TA0.dep_004EF2C0(X: Integer); begin end;
procedure T44.dep_00890D00(const V: TVec3); begin end;
procedure TQ.dep_005909D4(B: Boolean); begin end;
procedure TQ.dep_005909DC(F: Single); begin end;
procedure TQ.dep_005909EC(F: Single); begin end;
procedure TQ.dep_00590A0C(F: Single); begin end;
function TXCloudsBlock.dep_004C9D90: Integer; begin Result := 0; end;
function TXCloudsBlock.dep_004C9D70(I: Integer): TQ; begin Result := nil; end;
procedure dep_004A21A0(var D: TVec3; const S: TVec3); begin end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A35D4(var V: TVec3; F: Single); begin end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure TXCloudsBlock.V12(P: TT);
var R: TP; B, T: Byte; W: Word; S: Single; K, I: Integer; Q: TQ; V, D, E: TVec3;
begin
  if FA0 then begin
    if FC0 <> nil then begin
      if FC0.dep_00872EC8 <> 12 then B := FC0.dep_00872EC8 div 3 else B := 0;
      S := FC0.dep_00872DBC;
    end else begin
      B := 0; S := 1;
    end;
    if FBC <> nil then begin
      W := FBC.FC;
      dep_004A21A0(V, FBC.F18);
      V.Y := 0;
      dep_004A328C(V);
    end else begin
      W := 40;
      V := dep_004A2188(1, 0, 0);
    end;
    dep_004A35D4(V, -FA4);
    T := W div 10;
    if P.F8 - FE0 > F740[T] * 10 / S / FB0 then begin
      FE0 := P.F8;
      for K := 0 to F72C[T] - 1 do begin
        if Length(FEC[B, W]) <> 0 then
          R := FB8.dep_00590364(FEC[B, W][Random(Length(FEC[B, W]))])
        else R := nil;
        if R <> nil then begin
          Q := nil;
          for I := 0 to dep_004C9D90 - 1 do
            if not dep_004C9D70(I).FA8 and not dep_004C9D70(I).F64 then begin
              Q := dep_004C9D70(I); Break;
            end;
          if Q <> nil then begin
            Randomize;
            Q.V14(True);
            Q.dep_005909D4(True);
            Q.FC0 := dep_004A2B6C(R.F1C, R.F20, Random);
            Q.FBC := dep_004A2B6C(R.F14, R.F18, Random);
            Q.FA0.dep_004EF2C0(R.F10);
            Q.dep_005909DC(dep_004A2B6C(R.F28, R.F2C, Random));
            Q.dep_005909EC(R.F38);
            Q.dep_00590A0C(R.F40);
            D := dep_004A3C30(dep_004A3308(V), dep_008F4BEC);
            dep_004A35D4(D, (Random - 0.5) * FA4 * 2);
            E := dep_004A2338(V, D);
            Q.F44.dep_00890D00(E);
          end;
        end;
      end;
    end;
    for I := dep_004C9D90 - 1 downto 0 do dep_004C9D70(I).V12(P);
  end;
end;
end.
