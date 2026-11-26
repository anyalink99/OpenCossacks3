unit GB00545880;
interface
type TD00404544 = class(TObject)
  constructor dep_00404544;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  function V3(I: Integer): AnsiString; virtual; abstract;
  procedure V4; virtual; abstract;
  function V5: Integer; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11(A: Pointer); virtual; abstract;
end;
TD00404544C = class of TD00404544;
var dep_004229D8: TD00404544C; dep_008FCB00: ^Boolean; dep_008FC6B8: ^Boolean;
procedure dep_00545148(const S: AnsiString);
procedure sub_00545880(A: Pointer);
implementation
constructor TD00404544.dep_00404544; begin end;
procedure dep_00545148(const S: AnsiString); begin end;
procedure sub_00545880(A: Pointer);
var L: TD00404544; S: AnsiString; I: Integer;
begin
  if dep_008FCB00^ and dep_008FC6B8^ then
  begin
    L := dep_004229D8.dep_00404544;
    try
      L.V11(A);
      for I := 0 to L.V5 - 1 do
      begin
        S := L.V3(I);
        dep_00545148(S);
      end;
    finally
      L.Free;
    end;
  end;
end;
end.
