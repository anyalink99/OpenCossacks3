unit GB00420724;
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
procedure TCustomVariantType.UnaryOp(var Right: TVarData; const Operator: Integer); begin end;
function TCustomVariantType._AddRef: Integer; begin Result := 0; end;
function TCustomVariantType.IsClear(const V: TVarData): Boolean;
begin
  Result := False;
end;
end.
