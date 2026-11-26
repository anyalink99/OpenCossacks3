unit GB0088F1B8;
//M TX.sub_0088F1B8
interface
type
TRec = record A, B, C, D: Integer; end;
TQ = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  function V18(P: Pointer): Boolean; virtual;
  procedure V19; virtual;
  procedure dep_004EB794(const P: TRec);
  procedure dep_004EB760(const P: TRec; A: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$E4-$4-1] of Byte;
  FE4: Integer;
  FA: array[1..32] of TQ;
  function dep_0088F1A0: Pointer;
  procedure sub_0088F1B8(P1: TQ; const P2: TRec; A: Integer);
end;
implementation
procedure TQ.V0; begin end;
procedure TQ.V1; begin end;
procedure TQ.V2; begin end;
procedure TQ.V3; begin end;
procedure TQ.V4; begin end;
procedure TQ.V5; begin end;
procedure TQ.V6; begin end;
procedure TQ.V7; begin end;
procedure TQ.V8; begin end;
procedure TQ.V9; begin end;
procedure TQ.V10; begin end;
procedure TQ.V11; begin end;
procedure TQ.V12; begin end;
procedure TQ.V13; begin end;
procedure TQ.V14; begin end;
procedure TQ.V15; begin end;
procedure TQ.V16; begin end;
procedure TQ.V17; begin end;
function TQ.V18(P: Pointer): Boolean; begin Result := False; end;
procedure TQ.V19; begin end;
procedure TQ.dep_004EB794(const P: TRec); begin end;
procedure TQ.dep_004EB760(const P: TRec; A: Integer); begin end;
function TX.dep_0088F1A0: Pointer; begin Result := nil; end;
procedure TX.sub_0088F1B8(P1: TQ; const P2: TRec; A: Integer);
begin
  if P1.V18(dep_0088F1A0) then Exit;
  if (dep_0088F1A0 <> nil) and FA[FE4].F44 then begin
    FA[FE4].V19;
    FA[FE4].dep_004EB794(P2);
  end;
  Inc(FE4);
  FA[FE4] := P1;
  P1.dep_004EB760(P2, A);
end;
end.
