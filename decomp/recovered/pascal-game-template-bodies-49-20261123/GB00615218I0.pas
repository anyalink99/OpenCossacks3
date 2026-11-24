unit GB00615218I0;
{$G+}
interface
uses GC00615218;
type
TW00615218_0 = class;
TW00615218_1 = class;
TW00615218_2 = class;
TV00615218 = class;
TW00615218_4 = class;
TW00615218_5 = class;
TW00615218_0 = class(TObject)
  Pad0: array[0..695] of Byte;
  F2BC: TW00615218_1;
end;
TW00615218_1 = class(TObject)
  Pad0: array[0..535] of Byte;
  F21C: TW00615218_4;
end;
TW00615218_2 = class(TObject)

end;
TV00615218 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  procedure sub_00615218(var A: AnsiString);
end;
TW00615218_4 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_005A1F60(P0: Integer): TW00615218_5;
end;
TW00615218_5 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
end;
function dep_00710248(P0: TObject): TW00615218_0;
implementation
var
  dep_008FA508: TW00615218_2 absolute GC00615218.dep_008FA508;
function TW00615218_4.dep_00425DDC: Integer;
begin Result := 0; end;
function TW00615218_4.dep_005A1F60(P0: Integer): TW00615218_5;
begin Result := nil; end;
function dep_00710248(P0: TObject): TW00615218_0;
begin Result := nil; end;
procedure TV00615218.sub_00615218(var A: AnsiString);
var L0: TW00615218_1;
begin
  L0 := dep_00710248(dep_008FA508).F2BC;
  if ((F14) >= 0) and ((F14) < L0.F21C.dep_00425DDC) then begin
A := L0.F21C.dep_005A1F60(F14).FC;
end else begin
A := '';
end;
end;
end.
