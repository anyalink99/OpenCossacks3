unit GB00812E34;
interface
type
TB32 = array[0..31] of Byte;
TB13 = array[0..12] of Byte;
TQ48 = record A: array[0..1, 0..1] of Byte; E: Byte; Pad: array[0..18] of Byte; end;
TB4 = array[0..3] of Byte;
TW = class(TObject)
  F4: Byte;
  Pad0: array[0..$2] of Byte;
  F8: Byte;
  Pad1: array[0..$2] of Byte;
  FC: Byte;
  FD: Byte;
  Pad2: array[0..$D] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Byte;
  F25: Byte;
  Pad3: array[0..$1] of Byte;
  F28: Integer;
  F2C: Byte;
  F2D: Byte;
  Pad4: array[0..$1] of Byte;
  F30: Integer;
  function dep_00544274: Integer;
  function dep_00544280: Integer;
end;
TA4 = class(TObject)
  function dep_0082E2F4(C: Integer): TW;
end;
TF82 = class(TObject)
  Pad0: array[0..$9F] of Byte;
  FA4: Integer;
end;
TA0 = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_0082ED00(X, Y: Integer; var R: TB13);
  function dep_0082F1C8(X, Y: Integer): TF82;
  procedure dep_0082EC5C(X, Y: Integer; var R: TQ48);
  procedure dep_00830754(X, Y: Integer; var B: Byte);
end;
TX = class(TObject)
  Pad0: array[0..$9B] of Byte;
  FA0: TA0;
  FA4: TA4;
  procedure sub_00812E34(P1: Integer; var P2: Byte; A1, A2: Single);
end;
function dep_004A6A5C(S: Single): Integer;
procedure dep_0082E078(var R: TB13);
function dep_0050DB08(A, B, C: Byte): Byte;
function dep_0050DAEC(A, B: Byte): Byte;
implementation
function dep_004A6A5C(S: Single): Integer; begin end;
procedure dep_0082E078(var R: TB13); begin end;
function dep_0050DB08(A, B, C: Byte): Byte; begin end;
function dep_0050DAEC(A, B: Byte): Byte; begin end;
function TW.dep_00544274: Integer; begin end;
function TW.dep_00544280: Integer; begin end;
function TA4.dep_0082E2F4(C: Integer): TW; begin end;
procedure TA0.dep_0082ED00(X, Y: Integer; var R: TB13); begin end;
function TA0.dep_0082F1C8(X, Y: Integer): TF82; begin end;
procedure TA0.dep_0082EC5C(X, Y: Integer; var R: TQ48); begin end;
procedure TA0.dep_00830754(X, Y: Integer; var B: Byte); begin end;
const dep_008133A8: TB32 = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
procedure TX.sub_00812E34(P1: Integer; var P2: Byte; A1, A2: Single);
var
  L8, LC: Integer;
  L14, L18: Integer;
  L1C: TB4;
  L20, L24, L28: Integer;
  X, Y, L2B: Byte;
  L48: TQ48;
  L55: TB13;
  L75: TB32;
  J, K, C, K2: Integer;
  Found: Boolean;
  W: TW;
  procedure dep_00812B4C(A, B: Byte; C, D, E: Integer; F, G: Single; H, I, J, K: Integer);
  begin
    L8 := P1;
    LC := L8;
  end;
  procedure dep_00812CCC(A, B: Byte; C, D, E: Integer; F, G: Single; H, I, J, K: Integer);
  begin
    LC := P1;
  end;
