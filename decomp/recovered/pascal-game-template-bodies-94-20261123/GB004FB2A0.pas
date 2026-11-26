unit GB004FB2A0;
//va=4FB2A0
//size=77
//sym=TX.sub_004FB2A0
//keep=@TX.sub_004FB2A0
interface
type
TOb = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$24-$10-1] of Byte;
  F24: Integer;
  F28: TObject;
  procedure dep_004FAD84;
  function dep_004FB2F0(I: Integer): TOb;
  procedure dep_0089DE2C;
  procedure sub_004FB2A0;
end;
implementation
procedure TX.dep_004FAD84; begin end;
function TX.dep_004FB2F0(I: Integer): TOb; begin Result := nil; end;
procedure TX.dep_0089DE2C; begin end;
procedure TX.sub_004FB2A0;
var I: Integer; O: TOb;
begin
  dep_004FAD84;
  for I := 0 to FC - 1 do
  begin
    O := dep_004FB2F0(I);
    O.F30 := 0;
    O.Free;
  end;
  dep_0089DE2C;
  F24 := -1;
  F28.Free;
  F28 := nil;
end;
end.
