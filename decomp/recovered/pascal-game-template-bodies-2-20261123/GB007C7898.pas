unit GB007C7898;
interface
type
TV007C7898 = class;
TW007C7898 = class;
TV007C7898 = class(TObject) Pad0: array[0..159] of Byte; FX: TW007C7898; function sub_007C7898(B: Pointer): TObject; end;
TW007C7898 = class(TObject)  function dep_0056A5A0(B: Pointer): Pointer; end;
implementation
function TW007C7898.dep_0056A5A0(B: Pointer): Pointer;
begin Result := nil; end;
function TV007C7898.sub_007C7898(B: Pointer): TObject;
begin Result := TObject(FX.dep_0056A5A0(B)); end;
end.
