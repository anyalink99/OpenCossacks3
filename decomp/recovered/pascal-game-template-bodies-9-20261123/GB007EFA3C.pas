unit GB007EFA3C;
interface
type
TV007EFA3C = class(TObject) Pad0: array[0..455] of Byte; FX: Pointer; procedure sub_007EFA3C; end;
procedure dep_0089151C(var P);
implementation
procedure dep_0089151C(var P);
begin end;
procedure TV007EFA3C.sub_007EFA3C;
begin if FX <> nil then dep_0089151C(FX); end;
end.
