unit GB008F0858;
interface
type
TV008F0858 = class;
TP008F0858 = class(TObject) destructor Destroy; override; end;
TV008F0858 = class(TP008F0858)
  procedure dep_008F07E4;
  destructor Destroy; override;
end;
implementation
procedure TV008F0858.dep_008F07E4;
begin end;
destructor TP008F0858.Destroy;
begin end;
destructor TV008F0858.Destroy;
begin
  dep_008F07E4;
  inherited Destroy;
end;
end.
