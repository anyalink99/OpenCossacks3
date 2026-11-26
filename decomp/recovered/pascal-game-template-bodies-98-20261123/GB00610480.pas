unit GB00610480;
interface
type TV = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13(A: Integer); virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16(A: Integer); virtual; abstract;
end;
procedure sub_00610480(P: TV; A, B: Integer); stdcall;
implementation
procedure sub_00610480(P: TV; A, B: Integer); stdcall;
var O: Pointer;
begin
  O := P;
  try
    if O <> nil then begin
      TV(O).V16(A);
      TV(O).V13(B);
    end;
  except
  end;
end;
end.
