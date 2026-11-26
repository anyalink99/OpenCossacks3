unit GB004A2024;
interface
type
TV = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure M4(A, B: Integer); virtual;
end;
TOSWZipReader = class(TObject)
  F4: TV;
  procedure dep_00422B8C(A, B: Integer);
  procedure M16(A, B: Integer);
end;
implementation
procedure TV.V00; begin end;
procedure TV.V01; begin end;
procedure TV.V02; begin end;
procedure TV.V03; begin end;
procedure TV.M4(A, B: Integer); begin end;
procedure TOSWZipReader.dep_00422B8C(A, B: Integer); begin end;
procedure TOSWZipReader.M16(A, B: Integer);
begin
  if F4 <> nil then
    F4.M4(A, B)
  else
    dep_00422B8C(A, B);
end;
end.
