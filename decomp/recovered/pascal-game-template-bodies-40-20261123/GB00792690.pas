unit GB00792690;
interface
type
TW00792690_0 = class;
TV00792690 = class;
TW00792690_2 = class;
TW00792690_0 = class(TObject)

end;
TP00792690 = class(TObject) destructor Destroy; override; end;
TV00792690 = class(TP00792690)
  Pad0: array[0..155] of Byte;
  FA0: TW00792690_0;
  Pad1: array[0..19] of Byte;
  FB8: TW00792690_2;
  destructor Destroy; override;
end;
TW00792690_2 = class(TObject)

end;
implementation
destructor TP00792690.Destroy;
begin end;
destructor TV00792690.Destroy;
begin
  FA0.Free;
  FB8.Free;
  inherited Destroy;
end;
end.
