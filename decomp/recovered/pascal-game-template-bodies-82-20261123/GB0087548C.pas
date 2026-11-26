unit GB0087548C;
interface
type
TR = record A, B, C, D: Integer; end;
TB = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TR;
  procedure dep_004E9A90(const R: TR);
end;
TC00873958 = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: Integer;
  FB4: TB;
  FB8: Byte;
  procedure dep_004CEBD0(Source: TObject);
  procedure Assign(Source: TObject);
end;
implementation
procedure TB.dep_004E9A90(const R: TR); begin end;
procedure TC00873958.dep_004CEBD0(Source: TObject); begin end;
procedure TC00873958.Assign(Source: TObject);
begin
  if Source is TC00873958 then
    with TC00873958(Source) do begin
      Self.FB0 := FB0;
      Self.FB4.dep_004E9A90(FB4.F18);
      Self.FB8 := FB8;
    end;
  dep_004CEBD0(Source);
end;
end.
