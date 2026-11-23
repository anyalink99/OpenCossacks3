unit GB007C7170;
interface
type
TV007C7170 = class;
TV007C7170 = class(TObject) Pad0: array[0..163] of Byte; FX: Pointer; procedure dep_007C7180; procedure sub_007C7170; end;
implementation
procedure TV007C7170.dep_007C7180;
begin end;
procedure TV007C7170.sub_007C7170;
begin if FX <> nil then dep_007C7180; end;
end.
