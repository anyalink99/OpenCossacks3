unit GB0057AFA8;
interface
type
TV0057AFA8 = class;
TP0057AFA8 = class(TObject) destructor Destroy; override; end;
TV0057AFA8 = class(TP0057AFA8)
  Pad0: array[0..247] of Byte;
  FFC: Boolean;
  procedure dep_0057B3A4(P0: Integer);
  procedure dep_0057B814(P0: Integer);
  destructor Destroy; override;
end;
implementation
procedure TV0057AFA8.dep_0057B3A4(P0: Integer);
begin end;
procedure TV0057AFA8.dep_0057B814(P0: Integer);
begin end;
destructor TP0057AFA8.Destroy;
begin end;
destructor TV0057AFA8.Destroy;
begin
  FFC := True;
  dep_0057B3A4(0);
  dep_0057B814(0);
  inherited Destroy;
end;
end.
