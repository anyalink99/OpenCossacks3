unit GB007A416C;
interface
type
TW007A416C_0 = class;
TV007A416C = class;
TW007A416C_2 = class;
TW007A416C_0 = class(TObject)

end;
TP007A416C = class(TObject) destructor Destroy; override; end;
TV007A416C = class(TP007A416C)
  Pad0: array[0..31] of Byte;
  F24: TW007A416C_0;
  Pad1: array[0..15] of Byte;
  F38: TW007A416C_2;
  destructor Destroy; override;
end;
TW007A416C_2 = class(TObject)

end;
implementation
destructor TP007A416C.Destroy;
begin end;
destructor TV007A416C.Destroy;
begin
  F24.Free;
  F38.Free;
  inherited Destroy;
end;
end.
