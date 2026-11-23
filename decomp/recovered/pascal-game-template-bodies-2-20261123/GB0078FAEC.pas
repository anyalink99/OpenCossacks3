unit GB0078FAEC;
interface
type
TV0078FAEC = class;
TW0078FAEC = class;
TV0078FAEC = class(TObject) Pad0: array[0..163] of Byte; FX: TW0078FAEC; procedure sub_0078FAEC(B: Pointer); end;
TW0078FAEC = class(TObject)  procedure dep_0042E0D4(B: Pointer); end;
implementation
procedure TW0078FAEC.dep_0042E0D4(B: Pointer);
begin end;
procedure TV0078FAEC.sub_0078FAEC(B: Pointer);
begin if FX <> nil then FX.dep_0042E0D4(B); end;
end.
