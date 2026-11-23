unit GB0057A1D0;
interface
type
TW0057A1D0_0 = class;
TW0057A1D0_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV0057A1D0 = class(TObject) procedure sub_0057A1D0(A: TW0057A1D0_0); end;
implementation
procedure TV0057A1D0.sub_0057A1D0(A: TW0057A1D0_0);
begin
  A.FC := (A.FC or 1);
end;
end.
