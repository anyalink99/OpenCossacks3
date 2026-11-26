unit GB004C3DA0;
interface
type
TB = class(TObject)
  procedure w0; virtual; abstract;
  procedure w1; virtual; abstract;
  procedure w2; virtual; abstract;
  constructor Create(P: Integer); virtual;
end;
TBC = class of TB;
function sub_004C3DA0(O: TB; P: Integer): TB;
implementation
constructor TB.Create(P: Integer); begin end;
function sub_004C3DA0(O: TB; P: Integer): TB;
begin
  if O <> nil then begin
    Result := TBC(O.ClassType).Create(P);
    Exit;
  end;
  Result := nil;
end;
end.
