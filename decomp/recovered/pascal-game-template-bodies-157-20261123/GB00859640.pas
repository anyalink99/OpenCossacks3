unit GB00859640;
interface
type
  TVec = array[0..3] of Single;
  TNode = class(TObject)
    function dep_00896BAC(const Name, Def: string): string;
    function dep_008967B4(const Name: string; Def: Boolean): Boolean;
    function dep_00896A8C(const Name: string; Def: Integer): Integer;
    function dep_00896B1C(const Name: string; Def: Single): Single;
    function dep_00896CD4(const Name: string; Def: Pointer; N: Integer): TVec;
  end;
  TX = class(TObject)
    F4: Integer;
    F8: Byte;
    Pad0: array[0..6] of Byte;
    FV: array[0..3] of TVec;
    F50, F51: Boolean;
    Pad1: array[0..5] of Byte;
    F58, F59, F5A: Boolean;
    procedure dep_008591A8(const S: string);
    procedure sub_00859640(P: TNode);
  end;
var dep_008FBD00: Pointer;
function dep_00858A98(const S: string): Byte;
implementation
function TNode.dep_00896BAC(const Name, Def: string): string; begin Result := ''; end;
function TNode.dep_008967B4(const Name: string; Def: Boolean): Boolean; begin Result := False; end;
function TNode.dep_00896A8C(const Name: string; Def: Integer): Integer; begin Result := 0; end;
function TNode.dep_00896B1C(const Name: string; Def: Single): Single; begin Result := 0; end;
function TNode.dep_00896CD4(const Name: string; Def: Pointer; N: Integer): TVec; begin end;
procedure TX.dep_008591A8(const S: string); begin end;
function dep_00858A98(const S: string): Byte; begin Result := 0; end;
procedure TX.sub_00859640(P: TNode);
begin
  if P = nil then Exit;
  dep_008591A8(P.dep_00896BAC('name', ''));
  F8 := dep_00858A98(P.dep_00896BAC('type', ''));
  F50 := P.dep_008967B4('static', True);
  F51 := P.dep_008967B4('random', False);
  F59 := P.dep_008967B4('bindOnStart', True);
  F5A := P.dep_008967B4('boneMatrices', False);
  F58 := P.dep_008967B4('absMatrix', False);
  case F8 of
    0: FV[0][0] := P.dep_00896A8C('value', 0);
    1: FV[0][0] := P.dep_00896B1C('value', 0);
    2: FV[0] := P.dep_00896CD4('value', dep_008FBD00, 4);
    3: FV[0] := P.dep_00896CD4('value', dep_008FBD00, 4);
    4: FV[0] := P.dep_00896CD4('value', dep_008FBD00, 4);
    5:
      begin
        FV[0] := P.dep_00896CD4('value.0', dep_008FBD00, 4);
        FV[1] := P.dep_00896CD4('value.1', dep_008FBD00, 4);
        FV[2] := P.dep_00896CD4('value.2', dep_008FBD00, 4);
        FV[3] := P.dep_00896CD4('value.3', dep_008FBD00, 4);
      end;
  end;
end;
end.
