unit GB007EDB7C;
interface
type
TW007EDB7C_0 = class;
TV007EDB7C = class;
TW007EDB7C_2 = class;
TW007EDB7C_3 = class;
TW007EDB7C_4 = class;
TW007EDB7C_0 = class(TObject)

end;
TP007EDB7C = class(TObject) destructor Destroy; override; end;
TV007EDB7C = class(TP007EDB7C)
  Pad0: array[0..155] of Byte;
  FA0: TW007EDB7C_0;
  Pad1: array[0..63] of Byte;
  FE4: TW007EDB7C_2;
  Pad2: array[0..3] of Byte;
  FEC: TW007EDB7C_3;
  Pad3: array[0..3] of Byte;
  FF4: TW007EDB7C_4;
  destructor Destroy; override;
end;
TW007EDB7C_2 = class(TObject)

end;
TW007EDB7C_3 = class(TObject)

end;
TW007EDB7C_4 = class(TObject)

end;
implementation
destructor TP007EDB7C.Destroy;
begin end;
destructor TV007EDB7C.Destroy;
begin
  FA0.Free;
  FE4.Free;
  FEC.Free;
  FF4.Free;
  inherited Destroy;
end;
end.
