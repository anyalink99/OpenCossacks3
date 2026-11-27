unit GB004FA860;
{$G+}
interface
uses GC004FA860;
type
TSt = (st0, st1, st2, st3, stCullFace, st5, st6, st7);
TGLStates = class
  Pad: array[0..$8C-5] of Byte;
  States: set of TSt;
  procedure dep_0088F148(S: TSt);
  procedure dep_0088F0F0(S: TSt);
end;
TRCI = packed record
  Pad: array[0..$4C-1] of Byte;
  materialLibrary: TObject;
  Pad2: array[0..$64-$50-1] of Byte;
  GLStates: TGLStates;
  Pad3: array[0..$100-$68-1] of Byte;
  bufferFaceCull: Boolean;
end;
TAff = array[0..2] of Single;
TVec = array[0..3] of Single;
TAffArr = array[0..65535] of TAff;
PAffArr = ^TAffArr;
TVecArr = array[0..65535] of TVec;
PVecArr = ^TVecArr;
TVL = class
  Pad4: Integer;
  F8: Integer;
  Pad: array[0..$24-$C-1] of Byte;
  F24: PAffArr;
end;
TCL = class
  Pad4: Integer;
  F8: Integer;
  Pad: array[0..$24-$C-1] of Byte;
  F24: PVecArr;
end;
TLibMat = class
  procedure dep_004F00DC(var mrci: TRCI);
  function dep_004F025C(var mrci: TRCI): Boolean;
end;
TFG = class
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
  procedure BuildList(var mrci: TRCI); virtual;
public
  Pad4: Integer; Pad8: Integer; PadC: Integer;
  F10: TLibMat;
  Pad14: Integer;
  F18: Integer;
end;
TFGs = class
  Pad4: Integer; Pad8: Integer;
  FC: Integer;
  function dep_00509074(I: Integer): TFG;
end;
TLst = class
  Pad4: Integer;
  F8: Integer;
end;
TMode = (momTriangles, momTriangleStrip, momFaceGroups);
TMO = class
  Pad4: Integer; Pad8: Integer;
  FC: TVL;
  F10: TVL;
  Pad14: array[0..$34-$14-1] of Byte;
  F34: TVL;
  Pad38: Integer;
  F3C: TCL;
  F40: TFGs;
  F44: TMode;
  F45: set of (moroGroupByMaterial, moro1);
  F46: Boolean;
  Pad47: Byte;
  Pad48: Integer;
  F4C: TLst;
  Pad50: array[0..7] of Byte;
  F58: Integer;
  function dep_004F9398(I: Integer): TVL;
  procedure dep_004FA3E4(var mrci: TRCI; B: Boolean);
  procedure dep_004FA650(var mrci: TRCI);
  procedure sub_004FA860(var mrci: TRCI);
end;
var dep_008F5C8C: Integer;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFD94(V: Pointer); stdcall;
procedure dep_004AFCA4(V: Pointer); stdcall;
procedure dep_004AFE9C(V: Pointer); stdcall;
implementation
procedure TGLStates.dep_0088F148(S: TSt); begin end;
procedure TGLStates.dep_0088F0F0(S: TSt); begin end;
procedure TLibMat.dep_004F00DC(var mrci: TRCI); begin end;
function TLibMat.dep_004F025C(var mrci: TRCI): Boolean; begin Result := False; end;
procedure TFG.V0; begin end;
procedure TFG.V1; begin end;
procedure TFG.V2; begin end;
procedure TFG.V3; begin end;
procedure TFG.V4; begin end;
procedure TFG.V5; begin end;
procedure TFG.V6; begin end;
procedure TFG.V7; begin end;
procedure TFG.V8; begin end;
procedure TFG.V9; begin end;
procedure TFG.V10; begin end;
procedure TFG.V11; begin end;
procedure TFG.V12; begin end;
procedure TFG.V13; begin end;
procedure TFG.V14; begin end;
procedure TFG.V15; begin end;
procedure TFG.V16; begin end;
procedure TFG.BuildList(var mrci: TRCI); begin end;
function TFGs.dep_00509074(I: Integer): TFG; begin Result := nil; end;
function TMO.dep_004F9398(I: Integer): TVL; begin Result := nil; end;
procedure TMO.dep_004FA3E4(var mrci: TRCI; B: Boolean); begin end;
procedure TMO.dep_004FA650(var mrci: TRCI); begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFD94(V: Pointer); stdcall; begin end;
procedure dep_004AFCA4(V: Pointer); stdcall; begin end;
procedure dep_004AFE9C(V: Pointer); stdcall; begin end;

