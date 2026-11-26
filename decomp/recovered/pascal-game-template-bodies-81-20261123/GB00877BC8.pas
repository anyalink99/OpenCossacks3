unit GB00877BC8;
interface
type
TR = record F0, F4, F8: Integer; end;
TE = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: TR;
  procedure dep_004E9A90(const R: TR);
end;
{$A1}
TC00874798 = class(TObject)
  Pad: array[0..$E0-4-1] of Byte;
  FE0: Integer;
  FE4: Byte;
  Pad2: array[0..2] of Byte;
  FE8: TE;
  FEC: Integer;
  procedure dep_00877B54(A: Integer);
  procedure dep_00877420(Source: TObject);
  procedure sub_00877BC8(Source: TObject);
end;
{$A8}
implementation
procedure TE.dep_004E9A90(const R: TR); begin end;
procedure TC00874798.dep_00877B54(A: Integer); begin end;
procedure TC00874798.dep_00877420(Source: TObject); begin end;
procedure TC00874798.sub_00877BC8(Source: TObject);
begin
  if Source is TC00874798 then
    with TC00874798(Source) do
    begin
      Self.dep_00877B54(FE0);
      Self.FE4 := FE4;
      Self.FE8.dep_004E9A90(FE8.F18);
      Self.FEC := FEC;
    end;
  dep_00877420(Source);
end;
end.
