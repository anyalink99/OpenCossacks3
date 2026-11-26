unit GB00792260;
//va=792260
//size=51
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type
TArr = array of Boolean;
TX = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: array of array of Boolean;
  destructor Destroy; override;
end;

implementation

destructor TX.Destroy;
begin
  F6C := nil;
  inherited Destroy;
end;
end.
