unit GB00731E5C;
interface
type
TV00731E5C = class;
TW00731E5C = class;
TV00731E5C = class(TObject) Pad0: array[0..307] of Byte; FL: TW00731E5C; procedure sub_00731E5C(P: Pointer); end;
TW00731E5C = class(TObject)  function dep_0089DF38(P: Pointer): Integer; function dep_0089DD90(P: Pointer): Integer; end;
implementation
function TW00731E5C.dep_0089DF38(P: Pointer): Integer;
begin Result := 0; end;
function TW00731E5C.dep_0089DD90(P: Pointer): Integer;
begin Result := 0; end;
procedure TV00731E5C.sub_00731E5C(P: Pointer);
begin if FL.dep_0089DF38(P) = -1 then FL.dep_0089DD90(P); end;
end.
