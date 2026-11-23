unit GB00705D10;
interface
type
TV00705D10 = class;
TV00705D10 = class(TObject) Pad0: array[0..163] of Byte; FX: TObject; FY: Pointer; procedure sub_00705D10; end;
procedure dep_00412B18(var Obj);
implementation
procedure dep_00412B18(var Obj);
begin end;
procedure TV00705D10.sub_00705D10;
begin if FX <> nil then begin dep_00412B18(FX); FY := nil; end; end;
end.
