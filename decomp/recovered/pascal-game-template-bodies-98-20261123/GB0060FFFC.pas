unit GB0060FFFC;
interface
type TV = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4(var A: Integer; B: Integer); virtual; abstract;
end;
procedure sub_0060FFFC(P: TV; var A: Integer; B: Integer); stdcall;
implementation

procedure sub_0060FFFC(P: TV; var A: Integer; B: Integer); stdcall;
begin
  try
    if P <> nil then P.V4(A, B);
  except
  end;
end;
end.
