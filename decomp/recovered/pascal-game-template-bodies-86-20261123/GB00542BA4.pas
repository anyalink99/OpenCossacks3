unit GB00542BA4;
interface
type
TStr = class(TObject)
  procedure V0; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V8; virtual; abstract;
  function Read(var Buffer; Count: Integer): Integer; virtual; abstract;
end;
TPix = packed record W: Word; B: Char; end;
procedure sub_00542BA4(S: TStr; P: PChar; Size: Integer);
implementation
procedure sub_00542BA4(S: TStr; P: PChar; Size: Integer);
var Pix: TPix; EndP: PChar; H: Byte; N: Integer;
begin
  EndP := @P[Size];
  while P < EndP do begin
    S.Read(H, 1);
    if H >= $80 then begin
      S.Read(Pix, 3);
      H := (H and $7F) + 1;
      while H > 0 do begin
        PWord(P)^ := Pix.W;
        P[2] := Pix.B;
        Inc(P, 3);
        Dec(H);
      end;
    end else begin
      N := ((H and $7F) + 1) * 3;
      S.Read(P^, N);
      Inc(P, N);
    end;
  end;
end;
end.
