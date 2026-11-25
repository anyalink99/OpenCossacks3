unit GB007CBFE4;
interface
type
TVec = record X, Y, Z, W: Single; end;
TW1 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Byte;
  F11: Byte;
end;
TW2 = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TW1;
  function dep_00846754(X: TW1): Boolean;
end;
TW3 = class(TObject)
  Pad0: array[0..$BC-5] of Byte;
  FBC: Integer;
  FC0: Integer;
  FC4: Integer;
  Pad1: array[0..$D0-$C8-1] of Byte;
  FD0: Boolean;
  Pad2: array[0..$F8-$D1-1] of Byte;
  FF8: Integer;
  Pad3: array[0..$108-$FC-1] of Byte;
  F108: TVec;
  Pad4: array[0..$128-$118-1] of Byte;
  F128: Byte;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12(const V: TVec); virtual;
  procedure dep_0056A0B0(O: TW3);
  function dep_0056A5A0: AnsiString;
  procedure dep_00569EB0;
  procedure dep_00569C6C(const S: AnsiString; B: Boolean);
end;
TW4 = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TW3;
end;
TW6 = class(TObject)
  function dep_0050B6D4: TVec;
end;
TW5 = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TW6;
end;
TV007CBFE4 = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TW4;
  F5C: TW5;
  Pad1: array[0..$A4-$60-1] of Byte;
  FA4: TW3;
  Pad2: array[0..$C8-$A8-1] of Byte;
  FC8: TW2;
  procedure sub_007CBFE4;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function TW2.dep_00846754(X: TW1): Boolean; begin Result := False; end;
procedure TW3.V0; begin end; procedure TW3.V1; begin end; procedure TW3.V2; begin end; procedure TW3.V3; begin end;
procedure TW3.V4; begin end; procedure TW3.V5; begin end; procedure TW3.V6; begin end; procedure TW3.V7; begin end;
procedure TW3.V8; begin end; procedure TW3.V9; begin end; procedure TW3.V10; begin end; procedure TW3.V11; begin end;
procedure TW3.V12(const V: TVec); begin end;
procedure TW3.dep_0056A0B0(O: TW3); begin end;
function TW3.dep_0056A5A0: AnsiString; begin Result := ''; end;
procedure TW3.dep_00569EB0; begin end;
procedure TW3.dep_00569C6C(const S: AnsiString; B: Boolean); begin end;
function TW6.dep_0050B6D4: TVec; begin Result.X := 0; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TV007CBFE4.sub_007CBFE4;
var
  E: TW2;
  X: TW1;
  K: Byte;
  A: TW3;
  B: TW3;
begin X := X; Self := Self;
  E := FC8;
  X := E.F3C;
  if E.dep_00846754(X) then begin
    K := X.F11;
    if (K = 0) or (K = 1) then
      FA4.dep_0056A0B0(F58.FA4)
    else if K = 2 then begin
      A := FA4;
      B := F58.FA4;
      A.V12(B.F108);
      if not dep_0040BE30(B.dep_0056A5A0, A.dep_0056A5A0) then begin
        A.FC4 := B.FC4;
        A.FC0 := B.FC0;
        A.F128 := B.F128;
        if B.FBC <> -1 then A.dep_00569EB0;
        A.dep_00569C6C(B.dep_0056A5A0, True);
      end;
      A.FF8 := B.FF8;
    end else begin
      A := FA4;
      if A.FD0 then A.V12(F5C.F68.dep_0050B6D4);
    end;
  end;
end;
end.
