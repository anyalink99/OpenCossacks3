unit GB0080E26C;
interface
type
TCell = record A: array[0..1, 0..1] of Byte; B: array[0..1, 0..1] of Byte; C: array[0..4] of Byte; end;
TR4 = record F0, F4, F8, FC: Integer; end;
PR4 = ^TR4;
TM = class(TObject)
  function dep_0082ED00(X, Y: Integer): TCell;
  function dep_0083068C(X, Y: Integer): ShortInt;
end;
TT = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TM;
  Pad1: array[0..$D4-$CC-1] of Byte;
  FD4: Integer;
  FD8: Integer;
  function dep_0080E1A4(X, Y: Integer): ShortInt;
  function dep_0080E208(X, Y: Integer): Boolean;
  function sub_0080E26C(X, Y: Integer; Flag: PByte; R: PR4): Boolean;
end;
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean;
procedure dep_0082DFF4(A, B: Integer; var C, D: Integer);
function dep_0050DBB8(A, B: Integer): Integer;
function dep_004A6AF8(S: Single): Integer;
function dep_0050FC28(B: Byte): Byte;
function dep_0082E170(const C: TCell; K: Byte): Byte;
function dep_0082E10C(const C: TCell): ShortInt;
implementation
function TM.dep_0082ED00(X, Y: Integer): TCell; begin end;
function TM.dep_0083068C(X, Y: Integer): ShortInt; begin Result := 0; end;
function TT.dep_0080E1A4(X, Y: Integer): ShortInt; begin Result := 0; end;
function TT.dep_0080E208(X, Y: Integer): Boolean; begin Result := False; end;
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean; begin Result := False; end;
procedure dep_0082DFF4(A, B: Integer; var C, D: Integer); begin end;
function dep_0050DBB8(A, B: Integer): Integer; begin Result := 0; end;
function dep_004A6AF8(S: Single): Integer; begin Result := 0; end;
function dep_0050FC28(B: Byte): Byte; begin Result := 0; end;
function dep_0082E170(const C: TCell; K: Byte): Byte; begin Result := 0; end;
function dep_0082E10C(const C: TCell): ShortInt; begin Result := 0; end;

function TT.sub_0080E26C(X, Y: Integer; Flag: PByte; R: PR4): Boolean;
label L1;
var
  X0, X1, Y0, Y1, A0, A1, B0, B1, Q: Integer;
  Ok1, Ok2: Boolean;
  BX, BY, NX, NY: Byte;
  H, H2: ShortInt;
  R1, R2: TCell;
  I, J, PX: Integer;
  D: Integer;
