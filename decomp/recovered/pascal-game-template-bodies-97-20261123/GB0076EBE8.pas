unit GB0076EBE8;
interface
type TX = class(TObject)
  Pad: array[0..$374-5] of Byte;
  F374: string;
  procedure dep_0076EC94(O: TObject);
  procedure sub_0076EBE8(const S: string);
end;
function dep_004C3618(const S: string): Boolean;
function dep_004C32FC(const S: string; W: Word; B: Boolean): TObject;
function dep_00846924(const S: string): string;
implementation
function dep_004C3618(const S: string): Boolean; begin Result := False; end;
function dep_004C32FC(const S: string; W: Word; B: Boolean): TObject; begin Result := nil; end;
function dep_00846924(const S: string): string; begin Result := ''; end;
procedure TX.dep_0076EC94(O: TObject); begin end;
procedure TX.sub_0076EBE8(const S: string);
var O: TObject; T: string;
begin
  if dep_004C3618(S) then begin
    O := dep_004C32FC(S, $20, False);
    try
      dep_0076EC94(O);
      F374 := dep_00846924(S);
    finally
      O.Free;
    end;
  end;
end;
end.
