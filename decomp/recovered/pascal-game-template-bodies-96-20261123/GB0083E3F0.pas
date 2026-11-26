unit GB0083E3F0;
//va=83E3F0
//size=117
//sym=TX.sub_0083E3F0
//keep=@TX.sub_0083E3F0
//kc=TC008375F8
interface
type
TBooleanDynArray = array of Boolean;
TC008375F8 = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  FC: string;
  F10: Byte;
  F14: string;
  F18: TBooleanDynArray;
end;
TX = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  FC: string;
  F10: Byte;
  F14: string;
  F18: TBooleanDynArray;
  function sub_0083E3F0(Source: TObject): Boolean;
end;
implementation
function TX.sub_0083E3F0(Source: TObject): Boolean;
begin
  if not F9 and (Source <> Self) and (Source is TC008375F8) then begin
    FC := TC008375F8(Source).FC;
    F10 := TC008375F8(Source).F10;
    F14 := TC008375F8(Source).F14;
    F18 := nil;
    F18 := Copy(TC008375F8(Source).F18, 0, Length(TC008375F8(Source).F18));
    Result := True;
  end else
    Result := False;
end;
end.
