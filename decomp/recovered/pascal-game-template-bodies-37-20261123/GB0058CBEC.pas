unit GB0058CBEC;
interface
type
TW0058CBEC_0 = class;
TV0058CBEC = class;
TW0058CBEC_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV0058CBEC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0058CBEC_0;
  procedure sub_0058CBEC(A: Integer);
end;
implementation
procedure TW0058CBEC_0.V0;
begin end;
procedure TW0058CBEC_0.V1;
begin end;
procedure TW0058CBEC_0.V2(P0: Integer);
begin end;
procedure TV0058CBEC.sub_0058CBEC(A: Integer);
begin
  FC.V2(A);
end;
end.
