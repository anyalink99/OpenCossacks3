unit GB007A2BA8;
interface
type
TW007A2BA8_0 = class;
TV007A2BA8 = class;
TW007A2BA8_0 = class(TObject)

end;
TV007A2BA8 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  function dep_007A2A1C: Integer;
  function dep_007A29FC: Integer;
  procedure dep_007A29C4;
  procedure sub_007A2BA8;
end;
procedure dep_00597F54(P0: TObject; P1: Integer);
function dep_00597F88(P0: TObject): Boolean;
procedure dep_00597F8C(P0: TObject; P1: Byte);
procedure dep_005998E4(P0: Integer; const P1: AnsiString);
procedure dep_00599900(P0: Integer; P1: Byte);
implementation
function TV007A2BA8.dep_007A2A1C: Integer;
begin Result := 0; end;
function TV007A2BA8.dep_007A29FC: Integer;
begin Result := 0; end;
procedure TV007A2BA8.dep_007A29C4;
begin end;
procedure dep_00597F54(P0: TObject; P1: Integer);
begin end;
function dep_00597F88(P0: TObject): Boolean;
begin Result := False; end;
procedure dep_00597F8C(P0: TObject; P1: Byte);
begin end;
procedure dep_005998E4(P0: Integer; const P1: AnsiString);
begin end;
procedure dep_00599900(P0: Integer; P1: Byte);
begin end;
procedure TV007A2BA8.sub_007A2BA8;
var L0: TW007A2BA8_0;
begin
  L0 := TW007A2BA8_0(dep_007A2A1C);
  if (dep_007A29FC <> 0) and (L0 <> nil) then begin
dep_00597F54(L0, 0);
if not dep_00597F88(L0) then begin
dep_00597F8C(L0, 1);
end;
dep_005998E4(dep_007A29FC, F18);
dep_00599900(dep_007A29FC, 1);
end;
  dep_007A29C4;
end;
end.
