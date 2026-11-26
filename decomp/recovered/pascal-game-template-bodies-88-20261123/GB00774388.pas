unit GB00774388;
//sym TXMiniMap.Destroy
//binds {"GB00774388.TP00774388.Destroy": 8870428}
interface
type
TP00774388 = class(TObject)
  destructor Destroy; override;
end;
PBool = ^Boolean;
TXMiniMap = class(TP00774388)
  Pad: array[0..$A0-5] of Byte;
  FA0: TObject;
  Pad1: array[0..$184-$A4-1] of Byte;
  F184: TObject;
  Pad2: array[0..$200-$188-1] of Byte;
  F200: TObject;
  Pad3: array[0..$21C-$204-1] of Byte;
  F21C, F220, F224, F228, F22C, F230, F234, F238, F23C, F240, F244: TObject;
  destructor Destroy; override;
end;
procedure dep_004EF158(O: TObject);
procedure dep_004ED22C;
function dep_004B004C: Byte;
function dep_004BFA54: Boolean;
procedure dep_004BFA5C(B: Boolean);
procedure dep_0089E1B4(O: TObject);
var dep_008FC69C: PBool;
implementation
destructor TP00774388.Destroy; begin end;
procedure dep_004EF158(O: TObject); begin end;
procedure dep_004ED22C; begin end;
function dep_004B004C: Byte; begin Result := 0; end;
function dep_004BFA54: Boolean; begin Result := False; end;
procedure dep_004BFA5C(B: Boolean); begin end;
procedure dep_0089E1B4(O: TObject); begin end;
destructor TXMiniMap.Destroy;
var B: Boolean;
begin
  F200.Free;
  dep_004EF158(FA0);
  dep_004ED22C;
  if dep_004B004C = 1 then begin
    dep_008FC69C^ := False;
    B := dep_004BFA54;
    dep_004BFA5C(True);
  end;
  F228.Free;
  F184.Free;
  if dep_004B004C = 1 then begin
    dep_004BFA5C(B);
    dep_008FC69C^ := True;
  end;
  F21C.Free;
  dep_0089E1B4(F220);
  F224.Free;
  F230.Destroy;
  F238.Free;
  F23C.Free;
  F240.Free;
  F244.Free;
  inherited Destroy;
end;
end.
