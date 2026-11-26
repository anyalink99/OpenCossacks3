unit GB0085B648;
interface
type
PCArr = ^TCArr;
TCArr = array[0..255] of Cardinal;
TP = class(TObject)
  function dep_004C0F3C(G: Integer): Integer;
  procedure dep_004C1094(I, C: Integer);
end;
TL = class(TObject)
  F4: TP;
  Pad0: array[0..$10-9] of Byte;
  F10: set of 0..7;
  Pad1: array[0..$31-$11-1] of Byte;
  F31: Boolean;
  Pad2: array[0..$40-$32-1] of Byte;
  F40: Integer;
  Pad3: array[0..$4C-$44-1] of Byte;
  F4C: Integer;
end;
TOb = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  F65: Byte;
end;
TXLightShader = class(TObject)
  Pad0: array[0..$C0-5] of Byte;
  FC0: TOb;
  function dep_0085ABF8: TL;
  procedure sub_0085B648(B: Byte);
end;
var dep_008FAC3C: Integer;
  dep_008FAC34: Integer;
  dep_008FC9F4: PCArr;
procedure dep_004AFB8C(C: Cardinal); stdcall;
implementation
function TP.dep_004C0F3C(G: Integer): Integer; begin Result := 0; end;
procedure TP.dep_004C1094(I, C: Integer); begin end;
function TXLightShader.dep_0085ABF8: TL; begin Result := nil; end;
procedure dep_004AFB8C(C: Cardinal); stdcall; begin end;
procedure TXLightShader.sub_0085B648(B: Byte);
var L: TL;
begin
  if B = 3 then begin
    L := dep_0085ABF8;
    if (L <> nil) and L.F31 and (5 in L.F10) then begin
      if L.F4C = -1 then L.F4C := L.F4.dep_004C0F3C(dep_008FAC3C);
      if L.F4C >= 0 then L.F4.dep_004C1094(L.F4C, 1);
    end else
      dep_004AFB8C(dep_008FC9F4^[B]);
  end else if B = 7 then begin
    L := dep_0085ABF8;
    if (L <> nil) and L.F31 and (3 in L.F10) and FC0.F64 then begin
      if L.F40 = -1 then L.F40 := L.F4.dep_004C0F3C(dep_008FAC34);
      if L.F40 >= 0 then L.F4.dep_004C1094(L.F40, FC0.F65 + 1);
    end;
    dep_004AFB8C(dep_008FC9F4^[B]);
  end else
    dep_004AFB8C(dep_008FC9F4^[B]);
end;
end.
