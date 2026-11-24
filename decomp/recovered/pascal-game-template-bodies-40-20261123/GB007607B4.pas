unit GB007607B4;
interface
type
TP007607B4 = class(TObject) destructor Destroy; override; end;
TV007607B4 = class(TP007607B4) destructor Destroy; override; end;
implementation
destructor TP007607B4.Destroy;
begin end;
destructor TV007607B4.Destroy;
begin
  inherited Destroy;
end;
end.
