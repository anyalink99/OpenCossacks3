unit GB008F01C0;
interface
type
TV008F01C0 = class;
TW008F01C0 = class;
TV008F01C0 = class(TObject) Pad0: array[0..759] of Byte; FX: TW008F01C0; procedure sub_008F01C0(Sender: TObject; var Key: Word; Shift: Byte); end;
TW008F01C0 = class(TObject)  procedure dep_007171E4(Sender: TObject; var Key: Word; Shift: Byte); end;
implementation
procedure TW008F01C0.dep_007171E4(Sender: TObject; var Key: Word; Shift: Byte);
begin end;
procedure TV008F01C0.sub_008F01C0(Sender: TObject; var Key: Word; Shift: Byte);
begin if FX <> nil then FX.dep_007171E4(Sender, Key, Shift); end;
end.
