unit GB00832264;
interface
type
TCell = packed record
  H: array[0..1, 0..1] of ShortInt;
  F4: array[0..1, 0..1] of Boolean;
  F8: Byte;
  F9: array[0..2] of Byte;
  FC: Boolean;
end;
PCell = ^TCell;
TK = (k0, k1, k2, k3);
TRow = array[0..100000] of TCell;
PRow = ^TRow;
TRows = array[0..100000] of PRow;
PRows = ^TRows;
TPos = packed record
  X: Integer;
  Y: Integer;
  F8: Word;
  FA: Byte;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: PRows;
  function dep_0082EB4C(X, Y: Integer): Boolean;
  procedure sub_00832264(const P: TPos; var R: Byte);
end;
procedure dep_0082DFF4(V: Integer; B: Boolean; var Lo, Hi: Integer);
function dep_0082E10C(C: PCell): ShortInt;
function dep_0082E170(const C: TCell; B: Byte): TK;
function dep_0050FC28(B: Byte): Byte;
function dep_004A6AF8(S: Single): Integer;
implementation
function TX.dep_0082EB4C(X, Y: Integer): Boolean; begin Result := False; end;
procedure dep_0082DFF4(V: Integer; B: Boolean; var Lo, Hi: Integer); begin end;
function dep_0082E10C(C: PCell): ShortInt; begin Result := 0; end;
function dep_0082E170(const C: TCell; B: Byte): TK; begin Result := k0; end;
function dep_0050FC28(B: Byte): Byte; begin Result := 0; end;
function dep_004A6AF8(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_00832264(const P: TPos; var R: Byte);
var PA: Pointer absolute P; L0C, L10: Integer; L14, L18: record V: Integer end; A1, A2, B1, B2: Integer; C: PCell; I, J, K, NX, NY: Integer;
  procedure dep_008321A4(X, Y: Integer; V: Byte);
  var Lo1, Hi1, Lo2, Hi2: Integer; I, J: Integer; D: PCell;
  begin
    dep_0082DFF4(X, False, Lo1, Hi1);
    dep_0082DFF4(Y, False, Lo2, Hi2);
    for I := X + Lo1 to X + Hi1 do
      for J := Y + Lo2 to Y + Hi2 do
        if Self.dep_0082EB4C(I, J) then
        begin
          D := @Self.F20^[I shr 1]^[J shr 1];
          if not D.F4[I and 1, J and 1] then D.FC := True;
          D.F4[I and 1, J and 1] := True;
          D.F8 := V;
        end;
  end;
begin
R := 0;
if dep_0082EB4C(P.X, P.Y) then
begin
  R := 2;
  C := @F20^[P.X shr 1]^[P.Y shr 1];
  if C.H[P.X and 1, P.Y and 1] - dep_0082E10C(C) = 1 then
    case dep_0082E170(C^, 1) of
      k0: Exit;
      k1: begin
        dep_0082DFF4(P.X, False, A1, A2);
        dep_0082DFF4(P.Y, False, B1, B2);
        if A1 = 0 then A1 := -4;
        if A2 = 0 then A2 := 4;
        if B1 = 0 then B1 := -4;
        if B2 = 0 then B2 := 4;
        for I := P.X + A1 to P.X + A2 do
          for J := P.Y + B1 to P.Y + B2 do
            if dep_0082EB4C(I, J) then
            begin
              C := @F20^[I shr 1]^[J shr 1];
              if not C.F4[I and 1, J and 1] then C.FC := True;
              C.F4[I and 1, J and 1] := True;
              C.F8 := P.FA;
            end;
      end;
      k2: begin
        L0C := P.X and 1;
        L10 := P.Y and 1;
        with F20^[P.X shr 1]^[P.Y shr 1] do
          if H[dep_0050FC28(L0C), dep_0050FC28(L10)] <> H[L0C, L10] then
          begin
            dep_008321A4(P.X, P.Y, P.FA);
            L14.V := L0C;
            L18.V := L10;
            with C^ do
              if H[dep_0050FC28(L0C), L10] = H[L0C, L10] then
                L18.V := dep_0050FC28(L10)
              else
                L14.V := dep_0050FC28(L0C);
            for K := 0 to 2 do
            begin
              I := dep_004A6AF8(L14.V - L0C) * (K * 2) + P.X;
              J := dep_004A6AF8(L18.V - L10) * (K * 2) + P.Y;
              dep_008321A4(I, J, P.FA);
            end;
          end;
      end;
      k3: begin
        C := @F20^[P.X shr 1]^[P.Y shr 1];
        for I := 0 to 1 do
          for J := 0 to 1 do
            if C.H[I, J] - dep_0082E10C(C) = 1 then
              if C.H[dep_0050FC28(I), dep_0050FC28(J)] - dep_0082E10C(C) = 0 then
              begin
                L0C := I + (P.X shr 1) * 2;
                L10 := J + (P.Y shr 1) * 2;
                Break;
              end;
        dep_0082DFF4(L0C, True, A1, A2);
        dep_0082DFF4(L10, True, B1, B2);
        if A1 = 0 then A1 := -4;
        if A2 = 0 then A2 := 4;
        if B1 = 0 then B1 := -4;
        if B2 = 0 then B2 := 4;
        for I := L0C + A1 to L0C + A2 do
          for J := L10 + B1 to L10 + B2 do
            if dep_0082EB4C(I, J) then
            begin
              C := @F20^[I shr 1]^[J shr 1];
              if not C.F4[I and 1, J and 1] then C.FC := True;
              C.F4[I and 1, J and 1] := True;
              C.F8 := P.FA;
            end;
      end;
    end;
end;
end;
end.
