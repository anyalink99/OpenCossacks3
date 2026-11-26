unit GB0083FD88;
interface
type
TC00837910 = class(TObject)
  Pad0: array[0..4] of Byte;
  F9: Boolean;
  Pad1: array[0..1] of Byte;
  FC: Byte;
  Pad2: array[0..2] of Byte;
  F10: Integer;
  F14, F18, F1C: AnsiString;
  F20, F21: Byte;
  Pad3: array[0..1] of Byte;
  F24: Integer;
  F28: AnsiString;
  Pad4: array[0..3] of Byte;
  F30: AnsiString;
  Pad5: array[0..$40-$34-1] of Byte;
  F40: Integer;
  procedure dep_0083FBE4(A: Integer);
  procedure dep_0083FB88(A: Integer);
  function sub_0083FD88(Src: TObject): Boolean;
end;
implementation
procedure TC00837910.dep_0083FBE4(A: Integer); begin end;
procedure TC00837910.dep_0083FB88(A: Integer); begin end;
function TC00837910.sub_0083FD88(Src: TObject): Boolean;
begin
  if (not F9) and (Src <> Self) and (Src is TC00837910) then
  begin
    FC := TC00837910(Src).FC;
    dep_0083FBE4(TC00837910(Src).F10);
    F14 := TC00837910(Src).F14;
    F18 := TC00837910(Src).F18;
    F1C := TC00837910(Src).F1C;
    F20 := TC00837910(Src).F20;
    F21 := TC00837910(Src).F21;
    F24 := TC00837910(Src).F24;
    F30 := TC00837910(Src).F30;
    F28 := TC00837910(Src).F28;
    dep_0083FB88(TC00837910(Src).F40);
    Result := True;
  end
  else
    Result := False;
end;
end.
