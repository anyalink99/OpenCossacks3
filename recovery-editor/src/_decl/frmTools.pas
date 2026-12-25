unit frmTools;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, SysUtils, Classes, Graphics, Controls, StdCtrls, Buttons, Spin;

type
  TXFrmTools = class
  public
    // Tag = -1 addresses every child component
    class procedure DisableByTag(AControl: TControl; ATag: Integer);
    class procedure EnableByTag(AControl: TControl; ATag: Integer);
    class procedure SetColorByTag(AControl: TControl; AColor: TColor; ATag: Integer);

    class function GetIntValue(AControl: TControl; Default: Integer): Integer;
    class function GetValue(AControl: TControl; Default: Boolean): Boolean; overload;
    class function GetValue(AControl: TControl; Default: Double): Double; overload;
    class function GetValue(AControl: TControl; Default: Integer): Integer; overload;
    class function GetValue(AControl: TControl; const Default: string): string; overload;
    class function GetBoolValue(AControl: TControl; Default: Boolean): Boolean;
    class function GetFloatValue(AControl: TControl; Default: Single): Double;

    // The setters do not fire the change event of the control
    class procedure SetIntValue(AControl: TControl; AValue: Integer);
    class procedure SetValue(AControl: TControl; AValue: Integer); overload;
    class procedure SetValue(AControl: TControl; const AValue: string); overload;
    class procedure SetBoolValue(AControl: TControl; AValue: Boolean);
    class procedure SetFloatValue(AControl: TControl; AValue: Single; AFormat: string);
    class procedure SetValue(AControl: TControl; AValue: Boolean); overload;
    class procedure SetValue(AControl: TControl; AValue: Double; AFormat: string); overload;
  end;

procedure ListBoxDeleteSelected(AListBox: TListBox);

implementation

class procedure TXFrmTools.DisableByTag(AControl: TControl; ATag: Integer); {@-8E11B70}
begin
end;

class procedure TXFrmTools.EnableByTag(AControl: TControl; ATag: Integer); {@-8E11BE0}
begin
end;

class procedure TXFrmTools.SetColorByTag(AControl: TControl; AColor: TColor; ATag: Integer); {@0061BA28}
begin
end;

class function TXFrmTools.GetIntValue(AControl: TControl; Default: Integer): Integer; {@0061BAF0}
begin
end;

class function TXFrmTools.GetValue(AControl: TControl; Default: Boolean): Boolean;
begin
end;

class function TXFrmTools.GetValue(AControl: TControl; Default: Double): Double; {@0061BB5C}
begin
end;

class function TXFrmTools.GetValue(AControl: TControl; Default: Integer): Integer;
begin
end;

class function TXFrmTools.GetValue(AControl: TControl; const Default: string): string;
begin
end;

class function TXFrmTools.GetBoolValue(AControl: TControl; Default: Boolean): Boolean; {@-8E12150}
begin
end;

class function TXFrmTools.GetFloatValue(AControl: TControl; Default: Single): Double; {@0061BD74}
begin
end;

class procedure TXFrmTools.SetIntValue(AControl: TControl; AValue: Integer); {@0061BE7C}
begin
end;

class procedure TXFrmTools.SetValue(AControl: TControl; AValue: Integer); {@0061BED4}
begin
end;

class procedure TXFrmTools.SetValue(AControl: TControl; const AValue: string); {@0061BF2C}
begin
end;

class procedure TXFrmTools.SetBoolValue(AControl: TControl; AValue: Boolean); {@0061C19C}
begin
end;

class procedure TXFrmTools.SetFloatValue(AControl: TControl; AValue: Single; AFormat: string); {@0061C1F4}
begin
end;

class procedure TXFrmTools.SetValue(AControl: TControl; AValue: Boolean); {@0061C278}
begin
end;

class procedure TXFrmTools.SetValue(AControl: TControl; AValue: Double; AFormat: string); {@0061C2D0}
begin
end;

procedure ListBoxDeleteSelected(AListBox: TListBox);
begin
end;

end.
