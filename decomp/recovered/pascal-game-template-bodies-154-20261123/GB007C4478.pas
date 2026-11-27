unit GB007C4478;
// sym: TL007C4478.sub_007C4478
interface
type
P29 = ^T29;
T29 = record
  Pad0: array[0..$29-1] of Byte;
  F29: Boolean;
  Pad1: array[0..$30-$2A-1] of Byte;
  F30: Single;
end;
P5C = ^T5C;
T5C = record
  F0: Integer;
  case Integer of
    0: (F4: P29);
    1: (G4: P29);
end;
T98 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: P5C;
  F60: Single;
end;
T90 = class(TObject)
  procedure dep_0085A694(Q: Pointer);
end;
T88 = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: T90;
end;
T64 = class(TObject)
  Pad0: array[0..$108-5] of Byte;
  F108: Byte;
end;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: T64;
end;
TA4 = class(TObject)
  procedure dep_00569104(P: TP; S: Single);
end;
TL007C4478 = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: T98;
  Pad1: array[0..3] of Byte;
  FA0: Boolean;
  Pad2: array[0..2] of Byte;
  FA4: TA4;
  Pad3: array[0..$194-$A8-1] of Byte;
  F194: Pointer;
  function dep_004C9D90: Integer;
  procedure dep_007C46B8(P: TP);
  procedure sub_007C4478(P: TP; B1, B2: Boolean);
end;
function dep_0088F1A0(O: T64): T88;
implementation
procedure T90.dep_0085A694(Q: Pointer); begin end;
procedure TA4.dep_00569104(P: TP; S: Single); begin end;
function TL007C4478.dep_004C9D90: Integer; begin Result := 0; end;
procedure TL007C4478.dep_007C46B8(P: TP); begin end;
function dep_0088F1A0(O: T64): T88; begin Result := nil; end;
procedure TL007C4478.sub_007C4478(P: TP; B1, B2: Boolean);
var R: T98;
begin
  if not B1 or not FA0 then Exit;
  R := F98;
  if (F194 <> nil) and (P.F64.F108 and 8 <> 0) then
    dep_0088F1A0(P.F64).F90.dep_0085A694(F194);
  FA4.dep_00569104(P, R.F60);
  if dep_004C9D90 <= 1 then Exit;
  if not B2 then Exit;
  if (R.F5C = nil) or (R.F60 < R.F5C.F4.F30) and T98(Pointer(R)).F5C.F4.F29 then
    dep_007C46B8(P);
end;
end.
