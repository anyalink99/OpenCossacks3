unit GB0077BEB8;
interface
type
TQ = record
  Cells: array[0..1, 0..1] of Byte;
  Kind: Byte;
  Pad: array[0..18] of Byte;
end;
TE = class(TObject)
  F4: Byte;
  Pad0: array[0..2] of Byte;
  F8: Byte;
  Pad1: array[0..2] of Byte;
  FC: Byte;
  FD: Byte;
  Pad2: array[0..$1C-$E-1] of Byte;
  F1C: Single;
  F20: Single;
  F24: Byte;
  F25: Byte;
  Pad3: array[0..1] of Byte;
  F28: Integer;
  F2C: Byte;
  F2D: Byte;
  Pad4: array[0..1] of Byte;
  F30: Integer;
  function dep_00544274: Integer;
  function dep_00544280: Integer;
end;
TL = class(TObject)
  function dep_0082E2F4(I: Integer): TE;
end;
TH = class(TObject)
  Pad0: array[0..$D0-4-1] of Byte;
  FD0: TL;
end;
TM = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_0059B854(X, Y: Integer; var Q: TQ);
end;
TS = class(TObject)
  Pad0: array[0..$114-4-1] of Byte;
  F114: TH;
  procedure Build(M: TM; P: Pointer; AX, AY: Single; var Res: Byte);
end;
function dep_004A6A5C(S: Single): Integer;
function dep_0050DB08(A: Byte; B, C: Byte): Byte;
function dep_0050DAEC(A: Byte; B: Byte): Byte;
procedure U(const X);
implementation
function TE.dep_00544274: Integer; begin Result := 0; end;
function TE.dep_00544280: Integer; begin Result := 0; end;
function TL.dep_0082E2F4(I: Integer): TE; begin Result := nil; end;
procedure TM.dep_0059B854(X, Y: Integer; var Q: TQ); begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_0050DB08(A: Byte; B, C: Byte): Byte; begin Result := 0; end;
function dep_0050DAEC(A: Byte; B: Byte): Byte; begin Result := 0; end;
procedure U(const X); begin end;
procedure TS.Build(M: TM; P: Pointer; AX, AY: Single; var Res: Byte);
var
  SX, SY: Single;
  procedure dep_0077BBA0(A, B: Byte; C, D, E: Integer; X, Y: Single; F, G, H, I: Integer);
  begin
    U(P); U(SX); U(SY);
  end;
  procedure dep_0077BD50(A, B: Byte; C, D, E: Integer; X, Y: Single; F, G, H, I: Integer);
  begin
    U(P); U(SX); U(SY);
  end;
var
  Count, J: Integer;
  Uniq: array[0..3] of Byte;
  Pt: record Y, X: Integer; end;
  B: Byte;
  N: Byte;
  I, Mask, V, Idx: Integer;
  C: Byte;
  Found: Boolean;
  E: TE;
  Q: TQ;
  Tbl: set of Byte;
begin
  Res := 0;
  Tbl := [];
  M.dep_0059B854(dep_004A6A5C(AX) + M.F4 div 2, dep_004A6A5C(AY) + M.F8 div 2, Q);
  Count := 0;
  for I := 0 to 3 do
  begin
    C := Q.Cells[I div 2, I mod 2];
    Found := False;
    for J := 0 to Count - 1 do
      if C = Uniq[J] then
      begin
        Found := True;
        Break;
      end;
    if not Found then
    begin
      Uniq[Count] := C;
      Inc(Count);
    end;
  end;
  for I := 0 to Count - 1 do
    for J := I + 1 to Count - 1 do
      if Uniq[I] > Uniq[J] then
      begin
        C := Uniq[I];
        Uniq[I] := Uniq[J];
        Uniq[J] := C;
      end;
  N := 0;
  for J := 0 to Count - 1 do
  begin
    Mask := 0;
    Idx := Uniq[J];
    if Uniq[J] = Q.Cells[0, 0] then Inc(Mask, 8);
    if Uniq[J] = Q.Cells[1, 0] then Inc(Mask, 4);
    if Uniq[J] = Q.Cells[0, 1] then Inc(Mask, 2);
    if Uniq[J] = Q.Cells[1, 1] then Inc(Mask);
    E := F114.FD0.dep_0082E2F4(Idx);
    case E.FC of
      0:
        begin
          if (Count = 1) or (J = 0) then Mask := 15;
          V := dep_0050DB08(Mask, Q.Kind, E.FD);
          case E.FD of
            0:
              begin
                Pt.X := V div E.F25 * E.F28;
                Pt.Y := V mod E.F25 * E.F28;
                SX := E.F1C;
                SY := E.F20;
              end;
            1:
              begin
                Pt.X := V div E.F25 * E.F28;
                Pt.Y := V mod E.F25 * E.F28;
                SX := E.F1C;
                SY := E.F20;
              end;
          end;
          dep_0077BBA0(N, E.F8, E.dep_00544274, E.dep_00544280, E.F28, Pt.X, Pt.Y, 0, 1, 0, 0);
          Inc(N);
        end;
      1:
        begin
          SX := 1 / 256;
          SY := 1 / 256;
          Pt.X := (dep_004A6A5C(AX) + M.F4 div 2) mod E.F24 * E.F28;
          Pt.Y := (dep_004A6A5C(AY) + M.F8 div 2) mod E.F24 * E.F28;
          dep_0077BBA0(N, E.F8, E.dep_00544274, E.dep_00544280, E.F28, Pt.X, Pt.Y, 0, 0, 1, 0);
          if J = 0 then
          begin
            Mask := 0;
            V := dep_0050DAEC(Mask, Q.Kind);
          end
          else
          begin
            if Mask = 15 then Mask := 0;
            V := dep_0050DAEC(Mask, Q.Kind);
          end;
          Pt.X := V div E.F2D * E.F30;
          Pt.Y := V mod E.F2D * E.F30;
          dep_0077BD50(N, E.F4, E.F2C * E.F30, E.F2D * E.F30, E.F30, Pt.X, Pt.Y, 2, 1, 0, 1);
          Inc(N);
        end;
    end;
  end;
  Res := N;
  if False then B := 0;
end;
end.
