unit XConfig;

interface

uses
  OSWSerializer;

type
  TXConfig = class(TObject)
  private
    FParser: TOSWParserEx; // +4
    FProfileName: string; // +8
    FLocalProfiles: Boolean; // +C
  public
    constructor Create; // @0075F8DC
    function SaveProfile(EngineFileName, GameFileName: string): Boolean; // @0075F948
    function SaveResource(FileName: string): Boolean; // @0075FA9C
    function LoadFromFile(const FileName: string): Boolean; // @0075FB6C
    function GameConfigCount: Integer; // @0075FB78
    function FormVisibleCount: Integer; // @0075FBC4
    function EngineConfigCount: Integer; // @0075FC1C
    function ResourceConfigCount: Integer; // @0075FC6C
    function FormVisible(Index: Integer): TOSWParserStruct; // @0075FCBC
    function EngineConfig(Index: Integer): TOSWParserStruct; // @0075FD20
    function GameConfig(Index: Integer): TOSWParserStruct; // @0075FD7C
    function ResourceConfig(Index: Integer): TOSWParserStruct; // @0075FDD4
    function GameFileName: string; // @0075FE30
    function EngineFileName: string; // @0075FF0C
    function ResourceFileName: string; // @0075FFE8
    function FormWidth: Integer; // @00760098
    function FormHeight: Integer; // @007600D0
    function FormLocale: string; // @0076010C
    function UltraSystemLevel: Integer; // @0076014C
    function UltraVideoPoint: Integer; // @00760198
    function UltraVideoPointSM20: Integer; // @007601E8
    function HighSystemLevel: Integer; // @0076023C
    function HighVideoPoint: Integer; // @00760288
    function HighVideoPointSM20: Integer; // @007602D8
    function MediumSystemLevel: Integer; // @0076032C
    function MediumVideoPoint: Integer; // @00760378
    function MediumVideoPointSM20: Integer; // @007603C8
    procedure SetValue(const Name, Value: string); // @0076041C
    procedure SetSubValue(const Name, Value, SubName: string); // @0076044C
    function FormClick: TOSWParserStruct; // @00760A88
    function EngineStatic: TOSWParserStruct; // @00760AD4
    function GameStatic: TOSWParserStruct; // @00760B1C
    function GameLocale: TOSWParserStruct; // @00760B60
    function ResourceStatic: TOSWParserStruct; // @00760BA4
    property ProfileName: string read FProfileName write FProfileName;
    property LocalProfiles: Boolean read FLocalProfiles write FLocalProfiles;
  end;

implementation

constructor TXConfig.Create; {@0075F8DC}
begin
end;

function TXConfig.SaveProfile(EngineFileName, GameFileName: string): Boolean; {@0075F948}
begin
  Result := False;
end;

function TXConfig.SaveResource(FileName: string): Boolean; {@0075FA9C}
begin
  Result := False;
end;

function TXConfig.LoadFromFile(const FileName: string): Boolean; {@0075FB6C}
begin
  Result := False;
end;

function TXConfig.GameConfigCount: Integer; {@0075FB78}
begin
  Result := 0;
end;

function TXConfig.FormVisibleCount: Integer; {@0075FBC4}
begin
  Result := 0;
end;

function TXConfig.EngineConfigCount: Integer; {@0075FC1C}
begin
  Result := 0;
end;

function TXConfig.ResourceConfigCount: Integer; {@0075FC6C}
begin
  Result := 0;
end;

function TXConfig.FormVisible(Index: Integer): TOSWParserStruct; {@0075FCBC}
begin
end;

function TXConfig.EngineConfig(Index: Integer): TOSWParserStruct; {@0075FD20}
begin
end;

function TXConfig.GameConfig(Index: Integer): TOSWParserStruct; {@0075FD7C}
begin
end;

function TXConfig.ResourceConfig(Index: Integer): TOSWParserStruct; {@0075FDD4}
begin
end;

function TXConfig.GameFileName: string; {@0075FE30}
begin
end;

function TXConfig.EngineFileName: string; {@0075FF0C}
begin
end;

function TXConfig.ResourceFileName: string; {@0075FFE8}
begin
end;

function TXConfig.FormWidth: Integer; {@00760098}
begin
  Result := 0;
end;

function TXConfig.FormHeight: Integer; {@007600D0}
begin
  Result := 0;
end;

function TXConfig.FormLocale: string; {@0076010C}
begin
end;

function TXConfig.UltraSystemLevel: Integer; {@0076014C}
begin
  Result := 0;
end;

function TXConfig.UltraVideoPoint: Integer; {@00760198}
begin
  Result := 0;
end;

function TXConfig.UltraVideoPointSM20: Integer; {@007601E8}
begin
  Result := 0;
end;

function TXConfig.HighSystemLevel: Integer; {@0076023C}
begin
  Result := 0;
end;

function TXConfig.HighVideoPoint: Integer; {@00760288}
begin
  Result := 0;
end;

function TXConfig.HighVideoPointSM20: Integer; {@007602D8}
begin
  Result := 0;
end;

function TXConfig.MediumSystemLevel: Integer; {@0076032C}
begin
  Result := 0;
end;

function TXConfig.MediumVideoPoint: Integer; {@00760378}
begin
  Result := 0;
end;

function TXConfig.MediumVideoPointSM20: Integer; {@007603C8}
begin
  Result := 0;
end;

procedure TXConfig.SetValue(const Name, Value: string); {@0076041C}
begin
end;

procedure TXConfig.SetSubValue(const Name, Value, SubName: string); {@0076044C}
begin
end;

function TXConfig.FormClick: TOSWParserStruct; {@00760A88}
begin
end;

function TXConfig.EngineStatic: TOSWParserStruct; {@00760AD4}
begin
end;

function TXConfig.GameStatic: TOSWParserStruct; {@00760B1C}
begin
end;

function TXConfig.GameLocale: TOSWParserStruct; {@00760B60}
begin
end;

function TXConfig.ResourceStatic: TOSWParserStruct; {@00760BA4}
begin
end;

end.
