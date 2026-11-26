unit GB00740878;
interface
type
TPl = class(TObject)
  procedure dep_0078E444(B: Byte);
end;
TA = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TPl;
  Pad1: array[0..$40-$14-1] of Byte;
  F40: Boolean;
end;
TD0079AD10 = class(TA) constructor dep_0079AD10(P: TPl); end;
TD0079AD10C = class of TD0079AD10;
TW = class(TObject)
  Pad0: array[0..$330-5] of Byte;
  F330: TPl;
end;
TV = class(TObject)
  function dep_00710280: TW;
end;
TX = class(TObject)
  F4: TV;
  Pad0: array[0..$108-9] of Byte;
  F108: TPl;
  Pad1: array[0..$130-$10C-1] of Byte;
  F130: TA;
  procedure dep_00741258;
  procedure sub_00740878(P: TObject);
end;
var
  dep_0079135C: TD0079AD10C;
implementation
procedure TPl.dep_0078E444(B: Byte); begin end;
constructor TD0079AD10.dep_0079AD10(P: TPl); begin end;
function TV.dep_00710280: TW; begin Result := nil; end;
procedure TX.dep_00741258; begin end;
procedure TX.sub_00740878(P: TObject);
begin
  dep_00741258;
  F108 := TPl(P);
  if P <> nil then F108.dep_0078E444(2);
  if (F130 = nil) or (F130.F10 <> F108) then begin
    F130.Free;
    F130 := dep_0079135C.dep_0079AD10(F108);
    F130.F40 := True;
  end;
  F4.dep_00710280.F330 := TPl(P);
end;
end.
