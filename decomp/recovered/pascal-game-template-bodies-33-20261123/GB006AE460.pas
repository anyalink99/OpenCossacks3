unit GB006AE460;
interface
type
TW006AE460_0 = class;
TW006AE460_1 = class;
TW006AE460_2 = class;
TW006AE460_0 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: TW006AE460_1;
end;
TW006AE460_1 = class(TObject)
  function dep_00742070: Integer;
  procedure dep_00742890(P0: Byte);
end;
TW006AE460_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006AE460_0;
end;
TV006AE460 = class(TObject) procedure sub_006AE460; end;
function dep_006AE4C4: Boolean;
function dep_00705944: TW006AE460_2;
procedure dep_00795CCC(P0: Integer; P1: Byte);
implementation
function TW006AE460_1.dep_00742070: Integer;
begin Result := 0; end;
procedure TW006AE460_1.dep_00742890(P0: Byte);
begin end;
function dep_006AE4C4: Boolean;
begin Result := False; end;
function dep_00705944: TW006AE460_2;
begin Result := nil; end;
procedure dep_00795CCC(P0: Integer; P1: Byte);
begin end;
procedure TV006AE460.sub_006AE460;
begin
  if dep_006AE4C4 then begin
dep_00795CCC(dep_00705944.F4C.F68.dep_00742070, 1);
end;
  dep_00705944.F4C.F68.dep_00742890(1);
end;
end.
