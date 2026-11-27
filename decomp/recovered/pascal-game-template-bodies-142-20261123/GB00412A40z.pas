unit GB00412A40z;
interface
type
PR = ^TR;
TR = record Pad: array[0..2] of Integer; Cnt: Cardinal; end;
TQ = record A: array[0..4] of Integer; end;
TX = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: TQ;
  F20: Pointer;
  F24: Cardinal;
  procedure dep_00412924;
  procedure dep_00412918;
  procedure M;
end;
procedure dep_0041274C(A: Pointer; var P: PR);
function dep_00408244: Cardinal;
procedure dep_00412538(X: Integer); stdcall;
function dep_004126A0(var R: TQ): Integer;
function dep_004126AC(var R: TQ): Integer;
implementation
procedure TX.dep_00412924; begin end;
procedure TX.dep_00412918; begin end;
procedure dep_0041274C(A: Pointer; var P: PR); begin end;
function dep_00408244: Cardinal; begin Result := 0; end;
procedure dep_00412538(X: Integer); stdcall; begin end;
function dep_004126A0(var R: TQ): Integer; begin Result := 0; end;
function dep_004126AC(var R: TQ): Integer; begin Result := 0; end;
procedure TX.M;
var P: PR; B: Boolean; I: Integer;
begin
  dep_0041274C(F20, P);
  Inc(P^.Cnt);
  B := P^.Cnt > 1;
  if (dep_00408244 <> F24) and not B then begin
    dep_00412924;
    while dep_004126AC(FC) <= 0 do begin
      I := dep_004126A0(FC);
      repeat
      if I = $FFFF then dep_00412918;
      dep_00412538(0);
      dep_00412924;
      until True;
    end;
  end;
end;
end.
