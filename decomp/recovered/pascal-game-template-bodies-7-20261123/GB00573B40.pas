unit GB00573B40;
interface
type
TV00573B40 = class;
TW00573B40 = class;
TV00573B40 = class(TObject) Pad0: array[0..11] of Byte; FX: TW00573B40; function sub_00573B40: AnsiString; end;
TW00573B40 = class(TObject) Pad0: array[0..7] of Byte; FS: AnsiString; Pad1: array[0..3] of Byte; FY: TW00573B40;  end;
implementation
function TV00573B40.sub_00573B40: AnsiString;
begin if FX.FY <> nil then Result := FX.FY.FS else Result := ''; end;
end.
