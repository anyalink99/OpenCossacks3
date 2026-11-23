unit GB00705E8C;
interface
type
TV00705E8C = class(TObject) Pad0: array[0..119] of Byte; FX: TObject; procedure sub_00705E8C; end;
implementation
procedure TV00705E8C.sub_00705E8C;
begin if FX <> nil then begin FX.Free; FX := nil; end; end;
end.
