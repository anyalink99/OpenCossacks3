unit GB007ED858;
interface
type
TV007ED858 = class(TObject) Pad0: array[0..63] of Byte; FX: Pointer; procedure sub_007ED858; end;
procedure dep_0089151C(var P);
implementation
procedure dep_0089151C(var P);
begin end;
procedure TV007ED858.sub_007ED858;
begin if FX <> nil then dep_0089151C(FX); end;
end.
