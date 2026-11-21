library D7SystemProbe;

function KeepResource(Name: PChar; CheckOwner: Boolean): LongWord;
begin
  Result := LoadResourceModule(Name, CheckOwner);
end;

procedure KeepDynamic(var Data: Pointer; Info: Pointer; Count: Integer; Shape: PLongint);
begin
  DynArraySetLength(Data, Info, Count, Shape);
end;

function KeepDimensions(Info: PDynArrayTypeInfo): Integer;
begin
  Result := DynArrayDim(Info);
end;

function KeepParse(const Text: string; var ErrorAt: Integer): Int64;
begin
  Val(Text, Result, ErrorAt);
end;

function KeepFormatted(const Input: WideString; Number: LongInt): WideString;
var Work: string;
begin
  Str(Number, Work);
  Result := Input + Work;
end;

exports KeepResource, KeepDynamic, KeepDimensions, KeepParse, KeepFormatted;
begin
end.
