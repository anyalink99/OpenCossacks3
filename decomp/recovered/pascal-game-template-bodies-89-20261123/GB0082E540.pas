unit GB0082E540;
interface
type
TOArr = array[0..0] of TObject;
POArr = ^TOArr;
TX = class(TObject)
  F4: Integer;
  F8: POArr;
  FC: Integer;
  procedure dep_0089DE54(I: Integer);
  procedure sub_0082E540;
end;
implementation
procedure TX.dep_0089DE54(I: Integer); begin end;
procedure TX.sub_0082E540;
var I: Integer; O: TObject;
begin
  for I := FC - 1 downto 0 do begin
    O := F8^[I];
    dep_0089DE54(I);
    O.Destroy;
  end;
end;
end.