procedure TMO.sub_004FA860(var mrci: TRCI);
var i, j, groupID, nbGroups: Integer; gotNormals, gotTexCoords, gotColor: Boolean;
  gotTexCoordsEx: array of Boolean; libMat: TLibMat; fg: TFG;
begin
  F46 := False;
  F58 := 0;
  gotColor := (FC.F8 = F3C.F8);
  case F44 of
    momTriangles, momTriangleStrip:
      if FC.F8 > 0 then begin
        dep_004FA3E4(mrci, False);
        gotNormals := (FC.F8 = F10.F8);
        gotTexCoords := (FC.F8 = F34.F8);
        SetLength(gotTexCoordsEx, F4C.F8);
        for i := 0 to F4C.F8 - 1 do
          gotTexCoordsEx[i] := (dep_004F9398(i).F8 > 0) and dep_00901B35;
        if F44 = momTriangles then dep_004AFC6C(4) else dep_004AFC6C(5);
        for i := 0 to FC.F8 - 1 do begin
          if gotNormals then dep_004AFD94(@F10.F24^[i]);
          if gotColor then dep_004AFCA4(@F3C.F24^[i]);
          if F4C.F8 > 0 then begin
            if gotTexCoordsEx[0] then dep_009021C4($84C0, @dep_004F9398(0).F24^[i])
            else if gotTexCoords then dep_00902E0C(@F34.F24^[i]);
            for j := 1 to F4C.F8 - 1 do
              if gotTexCoordsEx[j] then dep_009021C4($84C0 + j, @dep_004F9398(j).F24^[i]);
          end else if gotTexCoords then dep_00902E0C(@F34.F24^[i]);
          dep_004AFE9C(@FC.F24^[i]);
        end;
        dep_004AFCD4;
      end;
    momFaceGroups:
      if Assigned(mrci.materialLibrary) then begin
        if moroGroupByMaterial in F45 then begin
          groupID := dep_008F5C8C;
          Inc(dep_008F5C8C);
          for i := 0 to F40.FC - 1 do begin
            if F40.dep_00509074(i).F18 <> groupID then begin
              libMat := F40.dep_00509074(i).F10;
              if Assigned(libMat) then libMat.dep_004F00DC(mrci);
              repeat
                for j := i to F40.FC - 1 do with F40.dep_00509074(j) do
                  if (F18 <> groupID) and (F10 = libMat) then begin
                    F18 := groupID;
                    BuildList(mrci);
                  end;
              until (not Assigned(libMat)) or (not libMat.dep_004F025C(mrci));
            end;
          end;
        end else begin
          i := 0;
          nbGroups := F40.FC;
          while i < nbGroups do begin
            libMat := F40.dep_00509074(i).F10;
            if Assigned(libMat) then begin
              libMat.dep_004F00DC(mrci);
              repeat
                j := i;
                while j < nbGroups do begin
                  fg := F40.dep_00509074(j);
                  if fg.F10 <> libMat then Break;
                  fg.BuildList(mrci);
                  Inc(j);
                end;
              until not libMat.dep_004F025C(mrci);
              i := j;
            end else begin
              F40.dep_00509074(i).BuildList(mrci);
              Inc(i);
            end;
          end;
        end;
        if stCullFace in mrci.GLStates.States then begin
          if not mrci.bufferFaceCull then mrci.GLStates.dep_0088F148(stCullFace);
        end else begin
          if mrci.bufferFaceCull then mrci.GLStates.dep_0088F0F0(stCullFace);
        end;
      end else
        for i := 0 to F40.FC - 1 do
          F40.dep_00509074(i).BuildList(mrci);
  end;
  dep_004FA650(mrci);
end;
end.
