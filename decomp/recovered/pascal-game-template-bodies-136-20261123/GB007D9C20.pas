unit GB007D9C20;
interface
type
  TX3DArray = array of array of array of Integer;
  TXQuadTree = record
    A: Integer;
    B: Byte;
    C: TX3DArray;
  end;
  TXQuadTrees = array of TXQuadTree;
  TXWorld = class
  public
    F4: Integer;
    F8: Integer;
    FC: array[0..22] of Integer;
    F68: TXQuadTrees;
    procedure dep_007D9A98(I: Integer; A, B: Integer);
    procedure dep_007D9960(I: Integer);
    function sub_007D9C20(P: Integer; B: Byte): TXQuadTree;
  end;
implementation
procedure TXWorld.dep_007D9A98(I: Integer; A, B: Integer); begin end;
procedure TXWorld.dep_007D9960(I: Integer); begin end;
function TXWorld.sub_007D9C20(P: Integer; B: Byte): TXQuadTree;
var
  I: Integer;
begin
  try
    I := High(F68) + 1;
    SetLength(F68, I + 1);
    F68[I].A := P;
    F68[I].B := B;
    dep_007D9A98(I, F4, F8);
    dep_007D9960(I);
    Result := F68[I];
  finally
  end;
end;
end.
