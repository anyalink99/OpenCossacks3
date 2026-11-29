unit GB006AEAC0_P10;
{ SYM GetAvailableResolutionsToActiveParser }
interface
uses GC006AEAC0_P10;
type
  { _Unit93 parser node (the script's active parser and its children) }
  TParserNode = class(TObject)
  public
    procedure dep_00895878;
    function dep_00895430(const Name: string): TParserNode;
    procedure dep_00896E90(const Name: string; Value: Boolean);
    procedure dep_008970B0(const Name: string; Value: Integer);
    procedure dep_008971C4(const Name, Value: string);
  end;
  { XDMScript root object: its active parser at 0x74 }
  TXDMScript = class(TObject)
  private
    F04: array[$04..$73] of Byte;      // 04..73: not identified here
    FActiveParser: TParserNode;        // 74
  end;

function dep_00705944: TXDMScript;
{ _Unit230: re-reads the display modes into the video mode list }
procedure dep_0057A700;

{ Script function: lists the 32-bit display modes of at least MinWidth x MinHeight as children of the active
  parser, the 16:9 and 16:10 ones when Widescreen, the others otherwise; the current screen size is the default }
function GetAvailableResolutionsToActiveParser(Widescreen: Boolean; MinWidth, MinHeight: Integer): Boolean; stdcall;

implementation

procedure TParserNode.dep_00895878; begin end;
function TParserNode.dep_00895430(const Name: string): TParserNode; begin Result := nil; end;
procedure TParserNode.dep_00896E90(const Name: string; Value: Boolean); begin end;
procedure TParserNode.dep_008970B0(const Name: string; Value: Integer); begin end;
procedure TParserNode.dep_008971C4(const Name, Value: string); begin end;
function dep_00705944: TXDMScript; begin Result := nil; end;
procedure dep_0057A700; begin end;

function GetAvailableResolutionsToActiveParser(Widescreen: Boolean; MinWidth, MinHeight: Integer): Boolean; stdcall;
var
  I: Integer;
  Node: TParserNode;
begin
  Result := False;
  if dep_00705944.FActiveParser <> nil then
  begin
    dep_00705944.FActiveParser.dep_00895878;
    dep_0057A700;
    for I := 1 to dep_008F701C - 1 do
    begin
      if (dep_00903874[I].ColorDepth <> 32) or (dep_00903874[I].Width < MinWidth) or
         (dep_00903874[I].Height < MinHeight) then
        Continue;
      if Widescreen then
      begin
        if (Abs(dep_00903874[I].Width / dep_00903874[I].Height - 16 / 9) > 0.01) and
           (Abs(dep_00903874[I].Width / dep_00903874[I].Height - 1.6) > 0.01) then
          Continue;
      end
      else
        if (Abs(dep_00903874[I].Width / dep_00903874[I].Height - 16 / 9) < 0.01) or
           (Abs(dep_00903874[I].Width / dep_00903874[I].Height - 1.6) < 0.01) then
          Continue;
      Node := dep_00705944.FActiveParser.dep_00895430('*');
      Node.dep_008970B0('index', I);
      Node.dep_008970B0('Width', dep_00903874[I].Width);
      Node.dep_008970B0('Height', dep_00903874[I].Height);
      Node.dep_008970B0('ColorDepth', dep_00903874[I].ColorDepth);
      Node.dep_008970B0('MaxFrequency', dep_00903874[I].MaxFrequency);
      Node.dep_008971C4('Description', dep_00903874[I].Description);
      if (dep_00900038.dep_0047A1D0 = dep_00903874[I].Width) and
         (dep_00900038.dep_0047A1C4 = dep_00903874[I].Height) then
        Node.dep_00896E90('Default', True);
    end;
    Result := True;
  end;
end;

end.
