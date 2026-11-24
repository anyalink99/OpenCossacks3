unit GB0057DFD4;
interface
type
TW0057DFD4_0 = class;
TV0057DFD4 = class;
TW0057DFD4_2 = class;
TW0057DFD4_3 = class;
TW0057DFD4_4 = class;
TW0057DFD4_5 = class;
TW0057DFD4_0 = class(TObject)

end;
TP0057DFD4 = class(TObject) destructor Destroy; override; end;
TV0057DFD4 = class(TP0057DFD4)
  Pad0: array[0..611] of Byte;
  F268: TW0057DFD4_0;
  F26C: TW0057DFD4_2;
  F270: TW0057DFD4_3;
  F274: TW0057DFD4_4;
  F278: TW0057DFD4_5;
  destructor Destroy; override;
end;
TW0057DFD4_2 = class(TObject)

end;
TW0057DFD4_3 = class(TObject)

end;
TW0057DFD4_4 = class(TObject)

end;
TW0057DFD4_5 = class(TObject)

end;
implementation
destructor TP0057DFD4.Destroy;
begin end;
destructor TV0057DFD4.Destroy;
begin
  F268.Destroy;
  F26C.Destroy;
  F270.Destroy;
  F274.Destroy;
  F278.Destroy;
  inherited Destroy;
end;
end.
