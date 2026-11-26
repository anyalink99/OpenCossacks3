unit GB005F0C68;
interface
type
TL = class(TObject)
  F4: Pointer;
  F8: Integer;
  function dep_00424D50(I: Integer): TObject;
  procedure dep_00424BF0(I: Integer);
end;
TP = class(TObject)
  destructor Destroy; override;
end;
TProfilerManager = class(TP)
  Pad0: array[0..$18-5] of Byte;
  F18: TL;
  destructor Destroy; override;
end;
implementation
function TL.dep_00424D50(I: Integer): TObject; begin Result := nil; end;
procedure TL.dep_00424BF0(I: Integer); begin end;
destructor TP.Destroy; begin end;
destructor TProfilerManager.Destroy;
begin
  while F18.F8 > 0 do begin
    F18.dep_00424D50(F18.F8 - 1).Free;
    F18.dep_00424BF0(F18.F8 - 1);
  end;
  F18.Free;
  inherited Destroy;
end;
end.
