library GeometryCatalogProbe;
uses GLObjects in '..\..\pascal-glscene-scene\svn-2003-12-31-GLObjects\GLObjects.pas';
function Keep0: TClass; begin Result := TGLCube; end;
function Keep1: TClass; begin Result := TGLDummyCube; end;
function Keep2: TClass; begin Result := TGLLineBase; end;
function Keep3: TClass; begin Result := TGLLines; end;
function Keep4: TClass; begin Result := TGLLinesNode; end;
function Keep5: TClass; begin Result := TGLLinesNodes; end;
function Keep6: TClass; begin Result := TGLNodedLines; end;
function Keep7: TClass; begin Result := TGLPlane; end;
function Keep8: TClass; begin Result := TGLPointParameters; end;
function Keep9: TClass; begin Result := TGLPoints; end;
function Keep10: TClass; begin Result := TGLPolygonBase; end;
function Keep11: TClass; begin Result := TGLQuadricObject; end;
function Keep12: TClass; begin Result := TGLSphere; end;
function Keep13: TClass; begin Result := TGLSprite; end;
exports Keep0, Keep1, Keep2, Keep3, Keep4, Keep5, Keep6, Keep7, Keep8, Keep9, Keep10, Keep11, Keep12, Keep13;
begin end.