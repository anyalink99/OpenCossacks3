unit GB008867FC;
interface
type
TV008867FC = class;
TP008867FC = class(TObject) destructor Destroy; override; end;
TV008867FC = class(TP008867FC)
  procedure dep_00886CC8(P0: Integer);
  destructor Destroy; override;
end;
implementation
procedure TV008867FC.dep_00886CC8(P0: Integer);
begin end;
destructor TP008867FC.Destroy;
begin end;
destructor TV008867FC.Destroy;
begin
  dep_00886CC8(0);
  inherited Destroy;
end;
end.
