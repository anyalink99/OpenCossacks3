unit GB0051371C;
interface
type
TOSWSoundFileFormat = record
  X: Integer;
  Name: AnsiString;
  Ext: AnsiString;
  Y: Integer;
end;
PFmt = ^TOSWSoundFileFormat;
TL = class(TObject)
  F4: Pointer;
  FCount: Integer;
  function dep_00424D50(I: Integer): Pointer;
  destructor Destroy; override;
end;
TFL = class(TL)
  destructor Destroy; override;
end;
implementation
function TL.dep_00424D50(I: Integer): Pointer; begin Result := nil; end;
destructor TL.Destroy; begin end;
destructor TFL.Destroy;
var I: Integer;
begin
  for I := 0 to FCount - 1 do
    Dispose(PFmt(dep_00424D50(I)));
  inherited Destroy;
end;
end.
