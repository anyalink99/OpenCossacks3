unit GB006A9744;
interface
type
TVec3 = record X, Y, Z: Single; end;
TMap = class(TObject)
  F4, F8: Integer;
  FC: array[0..17] of Integer;
  F54: Pointer;
  procedure dep_007D93CC(A, B: Integer; var V: TVec3);
end;
TObjC = class(TObject)
  F4: TMap;
end;
TObjB = class(TObject)
  F4: array[0..21] of Integer;
  F5C: TObjC;
end;
TN = class(TObject)
  F4, F8: Integer;
  FC: AnsiString;
  F10: Boolean;
  F14: array[0..11] of Integer;
  F44: Boolean;
  F48: array[0..5] of Integer;
  F60: AnsiString;
  F64, F68: Integer;
  F6C, F6D: Boolean;
  procedure dep_00767EA4(A, B, C, D: Single);
end;
TObjE = class(TObject)
  function dep_00768DEC: TN;
end;
TObjD = class(TObject)
  F4: array[0..11] of Integer;
  F34: TObjE;
end;
TObjA = class(TObject)
  F4: array[0..17] of Integer;
  F4C: TObjB;
  function dep_00705DE0: TObjD;
end;
function dep_00705944: TObjA;
function sub_006A9744(const S: AnsiString): Integer; stdcall;
implementation
procedure TMap.dep_007D93CC(A, B: Integer; var V: TVec3); begin end;
procedure TN.dep_00767EA4(A, B, C, D: Single); begin end;
function TObjE.dep_00768DEC: TN; begin Result := nil; end;
function TObjA.dep_00705DE0: TObjD; begin Result := nil; end;
function dep_00705944: TObjA; begin Result := nil; end;
function sub_006A9744(const S: AnsiString): Integer; stdcall;
var
  L4: Pointer;
  L8, LC: Integer;
  DA: array of array of Byte;
  L18: TMap;
  L1C, L20, L24, L28: Integer;
  V34: TVec3;
  B: Boolean;
  I, J: Integer;
  N: TN;
  procedure dep_006A94E0;
  begin
    if L4 = nil then
    begin
      L8 := 0;
      LC := 0;
      DA := nil;
    end;
  end;
  function dep_006A9644: Integer;
  begin
    Result := L8 + LC;
  end;
  function dep_006A96BC(X: Integer): Byte;
  begin
    Result := X + L8;
  end;
  function dep_006A9360(const V: TVec3): Integer;
  begin
    Result := L8 + Trunc(V.X);
  end;
begin
  Result := 0;
  if S <> '' then
  begin
    L18 := dep_00705944.F4C.F5C.F4;
    L4 := dep_00705944.F4C.F5C.F4.F54;
    LC := L18.F8 div 2;
    L8 := L18.F4 div 2;
    SetLength(DA, L8, LC);
    dep_006A94E0;
    L1C := dep_006A96BC(dep_006A9644);
    if L1C > 0 then
    begin
      if L18.F8 <= L18.F4 then
        L20 := L18.F8 div 4
      else
        L20 := L18.F4 div 4;
      B := False;
      I := 0;
      while (I < L20) and not B do
      begin
        J := I;
        while (J < L20) and not B do
        begin
          if DA[I][J] = L1C then
          begin
            B := True;
            L24 := I;
            L28 := J;
          end
          else if DA[J][I] = L1C then
          begin
            B := True;
            L24 := J;
            L28 := I;
          end;
          Inc(J);
        end;
        Inc(I);
      end;
      L18.dep_007D93CC(L24 * 2, L28 * 2, V34);
      if B and (dep_006A9360(V34) = 0) then
      begin
        Inc(Result);
        N := dep_00705944.dep_00705DE0.F34.dep_00768DEC;
        N.FC := '@EvadePortal.Left.Top';
        N.F60 := S;
        N.dep_00767EA4(V34.X - 6, V34.Z - 6, V34.X + 6, V34.Z + 6);
        N.F44 := False;
        N.F6D := True;
        N.F10 := True;
      end;
      B := False;
      I := 0;
      while (I < L20) and not B do
      begin
        J := I;
        while (J < L20) and not B do
        begin
          if DA[I][LC - 1 - J] = L1C then
          begin
            B := True;
            L24 := I;
            L28 := LC - 1 - J;
          end
          else if DA[J][LC - 1 - I] = L1C then
          begin
            B := True;
            L24 := J;
            L28 := LC - 1 - I;
          end;
          Inc(J);
        end;
        Inc(I);
      end;
      L18.dep_007D93CC(L24 * 2, L28 * 2, V34);
      if B and (dep_006A9360(V34) = 0) then
      begin
        Inc(Result);
        N := dep_00705944.dep_00705DE0.F34.dep_00768DEC;
        N.FC := '@EvadePortal.Right.Top';
        N.F60 := S;
        N.dep_00767EA4(V34.X - 6, V34.Z - 6, V34.X + 6, V34.Z + 6);
        N.F44 := False;
        N.F6D := True;
        N.F10 := True;
      end;
      B := False;
      I := 0;
      while (I < L20) and not B do
      begin
        J := I;
        while (J < L20) and not B do
        begin
          if DA[L8 - 1 - I][J] = L1C then
          begin
            B := True;
            L24 := L8 - 1 - I;
            L28 := J;
          end
          else if DA[L8 - 1 - J][I] = L1C then
          begin
            B := True;
            L24 := L8 - 1 - J;
            L28 := I;
          end;
          Inc(J);
        end;
        Inc(I);
      end;
      L18.dep_007D93CC(L24 * 2, L28 * 2, V34);
      if B and (dep_006A9360(V34) = 0) then
      begin
        Inc(Result);
        N := dep_00705944.dep_00705DE0.F34.dep_00768DEC;
        N.FC := '@EvadePortal.Left.Bottom';
        N.F60 := S;
        N.dep_00767EA4(V34.X - 6, V34.Z - 6, V34.X + 6, V34.Z + 6);
        N.F44 := False;
        N.F6D := True;
        N.F10 := True;
      end;
      B := False;
      I := 0;
      while (I < L20) and not B do
      begin
        J := I;
        while (J < L20) and not B do
        begin
          if DA[L8 - 1 - I][LC - 1 - J] = L1C then
          begin
            B := True;
            L24 := L18.F8 div 2 - I;
            L28 := L18.F4 div 2 - J;
          end
          else if DA[L8 - 1 - J][LC - 1 - I] = L1C then
          begin
            B := True;
            L24 := L8 - 1 - J;
            L28 := LC - 1 - I;
          end;
          Inc(J);
        end;
        Inc(I);
      end;
      L18.dep_007D93CC(L24 * 2, L28 * 2, V34);
      if B and (dep_006A9360(V34) = 0) then
      begin
        Inc(Result);
        L18.dep_007D93CC(L24 * 2, L28 * 2, V34);
        N := dep_00705944.dep_00705DE0.F34.dep_00768DEC;
        N.FC := '@EvadePortal.Right.Bottom';
        N.F60 := S;
        N.dep_00767EA4(V34.X - 6, V34.Z - 6, V34.X + 6, V34.Z + 6);
        N.F44 := False;
        N.F6D := True;
        N.F10 := True;
      end;
    end;
    DA := nil;
  end;
end;
end.
