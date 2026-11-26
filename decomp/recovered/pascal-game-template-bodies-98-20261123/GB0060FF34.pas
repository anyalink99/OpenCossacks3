unit GB0060FF34;
interface
type TV = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4(const Buf; N: Integer); virtual; abstract;
end;
procedure sub_0060FF34(P: TV; A: Integer); stdcall;
implementation
procedure sub_0060FF34(P: TV; A: Integer); stdcall;
begin
  try
    if P <> nil then P.V4(A, 1);
  except
  end;
end;
end.
