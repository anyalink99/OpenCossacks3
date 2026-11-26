unit GB00542C3C;
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(var Buf; Count: Integer): Integer; virtual;
end;
procedure sub_00542C3C(S: TS; Dest: PChar; Count: Integer);
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
function TS.V3(var Buf; Count: Integer): Integer; begin end;
procedure sub_00542C3C(S: TS; Dest: PChar; Count: Integer);
var Pixel: Integer; EndP: PChar; Hdr: Byte; N: Integer;
begin
  EndP := @Dest[Count];
  while Dest < EndP do
  begin
    S.V3(Hdr, 1);
    if Hdr >= $80 then
    begin
      S.V3(Pixel, 4);
      Hdr := (Hdr and $7F) + 1;
      while Hdr > 0 do
      begin
        PInteger(Dest)^ := Pixel;
        Inc(Dest, 4);
        Dec(Hdr);
      end;
    end
    else
    begin
      N := ((Hdr and $7F) + 1) * 4;
      S.V3(PInteger(Dest)^, N);
      Inc(Dest, N);
    end;
  end;
end;
end.
