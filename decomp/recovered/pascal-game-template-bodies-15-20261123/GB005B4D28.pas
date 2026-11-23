unit GB005B4D28;
interface
type
TV005B4D28 = class;
TW005B4D28_1 = class;
TV005B4D28 = class(TObject) F4: Integer; F8: Integer; FC: Integer; F10: Integer; F14: Integer; F18: Integer; procedure sub_005B4D28(A: TW005B4D28_1); end;
TW005B4D28_1 = class(TObject)  procedure dep_005B3FC8(var P0); procedure dep_005B4078(var P0); procedure dep_005B3FA4(var P0); procedure dep_005B406C(var P0); end;
implementation
procedure TW005B4D28_1.dep_005B3FC8(var P0);
begin end;
procedure TW005B4D28_1.dep_005B4078(var P0);
begin end;
procedure TW005B4D28_1.dep_005B3FA4(var P0);
begin end;
procedure TW005B4D28_1.dep_005B406C(var P0);
begin end;
procedure TV005B4D28.sub_005B4D28(A: TW005B4D28_1);
begin A.dep_005B3FC8(F4); A.dep_005B3FC8(F8); A.dep_005B4078(FC); A.dep_005B3FA4(F10); A.dep_005B406C(F14); A.dep_005B3FA4(F18); end;
end.
