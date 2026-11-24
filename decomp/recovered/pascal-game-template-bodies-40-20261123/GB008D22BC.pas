unit GB008D22BC;
interface
type
TW008D22BC_0 = class;
TV008D22BC = class;
TW008D22BC_2 = class;
TW008D22BC_0 = class(TObject)

end;
TV008D22BC = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW008D22BC_0;
  F34: TW008D22BC_2;
  destructor Destroy; override;
end;
TW008D22BC_2 = class(TObject)

end;
implementation
destructor TV008D22BC.Destroy;
begin
  F30.Free;
  F34.Free;
end;
end.
