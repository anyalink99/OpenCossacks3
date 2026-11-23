unit GB00828728;
interface
type
TV00828728 = class;
TW00828728 = class;
TV00828728 = class(TObject) Pad0: array[0..471] of Byte; FL: TW00828728; procedure sub_00828728(P: Pointer); end;
TW00828728 = class(TObject)  function dep_0089DF38(P: Pointer): Integer; function dep_0089DD90(P: Pointer): Integer; end;
implementation
function TW00828728.dep_0089DF38(P: Pointer): Integer;
begin Result := 0; end;
function TW00828728.dep_0089DD90(P: Pointer): Integer;
begin Result := 0; end;
procedure TV00828728.sub_00828728(P: Pointer);
begin if FL.dep_0089DF38(P) = -1 then FL.dep_0089DD90(P); end;
end.
