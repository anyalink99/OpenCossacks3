unit GB004F4210a;
interface
type
  PNode = ^TOctreeNode;
  TOctreeNode = record
    Pad: array[0..$17] of Byte;
    Items: array of Integer;
    Children: array[0..7] of PNode;
  end;
  TX = class(TObject)
    Root: PNode;
    procedure Outer;
  end;
implementation
procedure TX.Outer;

  procedure sub_004F4210(var N: PNode);
  var I: Integer;
  begin
    if N <> nil then
    begin
      for I := 0 to 7 do
        sub_004F4210(N^.Children[I]);
      Dispose(N);
    end;
  end;

begin
  sub_004F4210(Root);
end;
end.
