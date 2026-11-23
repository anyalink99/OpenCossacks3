unit GB0083541C;
interface
type
TV0083541C = class;
TW0083541C = class;
TV0083541C = class(TObject)  procedure sub_0083541C(V: Single); end;
TW0083541C = class(TObject) Pad0: array[0..119] of Byte; FV: Single;  end;
function dep_00514920: TW0083541C;
implementation
function dep_00514920: TW0083541C;
begin Result := nil; end;
procedure TV0083541C.sub_0083541C(V: Single);
begin if dep_00514920 <> nil then dep_00514920.FV := V; end;
end.
