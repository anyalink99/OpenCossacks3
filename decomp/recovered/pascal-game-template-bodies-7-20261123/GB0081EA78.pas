unit GB0081EA78;
interface
type
TV0081EA78 = class;
TV0081EA78 = class(TObject) Pad0: array[0..175] of Byte; FA: Integer; FB: Integer; Pad1: array[0..207] of Byte; FDirty: Boolean; function dep_0081C5D8(Value: Integer): Integer; procedure sub_0081EA78(Value: Integer); end;
implementation
function TV0081EA78.dep_0081C5D8(Value: Integer): Integer;
begin Result := 0; end;
procedure TV0081EA78.sub_0081EA78(Value: Integer);
begin if Value < 128 then Value := 128; Value := dep_0081C5D8(Value); FA := Value; FB := Value; FDirty := True; end;
end.
