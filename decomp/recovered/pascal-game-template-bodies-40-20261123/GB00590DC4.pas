unit GB00590DC4;
interface
type
TW00590DC4_0 = class;
TV00590DC4 = class;
TW00590DC4_2 = class;
TW00590DC4_0 = class(TObject)

end;
TP00590DC4 = class(TObject) destructor Destroy; override; end;
TV00590DC4 = class(TP00590DC4)
  Pad0: array[0..175] of Byte;
  FB4: TW00590DC4_0;
  FB8: TW00590DC4_2;
  destructor Destroy; override;
end;
TW00590DC4_2 = class(TObject)

end;
implementation
destructor TP00590DC4.Destroy;
begin end;
destructor TV00590DC4.Destroy;
begin
  FB4.Free;
  FB8.Free;
  inherited Destroy;
end;
end.
