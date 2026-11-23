unit GB005221DC;
interface
type
TV005221DC = class;
TW005221DC = class;
TV005221DC = class(TObject) Pad0: array[0..3] of Byte; FX: TW005221DC; function sub_005221DC(B: Pointer): TObject; end;
TW005221DC = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW005221DC.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV005221DC.sub_005221DC(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
