unit GB00615270;
{$G+}
interface
uses GC00615270;
type
TW00615270_0 = class;
TW00615270_1 = class;
TW00615270_2 = class;
TW00615270_3 = class;
TV00615270 = class;
TW00615270_0 = class(TObject)
  Pad0: array[0..535] of Byte;
  F21C: TW00615270_1;
end;
TW00615270_1 = class(TObject)
  function dep_005A1F74(P0: Integer): Integer;
end;
TW00615270_2 = class(TObject)
  Pad0: array[0..695] of Byte;
  F2BC: TW00615270_0;
end;
TW00615270_3 = class(TObject)

end;
TV00615270 = class(TObject)
  procedure dep_006151E4(P0: Integer);
  procedure sub_00615270(A: Integer);
end;
function dep_00710248(P0: TObject): TW00615270_2;
implementation
var
  dep_008FA508: TW00615270_3 absolute GC00615270.dep_008FA508;
function TW00615270_1.dep_005A1F74(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00615270.dep_006151E4(P0: Integer);
begin end;
function dep_00710248(P0: TObject): TW00615270_2;
begin Result := nil; end;
procedure TV00615270.sub_00615270(A: Integer);
begin
  dep_006151E4(dep_00710248(dep_008FA508).F2BC.F21C.dep_005A1F74(A));
end;
end.
