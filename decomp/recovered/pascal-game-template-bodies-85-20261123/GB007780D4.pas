unit GB007780D4;
interface
type
TR = class(TObject)
  procedure dep_004ED22C;
end;
T16C = class(TObject)
  function dep_004EF158: TR;
end;
T170 = class(TObject)
  procedure dep_004C0710;
end;
TCC = class(TObject)
  Pad0: array[0..$169-5] of Byte;
  F169: Boolean;
  Pad1: array[0..1] of Byte;
  F16C: T16C;
  F170: T170;
  procedure dep_008137A4;
  function dep_0081366C: Boolean;
end;
TB4 = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TCC;
end;
TV = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4(Sender: TObject); virtual;
end;
T5C = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TV;
end;
T11C = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: Boolean;
  procedure dep_00771E0C(R: TR; V: TV; A1, A2, A3: Integer);
  procedure dep_0077275C(R: TR; C: T170; V: TV; A2, A3, A4: Integer);
end;
TL = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
  Pad1: array[0..$B4-$60-1] of Byte;
  FB4: TB4;
  Pad2: array[0..$11C-$B8-1] of Byte;
  F11C: T11C;
end;
TX = class(TObject)
  Pad0: array[0..$100-5] of Byte;
  F100: TL;
  procedure sub_007780D4;
end;
function dep_004B004C: Byte;
function dep_004B016C: Integer;
implementation
procedure TR.dep_004ED22C; begin end;
function T16C.dep_004EF158: TR; begin Result := nil; end;
procedure T170.dep_004C0710; begin end;
procedure TCC.dep_008137A4; begin end;
function TCC.dep_0081366C: Boolean; begin Result := False; end;
procedure TV.V0; begin end; procedure TV.V1; begin end; procedure TV.V2; begin end; procedure TV.V3; begin end;
procedure TV.V4(Sender: TObject); begin end;
procedure T11C.dep_00771E0C(R: TR; V: TV; A1, A2, A3: Integer); begin end;
procedure T11C.dep_0077275C(R: TR; C: T170; V: TV; A2, A3, A4: Integer); begin end;
function dep_004B004C: Byte; begin Result := 0; end;
function dep_004B016C: Integer; begin Result := 0; end;
procedure TX.sub_007780D4;
var
  L: TL;
  LA: Pointer absolute L;
begin
  L := F100;
  try
    L.FB4.FCC.F16C.dep_004EF158.dep_004ED22C;
    L.FB4.FCC.F170.dep_004C0710;
    L.FB4.FCC.dep_008137A4;
    if not L.FB4.FCC.dep_0081366C or ((dep_004B004C = 2) and (dep_004B016C <= $D4)) then
      L.F11C.dep_00771E0C(L.FB4.FCC.F16C.dep_004EF158, L.F5C.F50, 0, 0, 0)
    else
      L.F11C.dep_0077275C(L.FB4.FCC.F16C.dep_004EF158, L.FB4.FCC.F170, L.F5C.F50, 0, 0, 0);
  except
  end;
  try
    L.F5C.F50.V4(L.F5C.F50);
  except
  end;
  L.FB4.FCC.F169 := False;
  L.F11C.F190 := False;
end;
end.
