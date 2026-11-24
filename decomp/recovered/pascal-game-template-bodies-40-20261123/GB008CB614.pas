unit GB008CB614;
interface
type
TW008CB614_0 = class;
TV008CB614 = class;
TW008CB614_2 = class;
TW008CB614_3 = class;
TW008CB614_0 = class(TObject)

end;
TP008CB614 = class(TObject) destructor Destroy; override; end;
TV008CB614 = class(TP008CB614)
  Pad0: array[0..927] of Byte;
  F3A4: TW008CB614_0;
  F3A8: TW008CB614_2;
  Pad1: array[0..7] of Byte;
  F3B4: TW008CB614_3;
  destructor Destroy; override;
end;
TW008CB614_2 = class(TObject)

end;
TW008CB614_3 = class(TObject)

end;
implementation
destructor TP008CB614.Destroy;
begin end;
destructor TV008CB614.Destroy;
begin
  F3A4.Free;
  F3A8.Free;
  F3B4.Free;
  inherited Destroy;
end;
end.
