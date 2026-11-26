unit GB008120E8;
interface
type
TF = class(TObject)
  Pad: array[0..$20-5] of Byte;
  F20: Single;
end;
TOb = class(TObject)
  Pad: array[0..$44-5] of Byte;
  F44: TF;
  function dep_0085135C: Single;
  function dep_0073B660: Single;
  function dep_0073B5E8(A, C: Single): Boolean;
end;
TC0073A8F8 = class(TOb) end;
TE = class(TObject)
  F4, F8: Integer;
  FC: TOb;
end;
TEA = array[0..0] of TE;
PEA = ^TEA;
TLC = class(TObject)
  F4: Integer;
  F8: PEA;
  FC: Integer;
end;
TM = class(TObject)
  function dep_0082F214(X, Y: Integer): TOb;
end;
TD = class(TObject)
  function dep_0082229C(A, C: Single): TLC;
end;
TW = class(TObject)
  function dep_0073B8DC: Integer;
  function dep_0073B9F8(I: Integer): TOb;
end;
TG2 = class(TObject)
  Pad: array[0..$24-5] of Byte;
  F24: TW;
end;
TG = class(TObject)
  Pad: array[0..$5C-5] of Byte;
  F5C: TG2;
end;
TX = class(TObject)
  Pad: array[0..$C8-5] of Byte;
  FC8: TM;
  PadCC: array[0..$D4-$CC-1] of Byte;
  FD4: Integer;
  FD8: Integer;
  FDC: TD;
  function dep_00810498(A, C: Single): Single;
  function sub_008120E8(A, B, C, D: Single): Single;
end;
var dep_008FC414: ^TG;
function dep_004A6AA0(V: Single): Integer;
implementation
function TOb.dep_0085135C: Single; begin Result := 0; end;
function TOb.dep_0073B660: Single; begin Result := 0; end;
function TOb.dep_0073B5E8(A, C: Single): Boolean; begin Result := False; end;
function TM.dep_0082F214(X, Y: Integer): TOb; begin Result := nil; end;
function TD.dep_0082229C(A, C: Single): TLC; begin Result := nil; end;
function TW.dep_0073B8DC: Integer; begin Result := 0; end;
function TW.dep_0073B9F8(I: Integer): TOb; begin Result := nil; end;
function TX.dep_00810498(A, C: Single): Single; begin Result := 0; end;
function dep_004A6AA0(V: Single): Integer; begin Result := 0; end;
function TX.sub_008120E8(A, B, C, D: Single): Single;
var H: Single; L: TLC; O: TOb; I: Integer;
begin
  Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self;
  H := dep_00810498(A, -C);
  O := FC8.dep_0082F214(dep_004A6AA0(A) + FD4 div 2, dep_004A6AA0(C) + FD8 div 2);
  if O <> nil then
    if O.dep_0085135C + O.F44.F20 > H then
      H := O.dep_0085135C + O.F44.F20;
  L := FDC.dep_0082229C(A, C);
  if (L <> nil) and (dep_008FC414^.F5C.F24.dep_0073B8DC > L.FC) then
  begin
    for I := 0 to L.FC - 1 do
    begin
      O := L.F8^[I].FC;
      if (O is TC0073A8F8) and (O.dep_0073B660 > H) then
        H := O.dep_0073B660;
    end;
  end
  else
    for I := 0 to dep_008FC414^.F5C.F24.dep_0073B8DC - 1 do
    begin
      O := dep_008FC414^.F5C.F24.dep_0073B9F8(I);
      if O.dep_0073B5E8(A, C) and (O.dep_0073B660 > H) then
        H := O.dep_0073B660;
    end;
  Result := H + D;
end;
end.
