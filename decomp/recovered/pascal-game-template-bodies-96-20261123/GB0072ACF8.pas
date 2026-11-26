unit GB0072ACF8;
//va=72ACF8
//size=137
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type
TX = class(TObject)
  Pad: array[0..$44-5] of Byte;
  F44, F48, F4C, F50, F54, F58, F5C, F60: TObject;
  Pad2: array[0..$74-$64-1] of Byte;
  F74: TObject;
  Pad3: array[0..$98-$78-1] of Byte;
  F98: TObject;
  Pad4: array[0..$AC-$9C-1] of Byte;
  FAC: array of array of Boolean;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  F48.Free; F44.Free; F4C.Free; F50.Free; F54.Free; F58.Free; F5C.Free; F74.Free; F98.Free;
  FAC := nil;
  F60.Free;
  inherited;
end;
end.
