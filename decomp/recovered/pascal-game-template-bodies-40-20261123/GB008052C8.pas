unit GB008052C8;
interface
type
TV008052C8 = class;
TW008052C8_1 = class;
TP008052C8 = class(TObject) destructor Destroy; override; end;
TV008052C8 = class(TP008052C8)
  Pad0: array[0..155] of Byte;
  FA0: TW008052C8_1;
  procedure dep_00805244;
  destructor Destroy; override;
end;
TW008052C8_1 = class(TObject)

end;
implementation
procedure TV008052C8.dep_00805244;
begin end;
destructor TP008052C8.Destroy;
begin end;
destructor TV008052C8.Destroy;
begin
  dep_00805244;
  FA0.Free;
  inherited Destroy;
end;
end.
