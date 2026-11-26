unit GB005D3F90;
//va=5D3F90
//size=37
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type
TX = class(TObject)
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  inherited Destroy;
end;
end.
