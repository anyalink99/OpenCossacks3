unit GB0089EDC4;
interface
type
TV0089EDC4 = class;
TW0089EDC4 = class;
TV0089EDC4 = class(TObject) Pad0: array[0..763] of Byte; FX: TW0089EDC4; function sub_0089EDC4(B: Pointer): TObject; end;
TW0089EDC4 = class(TObject)  function dep_0048BB34(B: Pointer): Pointer; end;
implementation
function TW0089EDC4.dep_0048BB34(B: Pointer): Pointer;
begin Result := nil; end;
function TV0089EDC4.sub_0089EDC4(B: Pointer): TObject;
begin Result := TObject(FX.dep_0048BB34(B)); end;
end.
