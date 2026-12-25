unit frmCapture;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Buttons, StdCtrls, Spin, Gauges,
  ComCtrls, XProject, OSWGraphics, OSWSerializer, OSWPersistentClasses, jpeg;

type
  TCaptureMode = (cmNone, cmCapturing, cmPaused);

  TFormCapture = class(TForm)
    SpeedButtonCaptureStart: TSpeedButton;
    GroupBoxCaptureFormat: TGroupBox;
    SpinEditCaptureFrameRate: TSpinEdit;
    LabelCaptureFrameRate: TLabel;
    CheckBoxCaptureGUI: TCheckBox;
    CheckBoxUseBatchFile: TCheckBox;
    SpinEditCaptureJpegQuality: TSpinEdit;
    RadioButtonCaptureAsJpeg: TRadioButton;
    RadioButtonCaptureAsBitmap: TRadioButton;
    LabelCaptureDestRoot: TLabel;
    StaticTextCaptureDestRoot: TStaticText;
    SpeedButtonCaptureSelectDestRoot: TSpeedButton;
    SpeedButtonCapturePause: TSpeedButton;
    CapturingGauge: TGauge;
    OpenDialog: TOpenDialog;
    StatusBar: TStatusBar;
    LabelCaptureScale: TLabel;
    SpinEditCaptureScale: TSpinEdit;
    CheckBoxCapturingAutoPause: TCheckBox;
    SpinEditCaptureFreeDiskSpace: TSpinEdit;
    ButtonSnapshot: TButton;
    CheckBoxLinearDepth: TCheckBox;
    CheckBoxDiffuse: TCheckBox;
    CheckBoxCameraInfo: TCheckBox;
    CheckBoxObjectsInfo: TCheckBox;
    ButtonObjectsInfoGetSelected: TButton;
    LabelObjectsInfoCount: TLabel;
    CheckBoxObjectsMask: TCheckBox;
    ButtonObjectsMaskGetSelected: TButton;
    LabelObjectsMaskCount: TLabel;
    CheckBoxLight: TCheckBox;
    CheckBoxLightNoShadow: TCheckBox;
    procedure RadioButtonCaptureAsJpegClick(Sender: TObject);
    procedure RadioButtonCaptureAsBitmapClick(Sender: TObject);
    procedure SpeedButtonCaptureStartClick(Sender: TObject);
    procedure SpeedButtonCapturePauseClick(Sender: TObject);
    procedure SpeedButtonCaptureSelectDestRootClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ButtonSnapshotClick(Sender: TObject);
    procedure ButtonObjectsInfoGetSelectedClick(Sender: TObject);
    procedure ButtonObjectsMaskGetSelectedClick(Sender: TObject);
  private
    FBitmap32: TOSWBitmap32;
    FBitmap: TBitmap;
    FScaledBitmap: TBitmap;
    FJpeg: TJPEGImage;
    FFrame: Integer;
    FCaptureRoot: string;
    FCapturePath: string;
    FDrive: Byte;
    FMode: TCaptureMode;
    FProject: TXProject;
    FLastCadencerFrame: Int64;
    FSnapshot: Boolean;
    FParser: TOSWParserEx;
    FCameraInfo: TOSWParserStruct;
    FObjectsInfo: TOSWParserStruct;
    FInfoObjects: TPersistentObjectList;
    FMaskObjects: TPersistentObjectList;
    FHiddenObjects: TPersistentObjectList;
  public
    property Mode: TCaptureMode read FMode;
    constructor Create(AOwner: TComponent; AProject: TXProject); reintroduce; virtual;
    destructor Destroy; override;
    procedure PauseCapture(Value: Boolean);
    procedure StartCapture;
    procedure StopCapture;
    procedure DoRenderBuffer;
    procedure DoSaveSnapshot(const Prefix, TimeStamp, FrameIndex: string);
    procedure OnEndFrame(Sender: TObject);
    procedure UpdateStatusBar;
  end;

implementation

procedure TFormCapture.RadioButtonCaptureAsJpegClick(Sender: TObject); {@0061046C}
begin
end;

procedure TFormCapture.RadioButtonCaptureAsBitmapClick(Sender: TObject); {@0061047C}
begin
end;

procedure TFormCapture.SpeedButtonCaptureStartClick(Sender: TObject); {@0061048C}
begin
end;

procedure TFormCapture.SpeedButtonCapturePauseClick(Sender: TObject); {@0061053C}
begin
end;

procedure TFormCapture.SpeedButtonCaptureSelectDestRootClick(Sender: TObject); {@006104A4}
begin
end;

procedure TFormCapture.FormClose(Sender: TObject; var Action: TCloseAction); {@00612E14}
begin
end;

procedure TFormCapture.ButtonSnapshotClick(Sender: TObject); {@00612F6C}
begin
end;

procedure TFormCapture.ButtonObjectsInfoGetSelectedClick(Sender: TObject); {@00612F84}
begin
end;

procedure TFormCapture.ButtonObjectsMaskGetSelectedClick(Sender: TObject); {@0061305C}
begin
end;

constructor TFormCapture.Create(AOwner: TComponent; AProject: TXProject); {@006102CC}
begin
end;

destructor TFormCapture.Destroy; {@006103CC}
begin
end;

procedure TFormCapture.PauseCapture(Value: Boolean); {@0061054C}
begin
end;

procedure TFormCapture.StartCapture; {@006105D8}
begin
end;

procedure TFormCapture.StopCapture; {@00610E30}
begin
end;

procedure TFormCapture.DoRenderBuffer; {@00611168}
begin
end;

procedure TFormCapture.DoSaveSnapshot(const Prefix, TimeStamp, FrameIndex: string); {@00611234}
begin
end;

procedure TFormCapture.OnEndFrame(Sender: TObject); {@006114B0}
begin
end;

procedure TFormCapture.UpdateStatusBar; {@00612E28}
begin
end;

end.
