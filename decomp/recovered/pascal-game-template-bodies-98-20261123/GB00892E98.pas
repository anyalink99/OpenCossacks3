unit GB00892E98;
interface
type TX = class(TObject)
  F4: Pointer;
  procedure dep_00892A90;
  procedure dep_00892EEC;
  procedure sub_00892E98;
end;
implementation
procedure TX.dep_00892A90; begin end;
procedure TX.dep_00892EEC; begin end;
procedure TX.sub_00892E98;
  procedure dep_00892C68(P: Pointer);
  begin
    if P = Self then Exit;
  end;
begin
  try
    dep_00892A90;
    if F4 <> nil then begin
      dep_00892C68(nil);
      dep_00892EEC;
    end;
  except
  end;
end;
end.
