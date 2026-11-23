unit GB005BB144;
interface
type
TV005BB144 = class;
TW005BB144 = class;
TV005BB144 = class(TObject) Pad0: array[0..3] of Byte; FX: TW005BB144; procedure sub_005BB144(B: Pointer); end;
TW005BB144 = class(TObject)  procedure dep_005AD12C(B: Pointer); end;
implementation
procedure TW005BB144.dep_005AD12C(B: Pointer);
begin end;
procedure TV005BB144.sub_005BB144(B: Pointer);
begin if FX <> nil then FX.dep_005AD12C(B); end;
end.
