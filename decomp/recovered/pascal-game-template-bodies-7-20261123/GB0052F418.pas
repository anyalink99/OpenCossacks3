unit GB0052F418;
interface
type
TV0052F418 = class;
TW0052F418 = class;
TV0052F418 = class(TObject) Pad0: array[0..3] of Byte; FX: TW0052F418; function sub_0052F418(B: Pointer): TObject; end;
TW0052F418 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW0052F418.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV0052F418.sub_0052F418(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
