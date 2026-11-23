unit GB0086FD08;
interface
type
TV0086FD08 = class;
TW0086FD08_1 = class;
TW0086FD08_2 = class;
TW0086FD08_3 = class;
TW0086FD08_4 = class;
TV0086FD08 = class(TObject) Pad0: array[0..3] of Byte; F8: TW0086FD08_4; Pad1: array[0..51] of Byte; F40: Integer; procedure sub_0086FD08(A: Integer); end;
TW0086FD08_1 = class(TObject)  function dep_005515FC(P0: Integer): Integer; end;
TW0086FD08_2 = class(TObject) Pad0: array[0..283] of Byte; F120: TW0086FD08_1;  end;
TW0086FD08_3 = class(TObject) Pad0: array[0..155] of Byte; FA0: TW0086FD08_2;  end;
TW0086FD08_4 = class(TObject) Pad0: array[0..159] of Byte; FA4: TW0086FD08_3;  end;
implementation
function TW0086FD08_1.dep_005515FC(P0: Integer): Integer;
begin Result := 0; end;
procedure TV0086FD08.sub_0086FD08(A: Integer);
begin F40 := F8.FA4.FA0.F120.dep_005515FC(A); end;
end.
