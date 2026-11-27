unit GB0066305C;
interface
type
TS10 = class(TObject)
  function dep_00863E74(K: Integer): AnsiString;
  function dep_00863C3C(const S: AnsiString): Integer;
end;
TS28 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TS10;
end;
TSC8 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TS28;
end;
TU = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TSC8;
  Pad1: array[0..$17C-$CC-1] of Byte;
  F17C: Integer;
  procedure dep_007CA388(K: Integer; S: Single);
end;
TW = class(TObject)
  function dep_0078EE24: Single;
  function dep_0078E2BC: Single;
end;
T14 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  Pad1: array[0..$18-$14-1] of Byte;
  F18: Integer;
  function dep_007C126C(J, L: Integer): TU;
end;
{$A1}
TG = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: T14;
  Pad1: array[0..$A4-$18-1] of Byte;
  FA4: Boolean;
  Pad2: array[0..$A6-$A5-1] of Byte;
  FA6: Boolean;
  function dep_007B049C: TW;
  function dep_007B1F4C: Integer;
  function dep_007B1D58(I: Integer): TU;
end;
{$A8}
TM = class(TObject)
  function dep_007060D8(P: Integer): TG;
end;
TGR = record P: Pointer; end;
function dep_00705944: TM;
function dep_0040BE30(const A, B: AnsiString): Boolean;
procedure sub_0066305C(P: Integer; const S: AnsiString; X, Y, Z: Single); stdcall;
implementation
function TS10.dep_00863E74(K: Integer): AnsiString; begin end;
function TS10.dep_00863C3C(const S: AnsiString): Integer; begin Result := 0; end;
procedure TU.dep_007CA388(K: Integer; S: Single); begin end;
function TW.dep_0078EE24: Single; begin Result := 0; end;
function TW.dep_0078E2BC: Single; begin Result := 0; end;
function T14.dep_007C126C(J, L: Integer): TU; begin Result := nil; end;
function TG.dep_007B049C: TW; begin Result := nil; end;
function TG.dep_007B1F4C: Integer; begin Result := 0; end;
function TG.dep_007B1D58(I: Integer): TU; begin Result := nil; end;
function TM.dep_007060D8(P: Integer): TG; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure sub_0066305C(P: Integer; const S: AnsiString; X, Y, Z: Single); stdcall;
var G: TG; W: TW; J: Integer; V10, V14: Single; K, I: Integer; U: TU;
begin
  while False and (@G = nil) do ;
  G := dep_00705944.dep_007060D8(P);
  if G <> nil then begin
    K := -1;
    V10 := (G.F14.F18 - 1) * Z + X;
    W := G.dep_007B049C;
    if G.FA4 then begin
      for I := G.dep_007B1F4C - 1 downto 0 do begin
        W.dep_0078EE24;
        V14 := W.dep_0078E2BC * Y;
        U := G.dep_007B1D58(I);
        if not dep_0040BE30(U.FC8.F28.F10.dep_00863E74(K), S) then
          K := U.FC8.F28.F10.dep_00863C3C(S);
        if K <> U.F17C - 1 then U.dep_007CA388(K, V14);
 K := K;
      end;
    end else if G.FA6 then begin
      for J := 0 to G.F14.F18 - 1 do begin
        for I := 0 to G.F14.F10 - 1 do begin
          U := G.F14.dep_007C126C(J, I);
          if U <> nil then begin
            W.dep_0078EE24;
            V14 := W.dep_0078E2BC * Y - Y / 2 + V10;
            if not dep_0040BE30(U.FC8.F28.F10.dep_00863E74(K), S) then
              K := U.FC8.F28.F10.dep_00863C3C(S);
            if K <> U.F17C - 1 then U.dep_007CA388(K, V14);
 K := K;
          end;
        end;
        V10 := V10 - Z;
      end;
    end else begin
      for J := G.F14.F18 - 1 downto 0 do begin
        for I := G.F14.F10 - 1 downto 0 do begin
          U := G.F14.dep_007C126C(J, I);
          if U <> nil then begin
            W.dep_0078EE24;
            V14 := W.dep_0078E2BC * Y - Y / 2 + V10;
            if not dep_0040BE30(U.FC8.F28.F10.dep_00863E74(K), S) then
              K := U.FC8.F28.F10.dep_00863C3C(S);
            if K <> U.F17C - 1 then U.dep_007CA388(K, V14);
 K := K;
          end;
        end;
        V10 := V10 - Z;
      end;
    end;
  end;
end;
end.
