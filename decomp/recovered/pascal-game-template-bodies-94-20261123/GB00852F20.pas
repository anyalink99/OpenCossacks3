unit GB00852F20;
//va=852F20
//size=59
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type

TX = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TObject;
  Pad1: array[0..$C4-$9C-1] of Byte;
  FC4: TObject;
  destructor Destroy; override;
end;

implementation

destructor TX.Destroy;
begin
  F98.Free;
  FC4.Free;
  inherited Destroy;
end;
end.
