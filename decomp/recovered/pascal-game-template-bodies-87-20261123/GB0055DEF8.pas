unit GB0055DEF8;
interface
type
TI = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TL;
  F3C: TObject;
  Pad1: array[0..$60-$40-1] of Byte;
  F60: TObject;
  procedure dep_00890834(AComponent: TObject; Operation: Byte);
  procedure sub_0055DEF8(AComponent: TObject; Operation: Byte);
end;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TX.dep_00890834(AComponent: TObject; Operation: Byte); begin end;
procedure TX.sub_0055DEF8(AComponent: TObject; Operation: Byte);
var I: Integer; Item: TI;
begin
  if Operation = 1 then begin
    if F3C = AComponent then F3C := nil;
    if F60 = AComponent then F60 := nil;
    for I := F38.FC - 1 downto 0 do begin
      Item := F38.dep_0089DF30(I);
      if Item.F10 = AComponent then begin
        Item.Free;
        Break;
      end;
    end;
  end;
  dep_00890834(AComponent, Operation);
end;
end.
