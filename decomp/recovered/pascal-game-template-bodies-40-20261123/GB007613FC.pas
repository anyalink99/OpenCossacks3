unit GB007613FC;
interface
type
TW007613FC_0 = class;
TV007613FC = class;
TW007613FC_2 = class;
TW007613FC_3 = class;
TW007613FC_4 = class;
TW007613FC_5 = class;
TW007613FC_6 = class;
TW007613FC_7 = class;
TW007613FC_8 = class;
TW007613FC_9 = class;
TW007613FC_0 = class(TObject)

end;
TP007613FC = class(TObject) destructor Destroy; override; end;
TV007613FC = class(TP007613FC)
  Pad0: array[0..19] of Byte;
  F18: TW007613FC_0;
  F1C: TW007613FC_2;
  F20: TW007613FC_3;
  F24: TW007613FC_4;
  F28: TW007613FC_5;
  F2C: TW007613FC_6;
  F30: TW007613FC_7;
  F34: TW007613FC_8;
  F38: TW007613FC_9;
  destructor Destroy; override;
end;
TW007613FC_2 = class(TObject)

end;
TW007613FC_3 = class(TObject)

end;
TW007613FC_4 = class(TObject)

end;
TW007613FC_5 = class(TObject)

end;
TW007613FC_6 = class(TObject)

end;
TW007613FC_7 = class(TObject)

end;
TW007613FC_8 = class(TObject)

end;
TW007613FC_9 = class(TObject)

end;
implementation
destructor TP007613FC.Destroy;
begin end;
destructor TV007613FC.Destroy;
begin
  F18.Destroy;
  F1C.Destroy;
  F20.Destroy;
  F24.Destroy;
  F28.Destroy;
  F2C.Destroy;
  F30.Destroy;
  F34.Destroy;
  F38.Destroy;
  inherited Destroy;
end;
end.
