unit GB00610298;
interface
type TV = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6(B: Boolean; N: Int64); virtual; abstract;
end;
procedure sub_00610298(P: TV); stdcall;
implementation

procedure sub_00610298(P: TV); stdcall;
begin
  try
    if P <> nil then P.V6(True, 1);
  except
  end;
end;
end.
