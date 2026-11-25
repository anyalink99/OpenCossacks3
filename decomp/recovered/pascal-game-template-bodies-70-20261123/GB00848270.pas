unit GB00848270;
interface
type
TV00848270 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Get(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function GetCount: Integer; virtual;
  procedure dep_00848200(I: Integer; const S: AnsiString);
  procedure dep_00848180(I, J: Integer; const S: AnsiString);
  function dep_00847F38(const A, B, C: AnsiString; K, N: Integer; var P8, PC, P10: Integer): Boolean;
  procedure sub_00848270;
end;
function dep_00848078(const S, A, B: AnsiString): Boolean;
implementation
procedure TV00848270.V0; begin end;
procedure TV00848270.V1; begin end;
procedure TV00848270.V2; begin end;
function TV00848270.Get(I: Integer): AnsiString; begin Result := ''; end;
procedure TV00848270.V4; begin end;
function TV00848270.GetCount: Integer; begin Result := 0; end;
procedure TV00848270.dep_00848200(I: Integer; const S: AnsiString); begin end;
procedure TV00848270.dep_00848180(I, J: Integer; const S: AnsiString); begin end;
function TV00848270.dep_00847F38(const A, B, C: AnsiString; K, N: Integer; var P8, PC, P10: Integer): Boolean; begin Result := False; end;
function dep_00848078(const S, A, B: AnsiString): Boolean; begin Result := False; end;
procedure TV00848270.sub_00848270;
var N, I8, IC, I10, K: Integer;
begin
  K := 0;
  N := GetCount - 1;
  while dep_00847F38('#vendor_ifdef', '#vendor_endif', '#vendor_else', K, N, I8, IC, I10) do begin
    if dep_00848078(Get(I8), ' ', '#vendor_') then begin
      if I10 = -1 then begin
        dep_00848200(I8, '//');
        dep_00848200(IC, '//');
      end else begin
        dep_00848200(I8, '//');
        dep_00848180(I10, IC, '//');
      end;
    end else begin
      if I10 = -1 then
        dep_00848180(I8, IC, '//')
      else begin
        dep_00848180(I8, I10, '//');
        dep_00848200(IC, '//');
      end;
    end;
    K := IC + 1;
  end;
end;
end.
