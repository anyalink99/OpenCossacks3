unit GB007ED338;
// sym: TX.sub_007ED338
// kc: TC007EBDC4,TC007EBF04
interface
type
TC007EBDC4 = class(TObject) F4: TObject; end;
TC007EBF04 = class(TObject) Pad: array[4..$A3] of Byte; FA4: Pointer; end;
TX = class(TObject)
  F4: TObject;
  function sub_007ED338: Pointer;
end;
implementation
function TX.sub_007ED338: Pointer;
begin
  if not (F4 is TC007EBDC4) then Result := nil
  else if not (TC007EBDC4(F4).F4 is TC007EBF04) then Result := nil
  else Result := TC007EBF04(TC007EBDC4(F4).F4).FA4;
end;
end.
