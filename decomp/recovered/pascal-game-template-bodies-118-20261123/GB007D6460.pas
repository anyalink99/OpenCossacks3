unit GB007D6460;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPt = packed record X, Y: Integer; end;
TXTopTrackPoint = record X, Z, F8: Single; FC: Boolean; end;
TXTopTrackPoints = array of TXTopTrackPoint;
TNode = record F0: Integer; Pos: TVec3; end;
PNode = ^TNode;
TPath = class(TObject)
  function dep_0084C63C(P1: Pointer; const A, B: TVec3; F: Integer; var R1, R2: TVec3): Boolean;
  function dep_0084A930(const V: TVec3): Boolean;
end;
TGO = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Integer;
end;
TGOA = array[0..0] of TGO;
TGrid = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: ^TGOA;
  function dep_007DAFB8(X, Y: Integer): Integer;
  function dep_007DB9C8(var A: TXTopTrackPoints; P: Pointer): Boolean;
end;
TTopo = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TPath;
  Pad1: array[0..$60-$58-1] of Byte;
  F60: TGrid;
  procedure dep_007D9374(const V: TVec3; var P: TPt);
end;
T5C = class(TObject)
  F4: TTopo;
end;
TApp = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
end;
TS = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
  Pad1: array[0..$16C-$48-1] of Byte;
  F16C: Single;
  function dep_007D1E20: Integer;
  function dep_007D5A2C(I: Integer): PNode;
  procedure dep_007D5A8C(I: Integer);
  procedure dep_007D5A50(I: Integer; const V: TVec3);
  procedure dep_007D31D0;
  function sub_007D6460(P1: Pointer; P2, A1: TVec3; A2: Integer): Boolean;
end;
var dep_008FC414: ^TApp;
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean;
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_00406B7C(P: Pointer): Integer;
implementation
function TPath.dep_0084C63C(P1: Pointer; const A, B: TVec3; F: Integer; var R1, R2: TVec3): Boolean; begin Result := False; end;
function TPath.dep_0084A930(const V: TVec3): Boolean; begin Result := False; end;
function TGrid.dep_007DAFB8(X, Y: Integer): Integer; begin Result := 0; end;
function TGrid.dep_007DB9C8(var A: TXTopTrackPoints; P: Pointer): Boolean; begin Result := False; end;
procedure TTopo.dep_007D9374(const V: TVec3; var P: TPt); begin end;
function TS.dep_007D1E20: Integer; begin Result := 0; end;
function TS.dep_007D5A2C(I: Integer): PNode; begin Result := nil; end;
procedure TS.dep_007D5A8C(I: Integer); begin end;
procedure TS.dep_007D5A50(I: Integer; const V: TVec3); begin end;
procedure TS.dep_007D31D0; begin end;
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean; begin Result := False; end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_00406B7C(P: Pointer): Integer; begin Result := 0; end;
function TS.sub_007D6460(P1: Pointer; P2, A1: TVec3; A2: Integer): Boolean;
var LD, L15: TPt; L1C, L20: Integer; L24: TXTopTrackPoints; B25, B26: Boolean; L2C: TTopo; L30: TPath;
  L54, L60, L6C, L78, L84, L90, L9C: TVec3;
  I, J, S, K: Integer;
begin
  while False and (@L20 = nil) do ;
  if dep_0050FBA0(A2, 0, dep_007D1E20 - 1) and (dep_005103E0(P2, A1) > 0) then begin
    L2C := dep_008FC414^.F5C.F4;
    B25 := F44 = A2;
    L30 := L2C.F54;
    Result := not L30.dep_0084C63C(P1, P2, A1, 1, L54, L60);
    if Result then begin
      L84 := dep_007D5A2C(A2)^.Pos;
      if dep_005103E0(A1, dep_007D5A2C(A2)^.Pos) > 0 then
        L30.dep_0084C63C(P1, P2, dep_007D5A2C(A2)^.Pos, 1, L54, L60);
      B26 := True;
      while B26 do begin
        if L30.dep_0084A930(L60) then
          L1C := 1
        else begin
          L1C := 2;
          B26 := False;
          for I := A2 to dep_007D1E20 - 2 do begin
            L6C := dep_007D5A2C(I)^.Pos;
            L9C := dep_007D5A2C(I + 1)^.Pos;
            L30.dep_0084C63C(P1, L6C, L9C, 1, L90, L60);
            if L30.dep_0084A930(L60) then Break;
            Inc(L1C);
          end;
        end;
        L2C.dep_007D9374(L54, LD);
        L2C.dep_007D9374(L60, L15);
        if (Abs(LD.X - L15.X) > 1) or (Abs(LD.Y - L15.Y) > 1) then begin
          if not L30.dep_0084A930(L60) then begin
            if dep_007D1E20 - 1 > A2 then begin
              dep_007D5A2C(A2)^.Pos := L90;
              for J := dep_007D1E20 - 1 downto A2 + 1 do dep_007D5A8C(J);
            end;
          end else begin
            SetLength(L24, L1C + 1);
            L24[0].X := P2.X;
            L24[0].Z := P2.Z;
            L24[0].FC := True;
            for I := 0 to L1C - 1 do begin
              L24[I + 1].X := dep_007D5A2C(A2 + I)^.Pos.X;
              L24[I + 1].Z := dep_007D5A2C(A2 + I)^.Pos.Z;
              L24[I + 1].FC := True;
            end;
            if L2C.F60 <> nil then
              with L2C.F60 do begin
                K := dep_007DAFB8(LD.X, LD.Y);
                if K >= 0 then S := F4C^[K].F4C else S := -1;
                K := dep_007DAFB8(L15.X, L15.Y);
                if K >= 0 then L20 := F4C^[K].F4C else L20 := -1;
                if not dep_007DB9C8(L24, P1) then begin
                  if (S >= 0) and (L20 >= 0) and (S <> L20) then dep_007D31D0;
                  Exit;
                end;
              end;
            for J := A2 + L1C - 2 downto A2 do dep_007D5A8C(J);
            for I := 1 to dep_00406B7C(Pointer(L24)) - 1 do begin
              L90 := dep_004A2144(L24[I].X, 0, L24[I].Z);
              dep_007D5A50(A2 + I - 1, L90);
            end;
          end;
          if B25 then F16C := 1;
        end else begin
          if B25 then F16C := 0;
          if (Abs(LD.X - L15.X) > 0) or (Abs(LD.Y - L15.Y) > 0) then Result := False;
        end;
        if B26 then begin
          L78 := L60;
          B26 := not L30.dep_0084C63C(P1, L78, L84, 1, L54, L60) and
            ((dep_005103E0(L54, L84) > 0) or (dep_005103E0(L60, L84) > 0));
        end;
      end;
    end else if B25 then F16C := 1;
  end else Result := False;
end;
end.
