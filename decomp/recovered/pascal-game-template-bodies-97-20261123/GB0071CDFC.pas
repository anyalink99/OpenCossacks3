unit GB0071CDFC;
interface
type TX = class(TObject)
  procedure dep_0071CE94(T: TObject);
  procedure sub_0071CDFC(S: string);
end;
function dep_004C3618(const S: string): Boolean;
function dep_004C32FC(const S: string; W: Word; B: Boolean): TObject;
implementation
function dep_004C3618(const S: string): Boolean; begin Result := False; end;
function dep_004C32FC(const S: string; W: Word; B: Boolean): TObject; begin Result := nil; end;
procedure TX.dep_0071CE94(T: TObject); begin end;
procedure TX.sub_0071CDFC(S: string);
var T: TObject;
begin
  if dep_004C3618(S) then begin
    T := dep_004C32FC(S, $20, False);
    try
      dep_0071CE94(T);
    finally
      T.Free;
    end;
  end;
end;
end.
