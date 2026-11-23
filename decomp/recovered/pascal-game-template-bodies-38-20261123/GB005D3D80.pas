unit GB005D3D80;
interface
type
TV005D3D80 = class;
TW005D3D80_1 = class;
TW005D3D80_2 = class;
TW005D3D80_3 = class;
TV005D3D80 = class(TObject)
  F4: TW005D3D80_2;
  F8: TW005D3D80_1;
  FC: TW005D3D80_3;
  procedure sub_005D3D80(A: Integer; B: Integer);
end;
TW005D3D80_1 = class(TObject)
  procedure dep_005BD688;
end;
TW005D3D80_2 = class(TObject)
  procedure dep_005BC81C;
end;
TW005D3D80_3 = class(TObject)
  procedure dep_005D00CC;
end;
implementation
procedure TW005D3D80_1.dep_005BD688;
begin end;
procedure TW005D3D80_2.dep_005BC81C;
begin end;
procedure TW005D3D80_3.dep_005D00CC;
begin end;
procedure TV005D3D80.sub_005D3D80(A: Integer; B: Integer);
begin
  try
F8.dep_005BD688;
F4.dep_005BC81C;
FC.dep_005D00CC;
except

end;
end;
end.
