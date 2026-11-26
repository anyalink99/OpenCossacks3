unit GB0061622C;
//va=61622C
//size=47
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type

TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TObject;
  destructor Destroy; override;
end;

implementation

destructor TX.Destroy;
begin
  F28.Destroy;
  inherited Destroy;
end;
end.
