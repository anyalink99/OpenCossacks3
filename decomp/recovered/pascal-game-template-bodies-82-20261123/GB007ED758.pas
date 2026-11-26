unit GB007ED758;
interface
type
TF = class(TObject)
  procedure dep_004F0CBC(A: Pointer; var B: Integer; var C: Pointer);
end;
TG = class(TObject)
  Pad: array[0..$34-5] of Byte;
  F34: TF;
end;
TC007EBF04 = class(TObject)
  Pad: array[0..$A4-5] of Byte;
  FA4: TG;
end;
TH = class(TObject)
  F4: Pointer;
end;
TX = class(TObject)
  F4: TH;
  Pad: array[0..$28-9] of Byte;
  F28: Pointer;
  F2C: Integer;
  F30: Pointer;
  function sub_007ED758: Pointer;
end;
implementation
procedure TF.dep_004F0CBC(A: Pointer; var B: Integer; var C: Pointer); begin end;
function TX.sub_007ED758: Pointer;
var H: TH; G: TG;
begin
  Result := nil;
  if F28 <> nil then begin
    if F30 = nil then begin
      H := F4;
      if H <> nil then begin
        Result := H.F4;
        if (Result <> nil) and (TObject(Result) is TC007EBF04) then begin
          G := TC007EBF04(Result).FA4;
          if G <> nil then G.F34.dep_004F0CBC(F28, F2C, F30);
        end;
      end;
    end;
    Result := F30;
  end;
end;
end.
