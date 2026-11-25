unit GB00731184;
interface
type
TW00731184_0 = class(TObject)
  function dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
  function dep_008959F8(const Name: AnsiString): TW00731184_0;
end;
TW00731184_1 = class(TObject)
  procedure dep_0072FE84(N: TW00731184_0);
end;
TW00731184_2 = class(TObject)
  procedure dep_007300C4(N: TW00731184_0);
end;
TW00731184_3 = class(TObject)
  procedure dep_00730988(N: TW00731184_0);
end;
TW00731184_4 = class(TObject)
  procedure dep_00730E94(N: TW00731184_0);
end;
TW00731184_5 = class(TObject)
  procedure dep_00731028(N: TW00731184_0);
end;
TV00731184 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: TW00731184_1;
  F14: TW00731184_2;
  F18: TW00731184_3;
  F1C: TW00731184_4;
  Pad1: array[0..3] of Byte;
  F24: array[0..3] of TW00731184_5;
  procedure sub_00731184(A: TW00731184_0);
end;
function dep_005768F8(I: Byte): AnsiString;
implementation
function dep_005768F8(I: Byte): AnsiString;
begin Result := ''; end;
function TW00731184_0.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
begin Result := ''; end;
function TW00731184_0.dep_008959F8(const Name: AnsiString): TW00731184_0;
begin Result := nil; end;
procedure TW00731184_1.dep_0072FE84(N: TW00731184_0);
begin end;
procedure TW00731184_2.dep_007300C4(N: TW00731184_0);
begin end;
procedure TW00731184_3.dep_00730988(N: TW00731184_0);
begin end;
procedure TW00731184_4.dep_00730E94(N: TW00731184_0);
begin end;
procedure TW00731184_5.dep_00731028(N: TW00731184_0);
begin end;
procedure TV00731184.sub_00731184(A: TW00731184_0);
var N: TW00731184_0; I: Byte;
begin
  if A <> nil then begin
    FC := A.dep_00896BAC('Name', '');
    N := A.dep_008959F8('HeightTileZones');
    F10.dep_0072FE84(N);
    N := A.dep_008959F8('AngleTileZones');
    F14.dep_007300C4(N);
    N := A.dep_008959F8('PatternCovers');
    F18.dep_00730988(N);
    N := A.dep_008959F8('LocalPresets');
    F1C.dep_00730E94(N);
    N := A.dep_008959F8('LightPatterns');
    if N <> nil then
      for I := 0 to 3 do
        F24[I].dep_00731028(N.dep_008959F8(dep_005768F8(I)));
  end;
end;
end.
