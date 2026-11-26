unit GB00621798;
interface
type
TC00612BA4 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  procedure dep_0062183C(B: Byte);
  procedure dep_004C43E0(Source: TObject);
  procedure Assign(Source: TObject);
end;
implementation
procedure TC00612BA4.dep_0062183C(B: Byte); begin end;
procedure TC00612BA4.dep_004C43E0(Source: TObject); begin end;
procedure TC00612BA4.Assign(Source: TObject);
begin
  if Source is TC00612BA4 then
    with TC00612BA4(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.dep_0062183C(F18);
    end;
  dep_004C43E0(Source);
end;
end.
