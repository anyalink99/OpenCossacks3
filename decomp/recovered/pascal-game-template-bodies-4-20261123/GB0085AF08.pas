unit GB0085AF08;
interface
type
TV0085AF08 = class;
TW0085AF08 = class;
TV0085AF08 = class(TObject) Pad0: array[0..139] of Byte; FX: TW0085AF08; function sub_0085AF08: Integer; end;
TW0085AF08 = class(TObject)  procedure dep_0085A228; end;
implementation
procedure TW0085AF08.dep_0085A228;
begin end;
function TV0085AF08.sub_0085AF08: Integer;
begin if FX <> nil then FX.dep_0085A228; FX := nil; Result := 0; end;
end.
