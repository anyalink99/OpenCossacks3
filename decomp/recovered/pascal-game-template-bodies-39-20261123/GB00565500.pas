unit GB00565500;
interface
type
TV00565500 = class;
TW00565500_1 = class;
TV00565500 = class(TObject)
  Pad0: array[0..339] of Byte;
  F158: TW00565500_1;
  function dep_0056554C: Integer;
  procedure dep_00552DFC;
  procedure sub_00565500;
end;
TW00565500_1 = class(TObject)
  function dep_0089DF30(P0: Integer): Integer;
end;
procedure dep_0056243C(P0: Integer);
implementation
function TV00565500.dep_0056554C: Integer;
begin Result := 0; end;
procedure TV00565500.dep_00552DFC;
begin end;
function TW00565500_1.dep_0089DF30(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_0056243C(P0: Integer);
begin end;
procedure TV00565500.sub_00565500;
var L0: Integer; I1: Integer;
begin
  L0 := dep_0056554C;
  for I1 := 0 to (L0 - 1) do begin
dep_0056243C(F158.dep_0089DF30(I1));
end;
  dep_00552DFC;
end;
end.
