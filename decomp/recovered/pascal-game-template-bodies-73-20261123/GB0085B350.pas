unit GB0085B350;
interface
type
TR = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008959F8(const Name: AnsiString): TR;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(R: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TR;
end;
TD008986C0C = class of TD008986C0;
TS = class(TObject)
  procedure dep_0085A2A0(O: TR);
end;
TT = class(TObject)
  procedure dep_0085A86C(O: TR);
end;
TV = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48, F4C, F50, F54, F58, F5C: TS;
  F60: TT;
  F64, F68, F6C, F70, F74, F78: TS;
  F7C: TT;
  Pad1: array[0..$8C-$80-1] of Byte;
  F8C: Boolean;
  procedure sub_0085B350(R: TObject);
end;
var dep_00894E68: TD008986C0C;
  dep_008FAC28: array[0..10] of AnsiString;
  dep_008FAC54: array[0..10] of AnsiString;
implementation
function TR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TR.dep_008959F8(const Name: AnsiString): TR; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(R: TObject); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TR; begin Result := nil; end;
procedure TS.dep_0085A2A0(O: TR); begin end;
procedure TT.dep_0085A86C(O: TR); begin end;
procedure TV.sub_0085B350(R: TObject);
var I: Byte; L: TD008986C0; N: TR;
begin
  L := dep_00894E68.dep_008986C0;
  L.dep_0089917C(R);
  if L.dep_0089909C > 0 then begin
    N := L.dep_008990A4(0).dep_008959F8('Register');
    if N <> nil then
      for I := 0 to 10 do
        dep_008FAC28[I] := N.dep_00896BAC(dep_008FAC54[I], dep_008FAC28[I]);
    N := L.dep_008990A4(0).dep_008959F8('ShadersSM20');
    if N <> nil then begin
      F48.dep_0085A2A0(N.dep_008959F8('HeightField'));
      F4C.dep_0085A2A0(N.dep_008959F8('Default'));
      F50.dep_0085A2A0(N.dep_008959F8('None'));
      F54.dep_0085A2A0(N.dep_008959F8('Grass'));
      F58.dep_0085A2A0(N.dep_008959F8('Decal'));
      F5C.dep_0085A2A0(N.dep_008959F8('DecalCubeMap'));
      F60.dep_0085A86C(N.dep_008959F8('Custom'));
    end;
    N := L.dep_008990A4(0).dep_008959F8('ShadersSM30');
    if N <> nil then begin
      F64.dep_0085A2A0(N.dep_008959F8('HeightField'));
      F68.dep_0085A2A0(N.dep_008959F8('Default'));
      F6C.dep_0085A2A0(N.dep_008959F8('None'));
      F70.dep_0085A2A0(N.dep_008959F8('Grass'));
      F74.dep_0085A2A0(N.dep_008959F8('Decal'));
      F78.dep_0085A2A0(N.dep_008959F8('DecalCubeMap'));
      F7C.dep_0085A86C(N.dep_008959F8('Custom'));
    end;
  end;
  L.Free;
  F8C := False;
end;

end.
