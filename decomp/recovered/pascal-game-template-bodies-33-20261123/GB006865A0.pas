unit GB006865A0;
interface
type
TW006865A0_0 = ^TW006865A0_0R;
TW006865A0_1 = class;
TW006865A0_2 = class;
TW006865A0_3 = class;
TW006865A0_4 = ^TW006865A0_4R;
TW006865A0_0R = record
  F0: Integer;
end;
TW006865A0_1 = class(TObject)
  Pad0: array[0..315] of Byte;
  F140: Integer;
  F144: Integer;
end;
TW006865A0_2 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW006865A0_1;
end;
TW006865A0_3 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006865A0_2;
end;
TW006865A0_4R = record
  F0: Integer;
end;
TV006865A0 = class(TObject) procedure sub_006865A0(A: Integer; B: Integer; S0: TW006865A0_4; S1: TW006865A0_0); end;
function dep_00705944: TW006865A0_3;
implementation
function dep_00705944: TW006865A0_3;
begin Result := nil; end;
procedure TV006865A0.sub_006865A0(A: Integer; B: Integer; S0: TW006865A0_4; S1: TW006865A0_0);
begin
  S1.F0 := dep_00705944.F4C.F6C.F140;
  S0.F0 := dep_00705944.F4C.F6C.F144;
end;
end.
