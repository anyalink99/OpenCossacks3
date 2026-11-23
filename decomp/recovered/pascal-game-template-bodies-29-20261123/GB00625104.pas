unit GB00625104;
interface
type
TV00625104 = class;
TW00625104_1 = class;
TW00625104_2 = class;
TW00625104_3 = class;
TV00625104 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00625104_1;
  F10: TW00625104_2;
  Pad1: array[0..3] of Byte;
  F18: Integer;
  procedure sub_00625104(A: TW00625104_3);
end;
TW00625104_1 = class(TObject)
  function dep_0089DF38(P0: TObject): Integer;
  procedure dep_0089DE54(P0: Integer);
end;
TW00625104_2 = class(TObject)
  procedure dep_004A96E8(P0: Integer);
end;
TW00625104_3 = class(TObject)

end;
implementation
function TW00625104_1.dep_0089DF38(P0: TObject): Integer;
begin Result := 0; end;
procedure TW00625104_1.dep_0089DE54(P0: Integer);
begin end;
procedure TW00625104_2.dep_004A96E8(P0: Integer);
begin end;
procedure TV00625104.sub_00625104(A: TW00625104_3);
var L0: Integer;
begin
  L0 := FC.dep_0089DF38(A);
  if L0 <> -1 then begin
FC.dep_0089DE54(L0);
F10.dep_004A96E8(L0);
A.Destroy;
end;
  F18 := -1;
end;
end.
