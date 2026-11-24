unit GB007F1AE0;
interface
type
TV007F1AE0 = class;
TW007F1AE0_1 = class;
TP007F1AE0 = class(TObject) destructor Destroy; override; end;
TV007F1AE0 = class(TP007F1AE0)
  Pad0: array[0..15] of Byte;
  F14: TW007F1AE0_1;
  procedure dep_007F19D0(P0: Integer);
  procedure dep_007F83B8;
  destructor Destroy; override;
end;
TW007F1AE0_1 = class(TObject)

end;
implementation
procedure TV007F1AE0.dep_007F19D0(P0: Integer);
begin end;
procedure TV007F1AE0.dep_007F83B8;
begin end;
destructor TP007F1AE0.Destroy;
begin end;
destructor TV007F1AE0.Destroy;
begin
  dep_007F19D0(0);
  F14.Free;
  dep_007F83B8;
  inherited Destroy;
end;
end.
