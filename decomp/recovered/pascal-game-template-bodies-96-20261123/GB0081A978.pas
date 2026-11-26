unit GB0081A978;
//va=81A978
//size=194
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type
TCell48 = record A: array[0..11] of Integer; end;
TCacheCellsLine = array of TCell48;
TV44 = record A: array[0..10] of Integer; end;
TMultMaterialVertexDataArray = array of TV44;
TQ80 = record A: array[0..19] of Integer; end;
TMultMaterialQuadDataArray = array of TQ80;
TMultMaterialGroupData = record
  A, B: Integer;
  Quads: TMultMaterialQuadDataArray;
  C: Integer;
end;
TMultMaterialGroupDataArray = array of TMultMaterialGroupData;
TOb = class(TObject)
  procedure dep_0089E1B4;
end;
TX = class(TObject)
  F4: array of TCacheCellsLine;
  Pad: array[0..$34-8-1] of Byte;
  F34: TOb;
  F38: TObject;
  Pad2: array[0..$1B8-$3C-1] of Byte;
  F1B8: TMultMaterialVertexDataArray;
  F1BC: Integer;
  F1C0: TMultMaterialGroupDataArray;
  destructor Destroy; override;
end;
implementation
procedure TOb.dep_0089E1B4; begin end;
destructor TX.Destroy;
var I: Integer;
begin
  F34.dep_0089E1B4;
  F38.Free;
  for I := 0 to Length(F4) - 1 do F4[I] := nil;
  F4 := nil;
  F1B8 := nil;
  for I := 0 to Length(F1C0) - 1 do F1C0[I].Quads := nil;
  F1C0 := nil;
  inherited;
end;
end.
