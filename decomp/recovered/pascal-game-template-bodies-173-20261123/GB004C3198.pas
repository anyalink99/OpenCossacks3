unit GB004C3198;
interface
uses GC004C3198;
function sub_004C3198(const Path: string; Attr: Integer; out F: TSearchRec): Integer;
implementation
function sub_004C3198(const Path: string; Attr: Integer; out F: TSearchRec): Integer;
begin
  Result := dep_0040CF50(Path, Attr, F);
end;
end.
