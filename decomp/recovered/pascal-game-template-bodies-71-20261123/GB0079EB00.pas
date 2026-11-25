//sym TV0079EB00.sub_0079EB00
//extra u/gc79eb00.pas
unit GB0079EB00;
{$G+}
interface
uses GC0079EB00;
type
TF = class(TObject)
  F4: Integer;
  F8: Boolean;
end;
TV0079EB00 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TVec;
  Pad1: array[0..11] of Byte;
  F28: TVec;
  F34: TF;
  Pad2: Integer;
  F3C: Single;
  procedure dep_0079E0BC(P: TF);
  function dep_0079DD60: Boolean;
  procedure dep_0079C340(const P1, P2: TVec; K: Integer; W: Single);
  function dep_0079BE44(const P1, P2: TVec; K: Integer): TVec;
  function dep_0079BDC0(K: Integer): Integer;
  procedure dep_0079DCC4;
  procedure sub_0079EB00(P: TF);
end;
procedure dep_004A3A84(var V: TVec; const Axis: TVec; Angle: Single);
implementation
procedure TV0079EB00.dep_0079E0BC(P: TF); begin end;
function TV0079EB00.dep_0079DD60: Boolean; begin Result := False; end;
procedure TV0079EB00.dep_0079C340(const P1, P2: TVec; K: Integer; W: Single); begin end;
function TV0079EB00.dep_0079BE44(const P1, P2: TVec; K: Integer): TVec; begin Result.X := 0; end;
function TV0079EB00.dep_0079BDC0(K: Integer): Integer; begin Result := 0; end;
procedure TV0079EB00.dep_0079DCC4; begin end;
procedure dep_004A3A84(var V: TVec; const Axis: TVec; Angle: Single); begin end;
procedure TV0079EB00.sub_0079EB00(P: TF);
var A, B: TVec;
begin
  dep_0079E0BC(P);
  if not dep_0079DD60 then begin
    F34.F8 := True;
    B := F10;
    dep_004A3A84(B, dep_008F4A74, -Pi / 2);
    dep_0079C340(F28, B, 1, F3C);
    A := dep_0079BE44(F28, B, 1);
    dep_0079C340(A, B, 0, F3C);
    if dep_0079BDC0(0) = 0 then A := dep_0079BE44(F28, B, 1);
    A := dep_0079BE44(A, B, 0);
    dep_0079C340(A, B, 2, F3C);
    A := dep_0079BE44(A, B, 2);
    dep_0079C340(A, B, 3, F3C);
    dep_0079DCC4;
    P.F8 := True;
  end;
end;
end.
