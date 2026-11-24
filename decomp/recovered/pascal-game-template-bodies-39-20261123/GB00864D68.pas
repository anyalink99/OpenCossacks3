unit GB00864D68;
interface
type
TV00864D68 = class;
TW00864D68_1 = class;
TW00864D68_2 = class;
TV00864D68 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  F11: Byte;
  Pad1: array[0..17] of Byte;
  F24: TW00864D68_1;
  procedure dep_00865108;
  procedure sub_00864D68;
end;
TW00864D68_1 = class(TObject)

end;
TW00864D68_2 = class(TObject)
  Pad0: array[0..143] of Byte;
  F94: TW00864D68_1;
end;
function dep_00705944: TW00864D68_2;
implementation
procedure TV00864D68.dep_00865108;
begin end;
function dep_00705944: TW00864D68_2;
begin Result := nil; end;
procedure TV00864D68.sub_00864D68;
var L0: TW00864D68_1;
begin
  L0 := F24;
  if (L0 <> nil) and (dep_00705944.F94 <> L0) then begin
F24.Free;
end;
  F24 := nil;
  F10 := 0;
  F11 := 0;
  dep_00865108;
end;
end.
