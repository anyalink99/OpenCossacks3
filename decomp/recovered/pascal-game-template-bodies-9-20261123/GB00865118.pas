unit GB00865118;
interface
type
TV00865118 = class(TObject) Pad0: array[0..39] of Byte; FX: TObject; procedure sub_00865118; end;
implementation
procedure TV00865118.sub_00865118;
begin if FX <> nil then begin FX.Free; FX := nil; end; end;
end.
