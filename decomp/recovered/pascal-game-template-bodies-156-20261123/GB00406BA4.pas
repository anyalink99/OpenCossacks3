unit GB00406BA4;
interface
type
  PDynArrayTypeInfo = ^TDynArrayTypeInfo;
  TDynArrayTypeInfo = packed record
    kind: Byte;
    name: string[0];
    elSize: Longint;
    elType: ^PDynArrayTypeInfo;
    varType: Integer;
  end;
  PPointerArray = ^TPointerArray;
  TPointerArray = array[0..512*1024*1024 - 2] of Pointer;
procedure dep_00403064(E: Byte);
procedure dep_00406B9C(var a: Pointer; typeInfo: Pointer);
procedure dep_00406B94(p: Pointer; typeInfo: Pointer; elemCount: Cardinal);
procedure dep_00402ECC(var P: Pointer; NewSize: Integer);
function dep_00402E7C(Size: Integer): Pointer;
procedure dep_004039EC(var Dest; Count: Integer; Value: Byte);
procedure dep_00406B84(dest, source, typeInfo: Pointer; cnt: Integer);
procedure dep_00403104(const Source; var Dest; Count: Integer);
procedure DynArraySetLength(var a: Pointer; typeInfo: Pointer; dimCnt: Longint; lengthVec: PLongint);
implementation
procedure dep_00403064(E: Byte); begin end;
procedure dep_00406B9C(var a: Pointer; typeInfo: Pointer); begin end;
procedure dep_00406B94(p: Pointer; typeInfo: Pointer; elemCount: Cardinal); begin end;
procedure dep_00402ECC(var P: Pointer; NewSize: Integer); begin end;
function dep_00402E7C(Size: Integer): Pointer; begin Result := nil; end;
procedure dep_004039EC(var Dest; Count: Integer; Value: Byte); begin end;
procedure dep_00406B84(dest, source, typeInfo: Pointer; cnt: Integer); begin end;
procedure dep_00403104(const Source; var Dest; Count: Integer); begin end;
procedure DynArraySetLength(var a: Pointer; typeInfo: Pointer; dimCnt: Longint; lengthVec: PLongint);
var
  i: Integer;
  newLength, oldLength, minLength: Longint;
  elSize: Longint;
  neededSize: Longint;
  p, pp: Pointer;
begin
  while False and (@typeInfo = nil) and (@dimCnt = nil) and (@p = nil) do ;
  p := a;
  newLength := PLongint(lengthVec)^;
  if newLength <= 0 then
  begin
    if newLength < 0 then
      dep_00403064(4);
    dep_00406B9C(a, typeInfo);
    exit;
  end;
  oldLength := 0;
  if p <> nil then
  begin
    Dec(PLongint(p));
    oldLength := PLongint(p)^;
    Dec(PLongint(p));
  end;
  Inc(PChar(typeInfo), Length(PDynArrayTypeInfo(typeInfo).name));
  elSize := PDynArrayTypeInfo(typeInfo).elSize;
  if PDynArrayTypeInfo(typeInfo).elType <> nil then
    typeInfo := PDynArrayTypeInfo(typeInfo).elType^
  else
    typeInfo := nil;
  neededSize := newLength*elSize;
  if neededSize div newLength <> elSize then
    dep_00403064(4);
  Inc(neededSize, Sizeof(Longint)*2);
  if (p = nil) or (PLongint(p)^ = 1) then
  begin
    pp := p;
    if (newLength < oldLength) and (typeInfo <> nil) then
      dep_00406B94(PChar(p) + Sizeof(Longint)*2 + newLength*elSize, typeInfo, oldLength - newLength);
    dep_00402ECC(pp, neededSize);
    p := pp;
  end
  else
  begin
    Dec(PLongint(p)^);
    p := dep_00402E7C(neededSize);
    minLength := oldLength;
    if minLength > newLength then
      minLength := newLength;
    if typeInfo <> nil then
    begin
      dep_004039EC((PChar(p) + Sizeof(Longint)*2)^, minLength*elSize, 0);
      dep_00406B84(PChar(p) + Sizeof(Longint)*2, a, typeInfo, minLength)
    end
    else
      dep_00403104(PChar(a)^, (PChar(p) + Sizeof(Longint)*2)^, minLength*elSize);
  end;
  PLongint(p)^ := 1;
  Inc(PLongint(p));
  PLongint(p)^ := newLength;
  Inc(PLongint(p));
  dep_004039EC((PChar(p) + elSize * oldLength)^, elSize * (newLength - oldLength), 0);
  if dimCnt > 1 then
  begin
    Inc(lengthVec);
    Dec(dimCnt);
    for i := 0 to newLength-1 do
      DynArraySetLength(PPointerArray(p)[i], typeInfo, dimCnt, lengthVec);
  end;
  a := p;
end;
end.
