unit GB005DDB8C;
//sym TX.sub_005DDB8C
interface
type
TL = class(TObject)
  procedure dep_00865B5C(O: TObject; P: Integer);
end;
TX = class(TObject)
  F4: TL;
  procedure sub_005DDB8C(P1: TObject; P2: Integer);
end;
function dep_004C32FC(A: TObject; W: Word; C: Integer): TObject;
implementation
function dep_004C32FC(A: TObject; W: Word; C: Integer): TObject; begin Result := nil; end;
procedure TL.dep_00865B5C(O: TObject; P: Integer); begin end;
procedure TX.sub_005DDB8C(P1: TObject; P2: Integer);
var L: TObject;
begin
  P2 := P2;
  L := nil;
  try
    L := dep_004C32FC(P1, $FFFF, 0);
    F4.dep_00865B5C(L, P2);
  finally
    L.Free;
  end;
end;
end.
