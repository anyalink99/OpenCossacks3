unit GB007F8F78;
interface
type
TV007F8F78 = class;
TW007F8F78_1 = class;
TP007F8F78 = class(TObject) destructor Destroy; override; end;
TV007F8F78 = class(TP007F8F78)
  Pad0: array[0..43] of Byte;
  F30: TW007F8F78_1;
  procedure dep_007F8E50(P0: Integer);
  procedure dep_007F8D7C(P0: Integer);
  procedure dep_007F8E1C;
  procedure dep_00890768;
  destructor Destroy; override;
end;
TW007F8F78_1 = class(TObject)

end;
implementation
procedure TV007F8F78.dep_007F8E50(P0: Integer);
begin end;
procedure TV007F8F78.dep_007F8D7C(P0: Integer);
begin end;
procedure TV007F8F78.dep_007F8E1C;
begin end;
procedure TV007F8F78.dep_00890768;
begin end;
destructor TP007F8F78.Destroy;
begin end;
destructor TV007F8F78.Destroy;
begin
  dep_007F8E50(0);
  dep_007F8D7C(0);
  dep_007F8E1C;
  dep_00890768;
  F30.Free;
  inherited Destroy;
end;
end.
