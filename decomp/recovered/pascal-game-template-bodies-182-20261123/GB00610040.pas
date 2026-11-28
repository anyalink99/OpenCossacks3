unit GB00610040;
interface
type TV = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3(var A: Integer; N: Integer); virtual; abstract;
end;
procedure sub_00610040(P: TV; var A: Integer); stdcall;
implementation
procedure sub_00610040(P: TV; var A: Integer); stdcall;
begin
  try
    if P <> nil then P.V3(A, 4);
  except
  end;
end;
end.
