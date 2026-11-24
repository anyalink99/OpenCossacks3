unit GB007FEFCC;
interface
type
TW007FEFCC_0 = class;
TV007FEFCC = class;
TW007FEFCC_2 = class;
TW007FEFCC_3 = class;
TW007FEFCC_4 = class;
TW007FEFCC_0 = class(TObject)

end;
TP007FEFCC = class(TObject) destructor Destroy; override; end;
TV007FEFCC = class(TP007FEFCC)
  Pad0: array[0..163] of Byte;
  FA8: TW007FEFCC_3;
  FAC: TW007FEFCC_4;
  Pad1: array[0..19] of Byte;
  FC4: TW007FEFCC_0;
  FC8: TW007FEFCC_2;
  destructor Destroy; override;
end;
TW007FEFCC_2 = class(TObject)

end;
TW007FEFCC_3 = class(TObject)
  procedure dep_00402EAC;
end;
TW007FEFCC_4 = class(TObject)
  procedure dep_00402EAC;
end;
implementation
procedure TW007FEFCC_3.dep_00402EAC;
begin end;
procedure TW007FEFCC_4.dep_00402EAC;
begin end;
destructor TP007FEFCC.Destroy;
begin end;
destructor TV007FEFCC.Destroy;
begin
  FC4.Free;
  FC8.Free;
  FA8.dep_00402EAC;
  FAC.dep_00402EAC;
  inherited Destroy;
end;
end.
