unit GB006D8050;
interface
type
TV006D8050 = class;
TW006D8050_1 = class;
TW006D8050_2 = class;
TW006D8050_3 = class;
TV006D8050 = class(TObject) Pad0: array[0..11] of Byte; F10: TW006D8050_3; F14: Integer; procedure sub_006D8050(A: Integer); end;
TW006D8050_1 = class(TObject)  function dep_004F0DB4(P0: Integer): Integer; end;
TW006D8050_2 = class(TObject) Pad0: array[0..47] of Byte; F34: TW006D8050_1;  end;
TW006D8050_3 = class(TObject) Pad0: array[0..183] of Byte; FBC: TW006D8050_2;  end;
implementation
function TW006D8050_1.dep_004F0DB4(P0: Integer): Integer;
begin Result := 0; end;
procedure TV006D8050.sub_006D8050(A: Integer);
begin F14 := F10.FBC.F34.dep_004F0DB4(A); end;
end.
