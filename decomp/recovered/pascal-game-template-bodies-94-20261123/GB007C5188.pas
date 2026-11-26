unit GB007C5188;
//va=7C5188
//size=174
//sym=TX.sub_007C5188
//keep=@TX.sub_007C5188
//kc=["TC007C3160"]
interface
type
TS = class(TObject)
  function dep_0056A5A0: string;
end;
TB = class(TObject)
  procedure dep_004C9DF0(B: Boolean);
  procedure dep_004CC298(P: Pointer);
end;
TC007C3160 = class(TB)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Byte;
  Pad1: array[0..2] of Byte;
  FA4: TS;
  function dep_007C32D4: Boolean;
  procedure dep_007C804C(const S: string; X: Integer; Y: Integer);
  procedure dep_007C7300(P: Pointer);
end;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Pointer;
  procedure dep_004CBBA0(A: TC007C3160; B: TB);
  procedure sub_007C5188(A: TC007C3160; B: TB);
end;
var dep_008FC984: Pointer;
implementation
function TS.dep_0056A5A0: string; begin end;
procedure TB.dep_004C9DF0(B: Boolean); begin end;
procedure TB.dep_004CC298(P: Pointer); begin end;
function TC007C3160.dep_007C32D4: Boolean; begin Result := False; end;
procedure TC007C3160.dep_007C804C(const S: string; X: Integer; Y: Integer); begin end;
procedure TC007C3160.dep_007C7300(P: Pointer); begin end;
procedure TX.dep_004CBBA0(A: TC007C3160; B: TB); begin end;
procedure TX.sub_007C5188(A: TC007C3160; B: TB);
begin
  Self := Self; B := B; B := B;
  B.dep_004C9DF0(True);
  dep_004CBBA0(A, B);
  if B is TC007C3160 then
  begin
    B.dep_004CC298(dep_008FC984);
    A := TC007C3160(B);
    if A.dep_007C32D4 then
    begin
      A.dep_007C804C(A.FA4.dep_0056A5A0, 0, 1);
      A.dep_007C7300(FA8);
      A.FA0 := 0;
    end;
  end;
end;
end.
