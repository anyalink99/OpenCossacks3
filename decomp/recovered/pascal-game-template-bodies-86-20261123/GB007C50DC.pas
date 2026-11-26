unit GB007C50DC;
interface
type
TS = class(TObject)
  function dep_0056A5A0: string;
end;
TP = class(TObject)
  procedure dep_004C9DF0(B: Boolean);
  procedure dep_004CC298(P: Pointer);
end;
TC007C3160 = class(TP)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  FA4: TS;
  function dep_007C32D4: Boolean;
  procedure dep_007C804C(const S: string; A, B: Integer);
  procedure dep_007C7300(P: Pointer);
end;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Pointer;
  procedure dep_004C9E8C(P: TP);
  procedure sub_007C50DC(P: TP);
end;
var dep_008FC984: Pointer;
implementation
function TS.dep_0056A5A0: string; begin end;
procedure TP.dep_004C9DF0(B: Boolean); begin end;
procedure TP.dep_004CC298(P: Pointer); begin end;
function TC007C3160.dep_007C32D4: Boolean; begin Result := False; end;
procedure TC007C3160.dep_007C804C(const S: string; A, B: Integer); begin end;
procedure TC007C3160.dep_007C7300(P: Pointer); begin end;
procedure TX.dep_004C9E8C(P: TP); begin end;
procedure TX.sub_007C50DC(P: TP);
begin
  P.dep_004C9DF0(True);
  dep_004C9E8C(P);
  if P is TC007C3160 then begin
    P.dep_004CC298(dep_008FC984);
    if TC007C3160(P).dep_007C32D4 then begin
      TC007C3160(P).dep_007C804C(TC007C3160(P).FA4.dep_0056A5A0, 0, 1);
      TC007C3160(P).dep_007C7300(FA8);
      TC007C3160(P).FA0 := False;
    end;
  end;
end;
end.
