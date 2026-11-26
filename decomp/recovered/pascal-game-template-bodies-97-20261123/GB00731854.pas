unit GB00731854;
interface
type TX = class(TObject)
  procedure dep_007318EC(T: TObject);
  procedure sub_00731854(S: string);
end;
function dep_004C3618(const S: string): Boolean;
function dep_004C32FC(const S: string; W: Word; B: Boolean): TObject;
implementation
function dep_004C3618(const S: string): Boolean; begin Result := False; end;
function dep_004C32FC(const S: string; W: Word; B: Boolean): TObject; begin Result := nil; end;
procedure TX.dep_007318EC(T: TObject); begin end;
procedure TX.sub_00731854(S: string);
var T: TObject;
begin
  if dep_004C3618(S) then begin
    T := dep_004C32FC(S, $20, False);
    try
      dep_007318EC(T);
    finally
      T.Free;
    end;
  end;
end;
end.
