unit GB0071E06C;
interface
type
  TXHeightMap = array of array of Single;
  TXTileMap = array of array of Byte;
  TG = class(TObject)
    Pad0: array[0..$60-5] of Byte;
    F60: TObject;
    procedure dep_0072B780;
  end;
  TX = class(TObject)
    Pad0: array[0..$5C-5] of Byte;
    F5C: TG;
    Pad1: array[0..$7C-$60-1] of Byte;
    F7C, F80, F84, F88: TXHeightMap;
    Pad2: array[0..$98-$8C-1] of Byte;
    F98, F9C, FA0: TXHeightMap;
    FA4, FA8: TXTileMap;
    FAC: TXHeightMap;
    FB0: array of array of Boolean;
    FB4: array of array of Boolean;
    FB8: array of array of Boolean;
    procedure sub_0071E06C;
  end;
implementation
procedure TG.dep_0072B780; begin end;
procedure TX.sub_0071E06C;
begin
  F5C.dep_0072B780;
  SetLength(F7C, 0, 0);
  SetLength(F80, 0, 0);
  SetLength(F84, 0, 0);
  SetLength(F88, 0, 0);
  SetLength(F98, 0, 0);
  SetLength(F9C, 0, 0);
  SetLength(FA0, 0, 0);
  SetLength(FA4, 0, 0);
  SetLength(FA8, 0, 0);
  SetLength(FAC, 0, 0);
  SetLength(FB0, 0, 0);
  SetLength(FB4, 0, 0);
  SetLength(FB8, 0, 0);
  with F5C do
  begin
    F60.Free;
    F60 := nil;
  end;
end;
end.
