unit GB0085B748;
//sym TXLightShader.slot22
interface
type
TCA = array[0..255] of Cardinal;
PCA = ^TCA;
TS = class(TObject)
  F4: TObject;
  Pad: array[0..$10-9] of Byte;
  F10: set of 0..7;
  Pad2: array[0..$31-$11-1] of Byte;
  F31: Boolean;
  Pad3: array[0..$40-$32-1] of Byte;
  F40: Integer;
  Pad4: array[0..$4C-$44-1] of Byte;
  F4C: Integer;
end;
TQ = class(TObject)
  Pad: array[0..$64-5] of Byte;
  F64: Boolean;
  F65: Byte;
end;
TXLightShader = class(TObject)
  Pad: array[0..$C0-5] of Byte;
  FC0: TQ;
  function dep_0085ABF8: TS;
  procedure slot22(P: Byte);
end;
function dep_004C0F3C(O: TObject; N: Integer): Integer;
procedure dep_004C1094(O: TObject; A, B: Integer);
procedure dep_004AFB6C(X: Cardinal); stdcall;
var
  dep_008FAC3C, dep_008FAC34: Integer;
  dep_008FC9F4: PCA;
implementation
function TXLightShader.dep_0085ABF8: TS; begin Result := nil; end;
function dep_004C0F3C(O: TObject; N: Integer): Integer; begin Result := 0; end;
procedure dep_004C1094(O: TObject; A, B: Integer); begin end;
procedure dep_004AFB6C(X: Cardinal); stdcall; begin end;
procedure TXLightShader.slot22(P: Byte);
var S: TS;
begin
  if P = 3 then begin
    S := dep_0085ABF8;
    if (S <> nil) and S.F31 and (5 in S.F10) then begin
      if S.F4C = -1 then S.F4C := dep_004C0F3C(S.F4, dep_008FAC3C);
      if S.F4C >= 0 then dep_004C1094(S.F4, S.F4C, 0);
    end else
      dep_004AFB6C(dep_008FC9F4^[P]);
  end else if P = 7 then begin
    S := dep_0085ABF8;
    if (S <> nil) and S.F31 and (3 in S.F10) and FC0.F64 then begin
      if S.F40 = -1 then S.F40 := dep_004C0F3C(S.F4, dep_008FAC34);
      if S.F40 >= 0 then dep_004C1094(S.F4, S.F40, FC0.F65 + 1);
    end;
    dep_004AFB6C(dep_008FC9F4^[P]);
  end else
    dep_004AFB6C(dep_008FC9F4^[P]);
end;
end.
