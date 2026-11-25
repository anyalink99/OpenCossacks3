unit Property00800840;

interface

uses SysUtils;

type
  TView_14 = class
    Reserved4: array[0..95] of Byte;
    FlagVisible: Boolean;
  end;

  TOSWBAtmosphereFXView = class
    Reserved4: array[0..15] of Byte;
    View14: TView_14;
    FlagUnscale: Boolean;
    FlagUnrotate: Boolean;
    FlagUnposition: Boolean;
    function ReadBoolean(const Name: AnsiString): Boolean;
  end;

implementation

function TOSWBAtmosphereFXView.ReadBoolean(const Name: AnsiString): Boolean;
begin
  if SameText(Name, 'Visible') then
    Result := View14.FlagVisible
  else if SameText(Name, 'Unscale') then
    Result := FlagUnscale
  else if SameText(Name, 'Unrotate') then
    Result := FlagUnrotate
  else if SameText(Name, 'Unposition') then
    Result := FlagUnposition
  else
    Result := False;
end;

end.
