unit GB008CEF54;
interface
type
TV008CEF54 = class;
TV008CEF54 = class(TObject) Pad0: array[0..7] of Byte; FX: Integer; function dep_0048B57C: Integer; procedure sub_008CEF54; end;
implementation
function TV008CEF54.dep_0048B57C: Integer;
begin Result := 0; end;
procedure TV008CEF54.sub_008CEF54;
begin FX := dep_0048B57C; end;
end.
