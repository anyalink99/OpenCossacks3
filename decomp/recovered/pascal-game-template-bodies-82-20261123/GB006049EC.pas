unit GB006049EC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TP = class(TObject)
  procedure Assign(Source: TObject); virtual;
end;
TC006040E8 = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: TVec4;
  F1C: TVec4;
  F2C: TVec4;
  F3C: Integer;
  procedure Assign(Source: TObject); override;
end;
implementation
procedure TP.Assign(Source: TObject); begin end;
procedure TC006040E8.Assign(Source: TObject);
begin
  if Source is TC006040E8 then
    with TC006040E8(Source) do begin
      Self.FC := FC;
      Self.F2C := F2C;
      Self.F1C := F1C;
      Self.F3C := F3C;
    end
  else
    inherited Assign(Source);
end;
end.
