unit GB00561B80;
interface
{$G+}
uses GC00561B80;
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TN = class(TObject)
  procedure dep_008971C4(const Name, V: AnsiString);
  function dep_00895430(const Name: AnsiString): TN;
  procedure dep_008970B0(const Name: AnsiString; V: Integer);
  procedure dep_0089713C(const Name: AnsiString; V: Single);
  procedure dep_00896E90(const Name: AnsiString; V: Boolean);
  procedure dep_00896F1C(const Name: AnsiString; const V: TVec4; N: Integer);
  procedure dep_00897600(const Name: AnsiString; const V: TVec3; N: Integer);
  procedure dep_00898178(const Name: AnsiString; const Names: array of AnsiString; const S; N: Integer);
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad1: array[0..$50-$10-1] of Byte;
  F50: Single;
  Pad2: array[0..3] of Byte;
  F58: Single;
  Pad3: array[0..$68-$5C-1] of Byte;
  F68: Integer;
  F6C: Boolean;
  F6D: Boolean;
  Pad4: array[0..1] of Byte;
  F70: Integer;
  F74: Integer;
  F78: Integer;
  F7C: Integer;
  F80: AnsiString;
  Pad5: Byte;
  F85: Byte;
end;
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Single;
end;
TLst = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0055E6AC(I: Integer): TI;
end;
T30 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec4;
end;
T34 = class(TObject)
  function dep_00890C98: TVec3;
end;
TO1C = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: T30;
  F34: T34;
  Pad1: array[0..$40-$38-1] of Byte;
  F40: Integer;
  F44: Single;
  F48: Byte;
  Pad2: array[0..$65-$49-1] of Byte;
  F65: Byte;
  F66: Byte;
  F67: Byte;
  F68: Single;
  Pad3: array[0..$70-$6C-1] of Byte;
  F70: Byte;
  Pad4: array[0..$78-$71-1] of Byte;
  F78: TLst;
  F7C: Integer;
  Pad5: array[0..$98-$80-1] of Byte;
  F98: Single;
  Pad6: array[0..$A0-$9C-1] of Byte;
  FA0: Single;
end;
TS = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: AnsiString;
  Pad1: array[0..$1C-$C-1] of Byte;
  F1C: TO1C;
  F20: Boolean;
  Pad2: array[0..2] of Byte;
  F24: Integer;
  function dep_00562434: Integer;
  function dep_0056233C(I: Integer): TE;
  function sub_00561B80(Node: TN): Boolean;
end;
function dep_0040C758(V: Integer): AnsiString;
var dep_008F6318: array[0..3] of AnsiString;
implementation
procedure TN.dep_008971C4(const Name, V: AnsiString); begin end;
function TN.dep_00895430(const Name: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_008970B0(const Name: AnsiString; V: Integer); begin end;
procedure TN.dep_0089713C(const Name: AnsiString; V: Single); begin end;
procedure TN.dep_00896E90(const Name: AnsiString; V: Boolean); begin end;
procedure TN.dep_00896F1C(const Name: AnsiString; const V: TVec4; N: Integer); begin end;
procedure TN.dep_00897600(const Name: AnsiString; const V: TVec3; N: Integer); begin end;
procedure TN.dep_00898178(const Name: AnsiString; const Names: array of AnsiString; const S; N: Integer); begin end;
function TLst.dep_00425DDC: Integer; begin Result := 0; end;
function TLst.dep_0055E6AC(I: Integer): TI; begin Result := nil; end;
function T34.dep_00890C98: TVec3; begin end;
function TS.dep_00562434: Integer; begin Result := 0; end;
function TS.dep_0056233C(I: Integer): TE; begin Result := nil; end;
function dep_0040C758(V: Integer): AnsiString; begin end;
function TS.sub_00561B80(Node: TN): Boolean;
var S: AnsiString; I: Integer; Root, N3: TN; W, Z: TN; E: TE;
begin
  Result := False;
  if Node <> nil then begin
    Root := Node;
    Root.dep_008971C4('Name', F8);
    Node := Node.dep_00895430('LODList.Items');
    for I := 0 to dep_00562434 - 1 do begin
      W := Node.dep_00895430(dep_0040C758(I));
      E := dep_0056233C(I);
      W.dep_008970B0('ScaleFrames', E.F68);
      W.dep_0089713C('DistanceMin', E.F50);
      W.dep_0089713C('DistanceMax', E.F58);
      W.dep_008971C4('FrameInterpolation', dep_008F5DF4[E.F85]);
      W.dep_00896E90('TangentSpace', E.F6C);
      W.dep_00896E90('TangentSpaceFake', E.F6D);
      W.dep_008970B0('BinormalsTexCoordIndex', E.F70);
      W.dep_008970B0('TangentsTexCoordIndex', E.F74);
      W.dep_008970B0('WeightsTexCoordIndex', E.F78);
      W.dep_008970B0('MatIndicesTexCoordIndex', E.F7C);
      W.dep_008971C4('TangentSpaceFileName', E.F80);
      W.dep_008971C4('MeshObjects.LoadFromFile', E.FC);
    end;
    W := Root.dep_00895430('ImposterBuilder');
    W.dep_00896E90('Impostored', F20);
    W.dep_008970B0('ImposterFrame', F24);
    if F1C <> nil then begin
      W.dep_008970B0('SampleSize', F1C.F7C);
      W.dep_0089713C('SamplingRatioBias', F1C.F98);
      if F1C.F78.dep_00425DDC > 0 then W.dep_008970B0('Samples', F1C.F78.dep_0055E6AC(0).FC);
      N3 := W.dep_00895430('Coronas');
      for I := 0 to F1C.F78.dep_00425DDC - 1 do begin
        Z := N3.dep_00895430('*');
        Z.dep_0089713C('Elevation', F1C.F78.dep_0055E6AC(I).F10);
        Z.dep_008970B0('Samples', F1C.F78.dep_0055E6AC(I).FC);
      end;
      W.dep_008970B0('Lighting', F1C.F70);
      W.dep_0089713C('SamplesAlphaScale', F1C.FA0);
      W.dep_00896F1C('BackColor', F1C.F30.F18, 4);
      W.dep_00897600('BuildOffset', F1C.F34.dep_00890C98, 3);
      W.dep_00898178('ImposterOptions', dep_008F6318, F1C.F40, 1);
      W.dep_008970B0('ImposterReference', F1C.F48);
      W.dep_0089713C('AlphaTreshold', F1C.F44);
      S := dep_008F599C[F1C.F67];
      W.dep_008971C4('Compression', S);
      S := dep_008FB24C[F1C.F65];
      W.dep_008971C4('MagFilter', S);
      S := dep_008FB234[F1C.F66];
      W.dep_008971C4('MinFilter', S);
      W.dep_0089713C('MinDistance', F1C.F68);
    end;
    Result := True;
  end;
end;
end.
