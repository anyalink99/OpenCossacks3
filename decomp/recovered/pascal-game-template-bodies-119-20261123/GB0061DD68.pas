unit GB0061DD68;
interface
uses GC0061DD68;
type
TVector = record X, Y, Z, W: Single; end;
TPT = record DeltaTime, NewTime: Double; end;
TE = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: TAff;
  procedure dep_00890CD0(const V: TVector);
end;
TOb = class(TObject)
  Pad0: array[4..$47] of Byte;
  F48: TE;
  F4C: TE;
  function dep_004CA4D8(const V: TVector): TVector;
  function dep_004CA4F8(const A: TAff): TAff;
end;
TP = class(TObject)
  function dep_004CA428: TVector;
end;
TQ = class(TObject)
  procedure dep_007CA310(O: TObject);
end;
TX = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: Single;
  F10: TAff;
  F1C: TAff;
  F28: Single;
  F2C: Single;
  F30: Byte;
  Pad1: array[$31..$33] of Byte;
  F34: TAff;
  F40: TAff;
  F4C: TP;
  F50: TObject;
  F54: TQ;
  F58: Single;
  function dep_004CC5C8: TOb;
  function dep_0061DCB4: TAff;
  procedure sub_0061DD68(const P: TPT);
end;
function dep_004A3B00(const A, B: TAff; T: Single): TVector;
function dep_004A215C(const V: TVector): TAff;
function dep_00510528(const A, B: TAff): TAff;
function dep_004A572C(const A, B: TAff): TVector;
procedure dep_004A7C6C(const A, B: TAff; const C: TVector; var R: TAff);
function dep_004A3264(const V: TAff): Single;
procedure dep_004A35D4(var V: TAff; S: Single);
function dep_004A3528(const A, B: TAff): Single;
function dep_004A6E64(V, Mn, Mx: Single): Single;
function dep_004A67B8(S: Single): Single;
function dep_004A2A60(const A, B: TAff): TAff;
function dep_004A29D0(const A, B: TAff): Single;
implementation
procedure TE.dep_00890CD0(const V: TVector); begin end;
function TOb.dep_004CA4D8(const V: TVector): TVector; begin end;
function TOb.dep_004CA4F8(const A: TAff): TAff; begin end;
function TP.dep_004CA428: TVector; begin end;
procedure TQ.dep_007CA310(O: TObject); begin end;
function TX.dep_004CC5C8: TOb; begin Result := nil; end;
function TX.dep_0061DCB4: TAff; begin end;
function dep_004A3B00(const A, B: TAff; T: Single): TVector; begin end;
function dep_004A215C(const V: TVector): TAff; begin end;
function dep_00510528(const A, B: TAff): TAff; begin end;
function dep_004A572C(const A, B: TAff): TVector; begin end;
procedure dep_004A7C6C(const A, B: TAff; const C: TVector; var R: TAff); begin end;
function dep_004A3264(const V: TAff): Single; begin Result := 0; end;
procedure dep_004A35D4(var V: TAff; S: Single); begin end;
function dep_004A3528(const A, B: TAff): Single; begin Result := 0; end;
function dep_004A6E64(V, Mn, Mx: Single): Single; begin Result := 0; end;
function dep_004A67B8(S: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TAff): TAff; begin end;
function dep_004A29D0(const A, B: TAff): Single; begin Result := 0; end;
procedure TX.sub_0061DD68(const P: TPT);
var
  S0, S4, S8, SC: Single;
  V10: TVector;
  V20, V2C: TAff;
  O: TOb;
begin
  if F30 <> 0 then
  begin
    S8 := FC * P.DeltaTime;
    if F30 = 1 then
    begin
      O := dep_004CC5C8;
      O.F4C.dep_00890CD0(dep_004A3B00(O.F4C.F1C, F10, S8));
      O.F48.dep_00890CD0(dep_004A3B00(O.F48.F1C, F10, S8));
      Exit;
    end;
    begin
      case F30 of
        2: V20 := F34;
        3:
          begin
            V20 := dep_00510528(dep_004CC5C8.dep_004CA4F8(F40), dep_008F4A98);
          end;
        4:
          begin
            if TObject(F4C) = nil then Exit;
            V20 := dep_00510528(dep_004A215C(dep_004CC5C8.dep_004CA4D8(F4C.dep_004CA428)), dep_008F4A98);
          end;
      else
        Exit;
      end;
      if F30 <> 2 then
      begin
        V10 := dep_004A572C(dep_008F4A98, F10);
        dep_004A7C6C(V20, F10, V10, V20);
        SC := dep_004A3264(V20);
        if SC < 0.0001 then Exit;
        dep_004A35D4(V20, 1 / SC);
      end;
      S0 := dep_004A67B8(dep_004A6E64(dep_004A3528(F1C, V20), -1, 1));
      V2C := dep_0061DCB4;
      SC := dep_004A29D0(F10, dep_004A2A60(F1C, V20));
      if SC > 0.002 then
      begin
        if dep_004A29D0(F10, dep_004A2A60(F1C, V2C)) > 1E-6 then
        begin
          S4 := dep_004A67B8(dep_004A6E64(dep_004A3528(F1C, V2C), -1, 1));
          if S4 + S0 > F28 then
            S0 := F28 - S4;
        end;
        SC := -1;
      end
      else if SC < -0.002 then
      begin
        if dep_004A29D0(F10, dep_004A2A60(F1C, V2C)) < -1E-6 then
        begin
          S4 := dep_004A67B8(dep_004A6E64(dep_004A3528(F1C, V2C), -1, 1));
          if S4 + S0 > F2C then
            S0 := F2C - S4;
        end;
        SC := 1;
      end
      else
      begin
        SC := 0;
        S0 := 0;
      end;
      if F58 * dep_008F4BE0 > S0 then
      begin
        O := TOb(F54);
        if (O <> nil) and (F50 <> nil) then
          TQ(O).dep_007CA310(F50);
      end;
      if S8 > S0 then
        S8 := S0;
      O := dep_004CC5C8;
      O.F4C.dep_00890CD0(dep_004A3B00(O.F4C.F1C, F10, SC * S8));
      O.F48.dep_00890CD0(dep_004A3B00(O.F48.F1C, F10, SC * S8));
    end;
  end;
end;
end.
