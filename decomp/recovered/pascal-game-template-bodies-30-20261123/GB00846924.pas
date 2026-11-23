unit GB00846924;
{$G+}
interface
uses GC00846924;
type
TV00846924 = class;
TW00846924_1 = class;
TV00846924 = class(TObject)
  procedure sub_00846924(A: Integer; B: Integer);
end;
TW00846924_1 = class(TObject)

end;
function dep_00403310(P0: Integer): AnsiString;
procedure dep_00846868(const P0: AnsiString; P1: TObject; P2: Integer);
function dep_0047CF44(P0: TObject): AnsiString;
implementation
var
  dep_00900034: TW00846924_1 absolute GC00846924.dep_00900034;
function dep_00403310(P0: Integer): AnsiString;
begin Result := ''; end;
procedure dep_00846868(const P0: AnsiString; P1: TObject; P2: Integer);
begin end;
function dep_0047CF44(P0: TObject): AnsiString;
begin Result := ''; end;
procedure TV00846924.sub_00846924(A: Integer; B: Integer);
begin
  if Pointer(dep_008FD04C) <> nil then begin
dep_00846868(dep_00403310(0), Self, A);
end else begin
dep_00846868(dep_0047CF44(dep_00900034), Self, A);
end;
end;
end.
