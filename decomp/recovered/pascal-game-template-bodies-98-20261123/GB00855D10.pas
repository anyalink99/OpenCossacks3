unit GB00855D10;
interface
type TX = class(TObject)
  Pad: array[0..$50-5] of Byte;
  F50: TObject;
  procedure sub_00855D10;
end;
implementation
procedure TX.sub_00855D10;
begin
  if F50 <> nil then begin
    try
      F50.Destroy;
    except
    end;
    F50 := nil;
  end;
end;
end.
