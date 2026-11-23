unit GB0078EBD8;
interface
type
TV0078EBD8 = class;
TW0078EBD8 = class;
TV0078EBD8 = class(TObject) Pad0: array[0..15] of Byte; FL: TW0078EBD8; function sub_0078EBD8(P: Pointer): Boolean; end;
TW0078EBD8 = class(TObject)  function dep_0089DF38(P: Pointer): Integer; end;
implementation
function TW0078EBD8.dep_0089DF38(P: Pointer): Integer;
begin Result := 0; end;
function TV0078EBD8.sub_0078EBD8(P: Pointer): Boolean;
begin if FL.dep_0089DF38(P) >= 0 then Result := True else Result := False; end;
end.
