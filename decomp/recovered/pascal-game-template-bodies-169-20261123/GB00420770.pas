unit GB00420770;
interface
type
TCustomVariantType = class(TObject)
  FVarType: TVarType;
  function IsClear(const V: TVarData): Boolean; virtual;
  procedure UnaryOp(var Right: TVarData; const Operator: Integer); virtual;
  function _AddRef: Integer; stdcall;
  procedure dep_0042074C;
end;
implementation
procedure TCustomVariantType.dep_0042074C; begin end;
function TCustomVariantType.IsClear(const V: TVarData): Boolean; begin Result := True; end;
function TCustomVariantType._AddRef: Integer; begin Result := 0; end;
procedure TCustomVariantType.UnaryOp(var Right: TVarData; const Operator: Integer);
begin
  dep_0042074C;
end;
end.
