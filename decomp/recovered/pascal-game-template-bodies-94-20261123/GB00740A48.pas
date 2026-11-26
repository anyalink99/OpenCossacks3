unit GB00740A48;
interface
type
TX = class(TObject)
  Pad0: array[0..$F0-5] of Byte;
  FF0: TObject;
  FF4: TObject;
  Pad1: array[0..$100-$F8-1] of Byte;
  F100: TObject;
  Pad2: array[0..$12C-$104-1] of Byte;
  F12C: TObject;
  F130: TObject;
  Pad3: array[0..$18C-$134-1] of Byte;
  F18C: TObject;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  F12C.Destroy;
  FF0.Destroy;
  FF4.Destroy;
  F100.Destroy;
  F130.Free;
  F18C.Free;
  inherited Destroy;
end;
end.
