unit GB0065405C;
interface
type
TE = (e0, e1, e2, e3);
TQ = class(TObject)
  function dep_00863C3C(const S: AnsiString): Integer;
  function dep_00863E74(K: Integer): AnsiString;
end;
TQ2 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TQ;
end;
TQ1 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TQ2;
end;
TT = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: AnsiString;
end;
TR = class(TObject)
  procedure dep_00863934(K: Integer);
end;
TU = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TObject;
  FAC: TT;
  Pad1: array[0..$C8-$B0-1] of Byte;
  FC8: TQ1;
  Pad2: array[0..$170-$CC-1] of Byte;
  F170: Integer;
  function dep_007C7EAC: Boolean;
  function dep_007CE3C0: Integer;
  function dep_007CE3CC(I: Integer): TU;
  function dep_007C32EC: TR;
  function dep_007CC808(O: TU; D: Single): TE;
  procedure dep_007CA4F8(K: Integer);
end;
TL = class(TObject)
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
  procedure dep_0089E558(O: TU);
  function dep_0089E560: TU;
end;
TW = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TL;
  function dep_00706090(I: Integer): TU;
end;
function dep_00705944: TW;
function dep_008642F8(const A, B: AnsiString): Integer;
function dep_00864350(const A, B: AnsiString; C: Cardinal): Integer;
function dep_0078EB78(A, B: TObject): Boolean;
function dep_0040BE30(const A, B: AnsiString): Boolean;
procedure sub_0065405C(P1, P2, P3, P4: Integer; const P5: AnsiString; P6: Integer; const P7: AnsiString; P8, P9: Integer); stdcall;
implementation
function TQ.dep_00863C3C(const S: AnsiString): Integer; begin Result := 0; end;
function TQ.dep_00863E74(K: Integer): AnsiString; begin Result := ''; end;
procedure TR.dep_00863934(K: Integer); begin end;
function TU.dep_007C7EAC: Boolean; begin Result := False; end;
function TU.dep_007CE3C0: Integer; begin Result := 0; end;
function TU.dep_007CE3CC(I: Integer): TU; begin Result := nil; end;
function TU.dep_007C32EC: TR; begin Result := nil; end;
function TU.dep_007CC808(O: TU; D: Single): TE; begin Result := e0; end;
procedure TU.dep_007CA4F8(K: Integer); begin end;
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
procedure TL.V5; begin end;
procedure TL.V6; begin end;
procedure TL.V7; begin end;
procedure TL.V8; begin end;
procedure TL.V9; begin end;
procedure TL.V10; begin end;
procedure TL.V11; begin end;
procedure TL.V12; begin end;
procedure TL.V13; begin end;
procedure TL.V14; begin end;
procedure TL.V15; begin end;
procedure TL.V16; begin end;
procedure TL.V17; begin end;
procedure TL.V18; begin end;
procedure TL.dep_0089E558(O: TU); begin end;
function TL.dep_0089E560: TU; begin Result := nil; end;
function TW.dep_00706090(I: Integer): TU; begin Result := nil; end;
function dep_00705944: TW; begin Result := nil; end;
function dep_008642F8(const A, B: AnsiString): Integer; begin Result := 0; end;
function dep_00864350(const A, B: AnsiString; C: Cardinal): Integer; begin Result := 0; end;
function dep_0078EB78(A, B: TObject): Boolean; begin Result := False; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure sub_0065405C(P1, P2, P3, P4: Integer; const P5: AnsiString; P6: Integer; const P7: AnsiString; P8, P9: Integer); stdcall;
var Q: Integer; T2: TT; G, H: TObject; K: Integer; U, V: TU; T: TT; J: Integer;
begin
  U := dep_00705944.dep_00706090(P1);
  if (U <> nil) and U.dep_007C7EAC and (U.F170 = P3) and (U.dep_007CE3C0 > P4) then begin
    T := U.FAC;
    if T <> nil then begin Q := dep_008642F8(T.F18, P5) + 1; dep_00864350(T.F18, P5, Q); end;
    U.F170 := P6;
    K := U.FC8.F28.F10.dep_00863C3C(P7);
    if K <> -1 then U.dep_007C32EC.dep_00863934(K);
    dep_00705944.F54.V18;
    while U <> nil do begin
      G := U.FA8;
      for J := U.dep_007CE3C0 - 1 downto 0 do begin
        V := U.dep_007CE3CC(J);
        if V.dep_007C7EAC and (V.F170 = P3) and (V.dep_007CE3C0 > P4) then begin
          H := V.FA8;
          if ((G = H) or dep_0078EB78(G, H)) and (Ord(V.dep_007CC808(U, P2)) = P8) and (Ord(U.dep_007CC808(V, P2)) = P9) then begin
            dep_00705944.F54.dep_0089E558(V);
            T2 := V.FAC;
            if T2 <> nil then begin Q := dep_008642F8(T2.F18, P5) + 1; dep_00864350(T2.F18, P5, Q); end;
            V.F170 := P6;
            if dep_0040BE30(V.FC8.F28.F10.dep_00863E74(K), P7) then V.dep_007CA4F8(K)
            else begin
              K := V.FC8.F28.F10.dep_00863C3C(P7);
              if K <> -1 then V.dep_007CA4F8(K);
            end;
          end;
        end;
      end;
      U := dep_00705944.F54.dep_0089E560;
    end;
  end;
end;

end.
