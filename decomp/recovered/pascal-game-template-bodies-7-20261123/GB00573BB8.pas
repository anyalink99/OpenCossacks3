unit GB00573BB8;
interface
type
TV00573BB8 = class;
TW00573BB8 = class;
TV00573BB8 = class(TObject) Pad0: array[0..11] of Byte; FX: TW00573BB8; procedure sub_00573BB8(const Value: AnsiString); end;
TW00573BB8 = class(TObject) Pad0: array[0..7] of Byte; FS: AnsiString; Pad1: array[0..3] of Byte; FY: TW00573BB8;  end;
implementation
procedure TV00573BB8.sub_00573BB8(const Value: AnsiString);
begin if FX.FY <> nil then FX.FY.FS := Value; end;
end.