begin
  P2 := 0;
  if (FA0 <> nil) and (FA4 <> nil) then
  begin
    FA0.dep_0082ED00(dep_004A6A5C(A1) + FA0.F4 div 2, FA0.F8 - (dep_004A6A5C(A2) + FA0.F8 div 2), L55);
    dep_0082E078(L55);
    if (FA0.dep_0082F1C8(dep_004A6A5C(A1) + FA0.F4 div 2, FA0.F8 - (dep_004A6A5C(A2) + FA0.F8 div 2)) <> nil) and (FA0.dep_0082F1C8(dep_004A6A5C(A1) + FA0.F4 div 2, FA0.F8 - (dep_004A6A5C(A2) + FA0.F8 div 2)).FA4 <> 0) then
      Exit;
    L75 := dep_008133A8;
    FA0.dep_0082EC5C(dep_004A6A5C(A1) + FA0.F4 div 2, FA0.F8 - (dep_004A6A5C(A2) + FA0.F8 div 2), L48);
    for X := 0 to 1 do
      for Y := 0 to 1 do
        FA0.dep_00830754((dep_004A6A5C(A1) + FA0.F4 div 2) * 2 + X, (FA0.F8 - (dep_004A6A5C(A2) + FA0.F8 div 2) + Y) * 2, L48.A[X, Y]);
    L14 := 0;
    for J := 0 to 3 do
    begin
      X := L48.A[J div 2, J mod 2];
      Found := False;
      for K := 0 to L14 - 1 do
        if L1C[K] = X then
        begin
          Found := True;
          Break;
        end;
      if not Found then
      begin
        L1C[L14] := X;
        Inc(L14);
      end;
    end;
    for J := 0 to L14 - 1 do
      for L18 := J + 1 to L14 - 1 do
        if L1C[J] > L1C[L18] then
        begin
          X := L1C[J];
          L1C[J] := L1C[L18];
          L1C[L18] := X;
        end;
    L2B := 0;
    for L18 := 0 to L14 - 1 do
    begin
      L20 := 0;
      C := L1C[L18];
      if L1C[L18] = L48.A[0, 0] then Inc(L20, 8);
      if L1C[L18] = L48.A[1, 0] then Inc(L20, 4);
      if L1C[L18] = L48.A[0, 1] then Inc(L20, 2);
      if L1C[L18] = L48.A[1, 1] then Inc(L20);
      W := FA4.dep_0082E2F4(C);
      case W.FC of
        0:
          begin
            if (L14 = 1) or (L18 = 0) then
              L20 := 15;
            K2 := dep_0050DB08(L20, L48.E, W.FD);
            case W.FD of
              0:
                begin
                  L24 := K2 div W.F25 * W.F28;
                  L28 := K2 mod W.F25 * W.F28;
                end;
              1:
                begin
                  L24 := K2 div W.F25 * W.F28;
                  L28 := K2 mod W.F25 * W.F28;
                end;
            end;
            dep_00812B4C(L2B, W.F8, W.dep_00544274, W.dep_00544280, W.F28, L24, L28, 0, 1, 0, 0);
            Inc(L2B);
          end;
        1:
          begin
            L24 := (dep_004A6A5C(A1) + FA0.F4 div 2) mod W.F24 * W.F28;
            L28 := (dep_004A6A5C(A2) + FA0.F8 div 2) mod W.F24 * W.F28;
            dep_00812B4C(L2B, W.F8, W.dep_00544274, W.dep_00544280, W.F28, L24, L28, 0, 0, 1, 0);
            if L18 = 0 then
            begin
              L20 := 0;
              K2 := dep_0050DAEC(L20, L48.E);
            end
            else
            begin
              if L20 = 15 then
                L20 := 0;
              K2 := dep_0050DAEC(L20, L48.E);
            end;
            L24 := K2 div W.F2D * W.F30;
            L28 := K2 mod W.F2D * W.F30;
            if L20 = 0 then
            begin
              L8 := W.F1C;
              LC := W.F20;
            end
            else
            begin
              L8 := 0;
              LC := 0;
            end;
            dep_00812CCC(L2B, W.F4, W.F2C * W.F30, W.F2D * W.F30, W.F30, L24, L28, 2, 1, 0, 1);
            Inc(L2B);
          end;
      end;
    end;
    P2 := L2B;
  end;
end;

end.
