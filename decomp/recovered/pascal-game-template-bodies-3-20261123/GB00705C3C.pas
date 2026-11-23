unit GB00705C3C;
interface
type
TV00705C3C = class;
TV00705C3C = class(TObject) Pad0: array[0..247] of Byte; FX: TObject; procedure sub_00705C3C; end;
procedure dep_00412B18(var Obj);
implementation
procedure dep_00412B18(var Obj);
begin end;
procedure TV00705C3C.sub_00705C3C;
begin if FX <> nil then dep_00412B18(FX); end;
end.
