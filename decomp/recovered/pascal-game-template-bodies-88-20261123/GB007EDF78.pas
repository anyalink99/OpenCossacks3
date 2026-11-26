unit GB007EDF78;
//keep ["TC007EBF04"]
interface
type
TC007EBF04 = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: Int64;
  FD0: Int64;
  FD8: Int64;
  Pad1: array[0..$108-$E0-1] of Byte;
  F108: Int64;
  procedure dep_007EDBD0(Source: TObject);
  procedure dep_004CAB18(Source: TObject);
  procedure Assign(Source: TObject);
end;
implementation
procedure TC007EBF04.dep_007EDBD0(Source: TObject); begin end;
procedure TC007EBF04.dep_004CAB18(Source: TObject); begin end;
procedure TC007EBF04.Assign(Source: TObject);
begin
  if Source is TC007EBF04 then begin
    dep_007EDBD0(Source);
    with TC007EBF04(Source) do begin
      Self.FC8 := FC8;
      Self.FD0 := FD0;
      Self.FD8 := FD8;
      Self.F108 := F108;
    end;
  end;
  dep_004CAB18(Source);
end;
end.
