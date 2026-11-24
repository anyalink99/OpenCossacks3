unit GB007EFFF0;
interface
type
TV007EFFF0 = class;
TW007EFFF0_1 = class;
TW007EFFF0_2 = class;
TP007EFFF0 = class(TObject) destructor Destroy; override; end;
TV007EFFF0 = class(TP007EFFF0)
  Pad0: array[0..43] of Byte;
  F30: TW007EFFF0_1;
  Pad1: array[0..15] of Byte;
  F44: TW007EFFF0_2;
  procedure dep_007EFE0C(P0: Integer);
  procedure dep_007EFCC0(P0: Integer);
  procedure dep_007EFDD8;
  procedure dep_00890768;
  destructor Destroy; override;
end;
TW007EFFF0_1 = class(TObject)

end;
TW007EFFF0_2 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TV007EFFF0.dep_007EFE0C(P0: Integer);
begin end;
procedure TV007EFFF0.dep_007EFCC0(P0: Integer);
begin end;
procedure TV007EFFF0.dep_007EFDD8;
begin end;
procedure TV007EFFF0.dep_00890768;
begin end;
procedure TW007EFFF0_2.dep_0089E1B4;
begin end;
destructor TP007EFFF0.Destroy;
begin end;
destructor TV007EFFF0.Destroy;
begin
  dep_007EFE0C(0);
  dep_007EFCC0(0);
  dep_007EFDD8;
  dep_00890768;
  F30.Free;
  F44.dep_0089E1B4;
  inherited Destroy;
end;
end.
