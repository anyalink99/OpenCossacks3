library D7SystemProbe;

{ Retains TInterfacedObject (its VMT, IInterface table and adjustor thunks, QueryInterface/_AddRef/_Release):
  the probe library itself is not installed. }
function KeepInterfacedObject: IInterface;
begin
  Result := TInterfacedObject.Create;
end;

exports KeepInterfacedObject;
begin
end.
