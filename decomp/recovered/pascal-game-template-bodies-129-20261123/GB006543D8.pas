unit GB006543D8;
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
TC = class(TObject)
  function dep_007D1824: Boolean;
  function dep_007D5D0C: TE;
end;
TU = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TObject;
  FAC: TT;
  Pad1: array[0..$C8-$B0-1] of Byte;
  FC8: TQ1;
  FCC: TC;
  Pad2: array[0..$170-$D0-1] of Byte;
  F170: Integer;
  function dep_007C7EAC: Boolean;
  function dep_007CE3C0: Integer;
  function dep_007CE3CC(I: Integer): TU;
  function dep_007C32EC: TR;
  function dep_007CC808(O: TU; D: Single): TE;
  procedure dep_007CA4F8(K: Integer);
end;
TW = class(TObject)
  function dep_00706090(I: Integer): TU;
end;
function dep_00705944: TW;
function dep_008642F8(const A, B: AnsiString): Integer;
function dep_00864350(const A, B: AnsiString; C: Integer): Integer;
function dep_0078EB78(A, B: TObject): Boolean;
function dep_0040BE30(const A, B: AnsiString): Boolean;
procedure sub_006543D8(P1, P2, P3: Integer; P4: Boolean; P5, P6: Integer; const P7: AnsiString; P8: Integer; P9, P10: AnsiString); stdcall;
implementation
function TQ.dep_00863C3C(const S: AnsiString): Integer; begin Result := 0; end;
function TQ.dep_00863E74(K: Integer): AnsiString; begin Result := ''; end;
procedure TR.dep_00863934(K: Integer); begin end;
function TC.dep_007D1824: Boolean; begin Result := False; end;
function TC.dep_007D5D0C: TE; begin Result := e0; end;
function TU.dep_007C7EAC: Boolean; begin Result := False; end;
function TU.dep_007CE3C0: Integer; begin Result := 0; end;
function TU.dep_007CE3CC(I: Integer): TU; begin Result := nil; end;
function TU.dep_007C32EC: TR; begin Result := nil; end;
function TU.dep_007CC808(O: TU; D: Single): TE; begin Result := e0; end;
procedure TU.dep_007CA4F8(K: Integer); begin end;
function TW.dep_00706090(I: Integer): TU; begin Result := nil; end;
function dep_00705944: TW; begin Result := nil; end;
function dep_008642F8(const A, B: AnsiString): Integer; begin Result := 0; end;
function dep_00864350(const A, B: AnsiString; C: Integer): Integer; begin Result := 0; end;
function dep_0078EB78(A, B: TObject): Boolean; begin Result := False; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure sub_006543D8(P1, P2, P3: Integer; P4: Boolean; P5, P6: Integer; const P7: AnsiString; P8: Integer; P9, P10: AnsiString); stdcall;
var
  G: TObject;
  T3: TT;
  K2, K: Integer;
  H: TObject;
  U, V: TU;
  T: TT;
  J, Q: Integer;
  function dep_006542CC(A: TU; B: TObject; C: TU): Boolean;
  begin
    Result := (A.F170 = P5) and (B = C) and P4;
  end;
begin
  while False and ((@H = nil) or (@T3 = nil)) do ;
  U := dep_00705944.dep_00706090(P1);
  if U <> nil then begin
    K := -1;
    G := U.FA8;
    if U.dep_007C7EAC and (U.F170 = P3) and dep_006542CC(U, G, nil) then begin
      T := U.FAC;
      if T <> nil then begin
        Q := dep_008642F8(T.F18, P7) - 1;
        dep_00864350(T.F18, P7, Q);
      end;
      U.F170 := P8;
      K2 := U.FC8.F28.F10.dep_00863C3C(P10);
      if K2 <> -1 then U.dep_007C32EC.dep_00863934(K2);
    end;
    for J := U.dep_007CE3C0 - 1 downto 0 do begin
      V := U.dep_007CE3CC(J);
      H := V.FA8;
      if V.dep_007C7EAC and (V.F170 = P3) and ((G = H) or dep_0078EB78(G, H)) and (V.dep_007CC808(U, P2) = V.FCC.dep_007D5D0C) and dep_006542CC(V, H, U) then begin
        T3 := V.FAC;
        if T3 <> nil then begin
          Q := dep_008642F8(T3.F18, P7) - 1;
          dep_00864350(T3.F18, P7, Q);
        end;
        V.F170 := P8;
        if V.FCC.dep_007D1824 then begin
          if dep_0040BE30(V.FC8.F28.F10.dep_00863E74(K), P9) then V.dep_007CA4F8(K)
          else begin
            K := V.FC8.F28.F10.dep_00863C3C(P9);
            if K <> -1 then V.dep_007CA4F8(K);
          end;
        end else begin
          if dep_0040BE30(V.FC8.F28.F10.dep_00863E74(K2), P10) then V.dep_007CA4F8(K2)
          else begin
            K2 := V.FC8.F28.F10.dep_00863C3C(P10);
            if K2 <> -1 then V.dep_007CA4F8(K2);
          end;
        end;
      end;
    end;
  end;
end;
end.
