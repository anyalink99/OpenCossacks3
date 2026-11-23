unit GB007F83B8;
interface
type
TV007F83B8 = class(TObject) Pad0: array[0..71] of Byte; FX: Pointer; procedure sub_007F83B8; end;
procedure dep_0089151C(var P);
implementation
procedure dep_0089151C(var P);
begin end;
procedure TV007F83B8.sub_007F83B8;
begin if FX <> nil then dep_0089151C(FX); end;
end.
