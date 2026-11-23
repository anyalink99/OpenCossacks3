unit GB00745298;
interface
type
TW00745298_0 = class;
TV00745298 = class;
TW00745298_2 = class;
TW00745298_3 = class;
TW00745298_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV00745298 = class(TObject)
  function dep_00745268: TW00745298_0;
  function dep_007455B0: TW00745298_3;
  procedure sub_00745298;
end;
TW00745298_2 = class(TObject)
  procedure dep_00749D14(P0: Integer);
end;
TW00745298_3 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW00745298_2;
end;
implementation
function TV00745298.dep_00745268: TW00745298_0;
begin Result := nil; end;
function TV00745298.dep_007455B0: TW00745298_3;
begin Result := nil; end;
procedure TW00745298_2.dep_00749D14(P0: Integer);
begin end;
procedure TV00745298.sub_00745298;
begin
  dep_007455B0.F1C.dep_00749D14(dep_00745268.FC);
end;
end.
