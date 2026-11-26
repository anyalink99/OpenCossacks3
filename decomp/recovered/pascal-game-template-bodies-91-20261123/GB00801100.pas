unit GB00801100;
interface
type
TVec3 = record X, Y, Z: Single; end;
TNd = class(TObject)
  procedure dep_008971C4(const Name, V: string);
  procedure dep_008970B0(const Name: string; V: Integer);
  procedure dep_0089713C(const Name: string; V: Single);
  procedure dep_008972DC(const Name: string; const V: TVec3; N: Integer);
  procedure dep_00897600(const Name: string; const V: TVec3; N: Integer);
  procedure dep_00896E90(const Name: string; V: Boolean);
end;
TU = class(TObject)
  Pad0: array[0..$174-$4-1] of Byte;
  F174: Integer;
  function dep_007C7E58: string;
  function dep_007C7D48: string;
end;
TCol = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TVec3;
end;
TP = class(TObject)
  function dep_00890D28: TVec3;
end;
T10 = class(TObject)
  Pad0: array[0..$3C-$4-1] of Byte;
  F3C: string;
end;
T14 = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: TP;
  Pad1: array[0..$64-$48-1] of Byte;
  F64: Boolean;
  Pad2: array[0..$B0-$65-1] of Byte;
  FB0: Integer;
  FB4: Byte;
  Pad3: array[0..2] of Byte;
  FB8: Single;
  FBC: Single;
  FC0: Single;
  FC4: TCol;
  FC8: TCol;
  FCC: TU;
end;
TX = class(TObject)
  F04: Integer;
  F08: string;
  F0C: Integer;
  F10: T10;
  F14: T14;
  F18: Boolean;
  F19: Boolean;
  F1A: Boolean;
  function sub_00801100(Node: TNd): Boolean;
end;
var dep_007C3160: TClass;
dep_008FA624: array[Byte] of string;
implementation
procedure TNd.dep_008971C4(const Name, V: string); begin end;
procedure TNd.dep_008970B0(const Name: string; V: Integer); begin end;
procedure TNd.dep_0089713C(const Name: string; V: Single); begin end;
procedure TNd.dep_008972DC(const Name: string; const V: TVec3; N: Integer); begin end;
procedure TNd.dep_00897600(const Name: string; const V: TVec3; N: Integer); begin end;
procedure TNd.dep_00896E90(const Name: string; V: Boolean); begin end;
function TU.dep_007C7E58: string; begin end;
function TU.dep_007C7D48: string; begin end;
function TP.dep_00890D28: TVec3; begin end;
function TX.sub_00801100(Node: TNd): Boolean;
var S: string; X: TU;
begin
  Self := Self;
  Self := Self;
  Self := Self;
  Self := Self;
  if Node <> nil then
  begin
    S := ClassName;
    Node.dep_008971C4('ClassName', S);
    Node.dep_008971C4('Name', F08);
    Node.dep_008971C4('LibSourceName', F08);
    if F10 <> nil then
      Node.dep_008971C4('LibManagerName', F10.F3C);
    X := F14.FCC;
    if (X <> nil) and (X is dep_007C3160) then
    begin
      Node.dep_008970B0('SunUID', X.F174);
      Node.dep_008971C4('SunPlayerName', F14.FCC.dep_007C7E58);
      Node.dep_008971C4('SunCustomName', F14.FCC.dep_007C7D48);
    end
    else
    begin
      Node.dep_008970B0('SunUID', 0);
      Node.dep_008971C4('SunPlayerName', '');
      Node.dep_008971C4('SunCustomName', '');
    end;
    Node.dep_008970B0('Slices', F14.FB0);
    Node.dep_0089713C('Opacity', F14.FC0);
    Node.dep_0089713C('AtmosphereRadius', F14.FBC);
    Node.dep_0089713C('PlanetRadius', F14.FB8);
    Node.dep_008972DC('LowAtmColor', F14.FC4.F18, 4);
    Node.dep_008972DC('HighAtmColor', F14.FC8.F18, 4);
    Node.dep_008971C4('BlendingMode', dep_008FA624[F14.FB4]);
    Node.dep_00897600('Position', F14.F44.dep_00890D28, 3);
    Node.dep_00896E90('Visible', F14.F64);
    Node.dep_00896E90('Unscale', F18);
    Node.dep_00896E90('Unrotate', F19);
    Node.dep_00896E90('Unposition', F1A);
    Result := True;
  end
  else
    Result := False;
end;
end.
