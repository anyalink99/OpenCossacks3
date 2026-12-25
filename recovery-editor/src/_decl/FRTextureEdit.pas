unit FRTextureEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons,
  OSWTexture, OSWMisc;

type
  TRTextureEdit = class(TFrame)
    Label2: TLabel;
    SBEditImage: TSpeedButton;
    CBMagFilter: TComboBox;
    Label3: TLabel;
    Label4: TLabel;
    CBMinFilter: TComboBox;
    CBTextureMode: TComboBox;
    Label1: TLabel;
    Label5: TLabel;
    CBTextureWrap: TComboBox;
    CBDisabled: TCheckBox;
    CBImageClass: TComboBox;
    CBImageAlpha: TComboBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    CBCompression: TComboBox;
    CBFilteringQuality: TComboBox;
    CBMappingMode: TComboBox;
    EDMapS: TEdit;
    SBMapSEdit: TSpeedButton;
    EDMapT: TEdit;
    SBMapTEdit: TSpeedButton;
    CBTextureFormat: TComboBox;
    procedure CBMagFilterChange(Sender: TObject);
    procedure CBMinFilterChange(Sender: TObject);
    procedure CBTextureModeChange(Sender: TObject);
    procedure CBTextureWrapChange(Sender: TObject);
    procedure CBDisabledClick(Sender: TObject);
    procedure SBEditImageClick(Sender: TObject);
    procedure CBImageClassChange(Sender: TObject);
    procedure CBImageAlphaChange(Sender: TObject);
    procedure CBCompressionChange(Sender: TObject);
    procedure CBFilteringQualityChange(Sender: TObject);
    procedure CBMappingModeChange(Sender: TObject);
    procedure SBMapSEditClick(Sender: TObject);
    procedure SBMapTEditClick(Sender: TObject);
    procedure CBTextureFormatChange(Sender: TObject);
  private
    FTexture: TOSWTexture;
    FOnChange: TNotifyEvent;
    FChanging: Boolean;
    procedure SetTexture(const Value: TOSWTexture);
  protected
    procedure DoOnChange; virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Texture: TOSWTexture read FTexture write SetTexture;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

procedure TRTextureEdit.CBMagFilterChange(Sender: TObject); {@0061AE98}
begin
end;

procedure TRTextureEdit.CBMinFilterChange(Sender: TObject); {@0061AEC4}
begin
end;

procedure TRTextureEdit.CBTextureModeChange(Sender: TObject); {@0061AEF0}
begin
end;

procedure TRTextureEdit.CBTextureWrapChange(Sender: TObject); {@0061AF1C}
begin
end;

procedure TRTextureEdit.CBDisabledClick(Sender: TObject); {@0061AF48}
begin
end;

procedure TRTextureEdit.SBEditImageClick(Sender: TObject); {@0061AF74}
begin
end;

procedure TRTextureEdit.CBImageClassChange(Sender: TObject); {@0061AE00}
begin
end;

procedure TRTextureEdit.CBImageAlphaChange(Sender: TObject); {@0061AE6C}
begin
end;

procedure TRTextureEdit.CBCompressionChange(Sender: TObject); {@0061AF84}
begin
end;

procedure TRTextureEdit.CBFilteringQualityChange(Sender: TObject); {@0061AFB0}
begin
end;

procedure TRTextureEdit.CBMappingModeChange(Sender: TObject); {@0061AFDC}
begin
end;

procedure TRTextureEdit.SBMapSEditClick(Sender: TObject); {@0061B008}
begin
end;

procedure TRTextureEdit.SBMapTEditClick(Sender: TObject); {@0061B104}
begin
end;

procedure TRTextureEdit.CBTextureFormatChange(Sender: TObject); {@0061B200}
begin
end;

procedure TRTextureEdit.SetTexture(const Value: TOSWTexture); {@0061AB94}
begin
end;

procedure TRTextureEdit.DoOnChange; {@0061ADD8}
begin
end;

constructor TRTextureEdit.Create(AOwner: TComponent); {@0061AAF4}
begin
end;

destructor TRTextureEdit.Destroy; {@0061AB64}
begin
end;

end.
