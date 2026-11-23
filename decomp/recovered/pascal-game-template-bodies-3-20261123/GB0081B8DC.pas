unit GB0081B8DC;
interface
type
TV0081B8DC = class;
TV0081B8DC = class(TObject) Pad0: array[0..183] of Byte; FB: Boolean; FA: Boolean; function sub_0081B8DC: Boolean; end;
implementation
function TV0081B8DC.sub_0081B8DC: Boolean;
begin if FA then Result := FB else Result := False; end;
end.