begin
  PX := PX;
  Result := False;
  if Flag <> nil then Flag^ := 0;
  if not dep_0050FBA0(X, 0, FD4 * 2 - 1) then Exit;
  if not dep_0050FBA0(Y, 0, FD8 * 2 - 1) then Exit;
  if not dep_0080E208(X, Y) then Exit;
  PX := PX;
  Result := False;
  dep_0082DFF4(X, 0, X0, X1);
  dep_0082DFF4(Y, 0, Y0, Y1);
  if not Result then
  begin
    Ok1 := True;
    Ok2 := True;
    if X0 = 0 then begin X0 := -2; X1 := 0; end else begin X0 := 0; X1 := 2; end;
    if Y0 = 0 then begin Y0 := -2; Y1 := 0; end else begin Y0 := 0; Y1 := 2; end;
    H := dep_0080E1A4(X, Y) - FC8.dep_0083068C(X, Y);
    H2 := FC8.dep_0083068C(X, Y);
    for I := X0 to X1 do
      for J := Y0 to Y1 do
        if (I <> 0) or (J <> 0) then
        begin
          PX := I * 2 + X;
          Q := J * 2 + Y;
          Ok1 := Ok1 and (dep_0080E1A4(PX, Q) = H2 + H - 1) and dep_0080E208(PX, Q);
          Ok2 := Ok2 and (dep_0080E1A4(PX, Q) = H2 + H + 1) and dep_0080E208(PX, Q);
        end;
    A0 := X0; A1 := X1; B0 := Y0; B1 := Y1;
    if A0 = 0 then A0 := -1;
    if A1 = 0 then A1 := 1;
    if B0 = 0 then B0 := -1;
    if B1 = 0 then B1 := 1;
    for I := A0 to A1 do
      for J := B0 to B1 do
        if not (dep_0050FBA0(I, X0, X1) and dep_0050FBA0(J, Y0, Y1)) then
          if (dep_004A6AF8(I) = dep_0050DBB8(A0, A1)) xor (dep_004A6AF8(J) = dep_0050DBB8(B0, B1)) then
            if (I <> 0) and (J <> 0) then
            begin
              PX := I * 2 + X;
              Q := J * 2 + Y;
              Ok1 := Ok1 and (dep_0080E1A4(PX, Q) = H2 + H - 1);
              Ok2 := Ok2 and (dep_0080E1A4(PX, Q) = H2 + H + 1);
            end
            else
            begin
              PX := I * 2 + X;
              Q := J * 2 + Y;
              Ok1 := Ok1 and (dep_0080E1A4(PX, Q) <= H2 + H);
              Ok2 := Ok2 and (dep_0080E1A4(PX, Q) >= H2 + H);
            end;
    Result := Result or Ok1 or Ok2;
    if Ok1 and (Flag <> nil) and (R <> nil) then
    begin
      Flag^ := 2;
      if A0 = -1 then begin R^.F0 := -1; R^.F4 := 4; end else begin R^.F0 := -4; R^.F4 := 1; end;
      if B0 = -1 then begin R^.F8 := -1; R^.FC := 4; end else begin R^.F8 := -4; R^.FC := 1; end;
    end;
  end;
  if not Result then
    if ((dep_0082E170(FC8.dep_0082ED00(X shr 1, Y shr 1), 1) = 2) or (dep_0082E170(FC8.dep_0082ED00(X shr 1, Y shr 1), 0) = 2)) and dep_0080E208(X, Y) then
    begin
      Ok1 := True;
      BX := X and 1;
      BY := Y and 1;
      R1 := FC8.dep_0082ED00(X shr 1, Y shr 1);
      if R1.A[dep_0050FC28(BX), dep_0050FC28(BY)] = R1.A[BX, BY] then Exit;
      Ok1 := Ok1 and (FC8.dep_0082ED00(X shr 1, Y shr 1).B[BX, BY] <> 0);
      NX := BX;
      NY := BY;
      R2 := FC8.dep_0082ED00(X shr 1, Y shr 1);
      if R2.A[BX, BY] = R2.A[dep_0050FC28(BX), BY] then NY := dep_0050FC28(BY) else NX := dep_0050FC28(BX);
      H := dep_0082E10C(FC8.dep_0082ED00(X shr 1, Y shr 1));
      for I := -1 to 1 do
        for J := 0 to 2 do
        begin
          PX := dep_004A6AF8(NX - BX) * (J * 2) + X;
          Q := dep_004A6AF8(NY - BY) * (J * 2) + Y;
          if NX - BX = 0 then PX := PX + I * 2;
          if NY - BY = 0 then Q := Q + I * 2;
          if J <> 0 then
          begin
            Ok1 := Ok1 and (dep_0080E1A4(PX, Q) = H);
            if I = 0 then Ok1 := Ok1 and dep_0080E208(PX, Q);
          end
          else if I <> 0 then
            Ok1 := Ok1 and (dep_0080E1A4(PX, Q) = H + 1)
          else
            Ok1 := Ok1 and dep_0080E208(PX, Q) and (dep_0080E1A4(PX, Q) = H + 1);
        end;
      Result := Result or Ok1;
      if Ok1 and (Flag <> nil) and (R <> nil) then
      begin
        dep_0082DFF4(X, 0, X0, X1);
        dep_0082DFF4(Y, 0, Y0, Y1);
        D := NX - BX;
        if D = 0 then
        begin
          R^.F0 := X0;
          R^.F4 := X1;
          if NY - BY < 0 then begin R^.F8 := -4; R^.FC := -1; end else begin R^.F8 := 1; R^.FC := 4; end;
        end
        else if D < 0 then begin R^.F0 := -4; R^.F4 := -1; goto L1; end
        else
        begin
          R^.F0 := 1; R^.F4 := 4;
        L1:
          R^.F8 := Y0;
          R^.FC := Y1;
        end;
        Flag^ := 1;
      end;
    end;
  if not Result then
    if dep_0082E170(FC8.dep_0082ED00(X shr 1, Y shr 1), 1) = 3 then Result := True;
end;
end.
