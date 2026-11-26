unit GB00867D48;
interface
type
TL = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract;
  procedure v0C; virtual; abstract; procedure v10; virtual; abstract;
  function v14: Integer; virtual; abstract;
  function v18(I: Integer): TObject; virtual; abstract;
  procedure v1C; virtual; abstract; procedure v20; virtual; abstract; procedure v24; virtual; abstract;
  procedure v28; virtual; abstract; procedure v2C; virtual; abstract; procedure v30; virtual; abstract;
  procedure v34; virtual; abstract; procedure v38; virtual; abstract; procedure v3C; virtual; abstract;
  procedure v40; virtual; abstract;
  procedure v44; virtual; abstract;
end;
var
  dep_00905278: TL;
procedure sub_00867D48;
implementation
procedure sub_00867D48;
var I: Integer;
begin
  if dep_00905278 <> nil then begin
    for I := dep_00905278.v14 - 1 downto 0 do
      if dep_00905278.v18(I) <> nil then
        dep_00905278.v18(I).Free;
    dep_00905278.v44;
    dep_00905278.Free;
    dep_00905278 := nil;
  end;
end;
end.
