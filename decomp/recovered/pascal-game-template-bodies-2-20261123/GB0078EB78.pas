unit GB0078EB78;
interface
type
TV0078EB78 = class;
TW0078EB78 = class;
TV0078EB78 = class(TObject) Pad0: array[0..11] of Byte; FL: TW0078EB78; function sub_0078EB78(P: Pointer): Boolean; end;
TW0078EB78 = class(TObject)  function dep_0089DF38(P: Pointer): Integer; end;
implementation
function TW0078EB78.dep_0089DF38(P: Pointer): Integer;
begin Result := 0; end;
function TV0078EB78.sub_0078EB78(P: Pointer): Boolean;
begin if FL.dep_0089DF38(P) >= 0 then Result := True else Result := False; end;
end.
