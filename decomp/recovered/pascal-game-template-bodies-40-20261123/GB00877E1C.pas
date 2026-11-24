unit GB00877E1C;
interface
type
TW00877E1C_0 = class;
TV00877E1C = class;
TW00877E1C_0 = class(TObject)

end;
TP00877E1C = class(TObject) destructor Destroy; override; end;
TV00877E1C = class(TP00877E1C)
  Pad0: array[0..267] of Byte;
  F110: TW00877E1C_0;
  destructor Destroy; override;
end;
implementation
destructor TP00877E1C.Destroy;
begin end;
destructor TV00877E1C.Destroy;
begin
  F110.Free;
  inherited Destroy;
end;
end.
