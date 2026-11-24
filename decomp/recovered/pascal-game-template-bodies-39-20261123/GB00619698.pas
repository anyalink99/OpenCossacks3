unit GB00619698;
interface
type TD006144D0 = class(TObject) constructor dep_006144D0(P0: TObject); end; TD006144D0C = class of TD006144D0;
type
TV00619698 = class;
TP00619698 = class(TObject) constructor Create; end;
TV00619698 = class(TP00619698)
  Pad0: array[0..7] of Byte;
  FC: TD006144D0;
  F10: TD006144D0;
  constructor Create;
end;
var dep_00611D34: TD006144D0C;
implementation
constructor TD006144D0.dep_006144D0(P0: TObject);
begin end;
constructor TP00619698.Create;
begin end;
constructor TV00619698.Create;
begin
  inherited Create;
  FC := dep_00611D34.dep_006144D0(Self);
  F10 := dep_00611D34.dep_006144D0(Self);
end;
end.
