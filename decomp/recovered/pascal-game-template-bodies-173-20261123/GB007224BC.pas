unit GB007224BC;
interface
type
TElem = record A: Integer; B: Integer; end;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: array[0..255] of TElem;
end;
TLst = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00730090(I: Integer): TItem;
end;
TM = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TLst;
end;
T48 = class(TObject)
  function dep_007313E8: TM;
end;
T18 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Byte;
end;
T5C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: T18;
end;
T10 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
end;
TSArr = array[0..1000] of Single;
PSArr = ^TSArr;
TSArr2 = array[0..1000] of PSArr;
PSArr2 = ^TSArr2;
TBArr = array[0..1000] of Byte;
PBArr = ^TBArr;
TBArr2 = array[0..1000] of PBArr;
PBArr2 = ^TBArr2;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: T10;
  Pad1: array[0..$20-$14-1] of Byte;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  Pad2: array[0..$48-$2C-1] of Byte;
  F48: T48;
  Pad3: array[0..$A4-$4C-1] of Byte;
  FA4: PBArr2;
  Pad4: array[0..$AC-$A8-1] of Byte;
  FAC: PSArr2;
  function dep_007281BC: Single;
  procedure sub_007224BC;
end;
implementation
function TLst.dep_00425DDC: Integer; begin Result := 0; end;
function TLst.dep_00730090(I: Integer): TItem; begin Result := nil; end;
function T48.dep_007313E8: TM; begin Result := nil; end;
function TX.dep_007281BC: Single; begin Result := 0; end;
procedure TX.sub_007224BC;
var I, J, N: Integer; H: Single; K: Byte; L: TLst;
begin
  while False and (@Self = nil) do ;
  K := F10.F5C.F18.F18;
  for I := 0 to F20 + F28 - 2 do
    for J := 0 to F24 + F28 - 2 do begin
      H := FAC[I][J];
      L := F48.dep_007313E8.F14;
      for N := 0 to L.dep_00425DDC - 1 do
        if (L.dep_00730090(N).F18[K].A > -1) and (L.dep_00730090(N).FC < H) and (L.dep_00730090(N).F10 > H) and (L.dep_00730090(N).F14 > dep_007281BC) then
          FA4[I][J] := Byte(L.dep_00730090(N).F18[K].A);
    end;
end;
end.
