unit GB004D0CB4;
{$G+}
interface
uses GC004D0CB4;
type
TE = class(TObject)
  function dep_004C00DC: Boolean;
  procedure dep_004C0464;
  procedure dep_004C04C8;
end;
TW18 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TE;
end;
TW1C = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Single;
  function dep_004E9BEC: Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TW18;
  F1C: TW1C;
  F20: Single;
  F24: Single;
  F28: Byte;
  F29: Byte;
  procedure sub_004D0CB4(B: Boolean);
end;
var dep_008F4DF8: Integer;
procedure dep_004AFCFC(P, V: Integer); stdcall;
procedure dep_004AFCEC(P: Integer; V: Single); stdcall;
procedure dep_004AFCF4(P: Integer; V: Pointer); stdcall;
procedure dep_004AFBC4(P: Integer; var V: Integer); stdcall;
implementation
function TE.dep_004C00DC: Boolean; begin Result := False; end;
procedure TE.dep_004C0464; begin end;
procedure TE.dep_004C04C8; begin end;
function TW1C.dep_004E9BEC: Pointer; begin Result := nil; end;
procedure dep_004AFCFC(P, V: Integer); stdcall; begin end;
procedure dep_004AFCEC(P: Integer; V: Single); stdcall; begin end;
procedure dep_004AFCF4(P: Integer; V: Pointer); stdcall; begin end;
procedure dep_004AFBC4(P: Integer; var V: Integer); stdcall; begin end;
procedure TX.sub_004D0CB4(B: Boolean);
var W: TW18;
begin
  W := F18;
  if W.F20 = nil then Exit;
  {$B+}
  B := B and not W.F20.dep_004C00DC;
  {$B-}
  if B then W.F20.dep_004C0464;
  case F28 of
    0: dep_004AFCFC($B65, $2601);
    1: begin
         dep_004AFCFC($B65, $800);
         dep_004AFCEC($B62, F1C.F24);
       end;
    2: begin
         dep_004AFCFC($B65, $801);
         dep_004AFCEC($B62, F1C.F24);
       end;
  end;
  dep_004AFCF4($B66, F1C.dep_004E9BEC);
  dep_004AFCEC($B63, F20);
  dep_004AFCEC($B64, F24);
  if dep_00901BC3 then
    case F29 of
      0: if dep_008F4DF8 = -1 then dep_004AFBC4($855A, dep_008F4DF8)
         else dep_004AFCFC($855A, dep_008F4DF8);
      2: dep_004AFCFC($855A, $855C);
      1: dep_004AFCFC($855A, $855B);
    end;
  if B then F18.F20.dep_004C04C8;
end;
end.
