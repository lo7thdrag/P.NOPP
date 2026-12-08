unit ufrmDisplayArea;

interface

uses
  {Delphi Uses}
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage, Winapi.ShellAPI, Vcl.Imaging.jpeg, Vcl.ExtCtrls, Vcl.Buttons, Vcl.ComCtrls,
  System.ImageList, Vcl.ImgList, Vcl.WinXCalendars, AdvTimePickerDropDown, Vcl.FileCtrl, Winapi.TlHelp32, Vcl.CheckLst,

  {Project Uses}
  uRecordData, uConstantaData, uSimMgr_Client, uT3SimManager, uClassData, ufrmVideoConference, ufrmSituationBoard,
  ufrmTelegram, uLibSetting, uSimContainers, ufrmSummaryUserRole, ufrmAvailableUserRole , UfrmMapEditor, ufrmSimbolTaktis,
  ufrmAsset, ufrmFileManager, ufrmReferensi, ufrmMapPreview, RzBmpBtn, ufrmToteDisplay, ufPopChat;

type
  TfrmDisplayArea = class(TForm)
    pnlTop: TPanel;
    pnlLeft: TPanel;
    pnlCenter: TPanel;
    pnlMainCenter: TPanel;
    pnlMenejemenPengguna: TPanel;
    pnlMenejemenSimbolTaktis: TPanel;
    pnlMenejemenPeta: TPanel;
    pnlMenejemenReferensi: TPanel;
    imgMainBackground: TImage;
    pnlMainChatting: TPanel;
    pnlRight: TPanel;
    pnlMainBackground: TPanel;
    pnlLogout: TPanel;
    btnLogout: TSpeedButton;
    lblLogOut: TLabel;
    pnlResources: TPanel;
    pnlBottomResources: TPanel;
    pnlUserRole: TPanel;
    btnUserRole: TSpeedButton;
    lblUserRole: TLabel;
    pnlHeaderResouces: TPanel;
    SpeedButton3: TSpeedButton;
    lblResources: TLabel;
    pnlAsset: TPanel;
    btnAsset: TSpeedButton;
    lblAsset: TLabel;
    pnlTacticalSymbol: TPanel;
    btnTacticalSymbol: TSpeedButton;
    lblTacticalSymbol: TLabel;
    PnlMap: TPanel;
    btnMap: TSpeedButton;
    lblMap: TLabel;
    pnlReference: TPanel;
    SpeedButton7: TSpeedButton;
    lblReferensi: TLabel;
    pnlServices: TPanel;
    pnlBottomServices: TPanel;
    pnlOfficeEditor: TPanel;
    btnOfficeEditor: TSpeedButton;
    lblOfficeEditor: TLabel;
    pnlHeaderServices: TPanel;
    SpeedButton1: TSpeedButton;
    Label1: TLabel;
    pnlSituationBoard: TPanel;
    btnSituationBoard: TSpeedButton;
    lblSituationBoard: TLabel;
    pnlChatting: TPanel;
    btnChatting: TSpeedButton;
    lblChatting: TLabel;
    pnlTelegram: TPanel;
    btnTelegram: TSpeedButton;
    lblTelegram: TLabel;
    pnlVideoConference: TPanel;
    btnVideoConference: TSpeedButton;
    lblVideoConference: TLabel;
    mmoChat: TMemo;
    pnlHeaderChat: TPanel;
    btnCloseChat: TSpeedButton;
    btnUserChat: TSpeedButton;
    pnlMainOfficeEditor: TPanel;
    Panel5: TPanel;
    imgMsWord: TImage;
    imgMsExcel: TImage;
    imgMsPowerPoint: TImage;
    imgMsPaint: TImage;
    Label8: TLabel;
    Panel1: TPanel;
    SpeedButton4: TSpeedButton;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel6: TPanel;
    imgChrome: TImage;
    Panel7: TPanel;
    pnlMyDesktop: TPanel;
    btnMyDesktop: TSpeedButton;
    lblMyDesktop: TLabel;
    pnlMenejemenBeranda: TPanel;
    pnlTopSide: TPanel;
    pnlSeparatorBawah: TPanel;
    pnlLogoHeader: TPanel;
    btnAOTC: TSpeedButton;
    lblOrganisasiTugas: TLabel;
    pnlSparatorAtas: TPanel;
    pnlListMyFile: TPanel;
    pnlMdmConsoleName: TPanel;
    Label2: TLabel;
    pnlHeaderMyDeskstop: TPanel;
    pnlCariPengguna: TPanel;
    pnlListPengguna: TPanel;
    cbbSearchType: TComboBox;
    cbbxFilterSearch: TComboBox;
    lblsearch: TLabel;
    lvUserRole: TListView;
    pnlCariReferensi: TPanel;
    Label4: TLabel;
    cbbKategoriReferensi: TComboBox;
    pnlListReferensi: TPanel;
    lvReferensi: TListView;
    pnlCariPeta: TPanel;
    Label9: TLabel;
    pnlListPeta: TPanel;
    lvGameArea: TListView;
    pnlCariSimbolTaktis: TPanel;
    Label10: TLabel;
    cbbSearchTipe: TComboBox;
    cbbFilterSearch: TComboBox;
    pnlListSImbolTaktis: TPanel;
    lvTacticalSymbol: TListView;
    lblConsoleName: TLabel;
    pnlMdmOrganisasiTugas: TPanel;
    Label12: TLabel;
    pnlMdmUserRole: TPanel;
    Label14: TLabel;
    lblRole: TLabel;
    lblSubRole: TLabel;
    pnlMdmTahapan: TPanel;
    Label5: TLabel;
    lblUserRoleIdentifier: TLabel;
    lvFileData: TListView;
    pnlHeaderFileData: TPanel;
    Label3: TLabel;
    edtCari: TEdit;
    pnlMdmTools: TPanel;
    pnlSparMdm: TPanel;
    AdvWatch1: TAdvWatch;
    CalendarView1: TCalendarView;
    pnlMdmMainLeft: TPanel;
    pnlHeaderBeranda: TPanel;
    Panel22: TPanel;
    Panel23: TPanel;
    Label6: TLabel;
    pnlHeaderPengguna: TPanel;
    Label7: TLabel;
    pnlSparBottom: TPanel;
    pnlSparLeft: TPanel;
    pnlSparRight: TPanel;
    pnlHeaderReferensi: TPanel;
    Label13: TLabel;
    pnlHeaderSimbolTaktis: TPanel;
    Label15: TLabel;
    pnlHeaderPeta: TPanel;
    Label16: TLabel;
    lstUserChat: TListBox;
    edtSearch: TEdit;
    edtSearchMap: TEdit;
    edtTacticalSearch: TEdit;
    pnlRightTactical: TPanel;
    imgPreview: TImage;
    Image1: TImage;
    Label11: TLabel;
    pnlKeteranganGambar: TPanel;
    Label17: TLabel;
    lblKeterangan: TLabel;
    lblTipe: TLabel;
    lblKategori: TLabel;
    Image2: TImage;
    lblNamaGambar: TLabel;
    pnlMenejemenAsset: TPanel;
    pnlHeaderAsset: TPanel;
    Label18: TLabel;
    pnlCariAsset: TPanel;
    Label19: TLabel;
    pnlListAsset: TPanel;
    lvAsset: TListView;
    Image6: TImage;
    cbbFilter: TComboBox;
    cbbSearch: TComboBox;
    editSearch: TEdit;
    edtSearchReferensi: TEdit;
    pnlSparatorTacticalSymbol: TPanel;
    btnAddAsset: TRzBmpButton;
    btnEditAsset: TRzBmpButton;
    btnDeleteAsset: TRzBmpButton;
    btnUpload: TRzBmpButton;
    btnDownload: TRzBmpButton;
    btnDelete: TRzBmpButton;
    btnAddUser: TRzBmpButton;
    btnEditUser: TRzBmpButton;
    btnDeleteUser: TRzBmpButton;
    btnAdd: TRzBmpButton;
    btnEdit: TRzBmpButton;
    btnPreview: TRzBmpButton;
    btnDeleteMap: TRzBmpButton;
    btnUploadReferensi: TRzBmpButton;
    btnDownloadReferensi: TRzBmpButton;
    btnDeleteReferensi: TRzBmpButton;
    btnAddTacticalSymbol: TRzBmpButton;
    btnEditTacticalSymbol: TRzBmpButton;
    btnDownloadTacticalSymbol: TRzBmpButton;
    btnDeleteTacticalSymbol: TRzBmpButton;
    ilClientStateColor: TImageList;
    lblNamaChat: TLabel;
    Panel2: TPanel;
    pnlToteDisplay: TPanel;
    btnToteDisplay: TSpeedButton;
    lblToteDisplay: TLabel;
    trycnMessage: TTrayIcon;
    pnlSituationBoardController: TPanel;
    lblSituationBoardController: TLabel;
    btn1: TSpeedButton;
    imgNotifikasi: TImage;
    imgNotifikasiTel: TImage;
    imgNotifikasiFil: TImage;
    lvCommunicatonAdrres: TListView;
    lblCommunicationAddres: TLabel;
    imgRefresh: TImage;
    pnlFilter: TPanel;
    cbbFilterUserRole: TComboBox;
    cbbFilterSubRole: TComboBox;
    chkSelectAll: TCheckBox;
    clbBroadcast: TCheckListBox;
    pnlChatBawah: TPanel;
    pnlBottomChat: TPanel;
    edtChatBox: TEdit;
    btnSendChat: TButton;
    pnlSparatorchat: TPanel;
    btnBroadcast: TSpeedButton;

    procedure btnAOTCClick(Sender: TObject);

    {$REGION ' Form Procedure '}
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    {$ENDREGION}

    {$REGION ' Beranda Procedure '}
    procedure BerandaClick(Sender: TObject);
    procedure btnUploadClick(Sender: TObject);
    procedure btnDownloadClick(Sender: TObject);
    procedure btnRemoveClick(Sender: TObject);

    procedure lvFileDataSelectItem(Sender: TObject; Item: TListItem;Selected: Boolean);
    procedure pnlBerandaManajemenShow;
    procedure UpdateDataFile;
    procedure UpdatelvCommunicationAddres;
    {$ENDREGION}

    {$REGION ' Asset Procedure '}
    procedure AssetClick(Sender: TObject);
    procedure pnlAsetManajemenShow;
    {$ENDREGION}

    {$REGION ' Simbol Taktis Procedure '}
    procedure SimbolTaktisClick(Sender: TObject);
    procedure btnAddTacticalSymbolClick(Sender: TObject);
    procedure btnEditTacticalSymbolClick(Sender: TObject);
    procedure btnDeleteTacticalSymbolClick(Sender: TObject);
    procedure edtSearchKeyPressTactical(Sender: TObject; var Key: Char);

    procedure cbbFilterSearchSelect(Sender: TObject);
    procedure cbbSearchtipeSelect(Sender: TObject);
    procedure lvTacticalSymbolleSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);
    procedure btnUnduhClick(Sender: TObject);

    procedure pnlSimbolTaktisManajemenShow;
    procedure UpdateSimbolTaktis;
    {$ENDREGION}

    {$REGION ' Pengguna Procedure '}
    procedure PenggunaClick(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnEditClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);

    procedure cbbxFilterSearchSelect(Sender: TObject);
    procedure cbbSearchTypeSelect(Sender: TObject);
    procedure edtSearchKeyPress(Sender: TObject; var Key: Char);
    procedure lvUserRoleSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);

    procedure pnlPenggunaManajemenShow;
    procedure UpdateDataPengguna;
    {$ENDREGION}

    {$REGION ' Peta Procedure '}
    procedure PetaClick(Sender: TObject);
    procedure btnAddMapClick(Sender: TObject);
    procedure btnEditMapClick(Sender: TObject);
    procedure btnDeleteMapClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure lvGameAreaSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);
    procedure edtSearchMapKeyPress(Sender: TObject; var Key: Char);
    procedure DeleteGameAreaDirectory(const aPathName, aFileName: string);
    procedure pnlPetaManajemenShow;
    procedure UpdateGameAreaList;
    {$ENDREGION}

    {$REGION ' Referensi Procedure '}
    procedure ReferensiClick(Sender: TObject);

    procedure btnUploadReferensiClick(Sender: TObject);
    procedure btnDownloadReferensiClick(Sender: TObject);
    procedure edtSearchKeyPressReferensi(Sender: TObject; var Key: Char);
    procedure cbbSearchReferensiSelect(Sender: TObject);

    procedure pnlReferensiShow;
    procedure UpdateDataReferensi;
    {$ENDREGION}

    {$REGION ' Office Editor Procedure '}
    procedure OfficeEditorClick(Sender: TObject);
    procedure imgMsPaintClick(Sender: TObject);
    procedure imgMsPowerPointClick(Sender: TObject);
    procedure imgMsExcelClick(Sender: TObject);
    procedure imgMsWordClick(Sender: TObject);
    procedure imgChromeClick(Sender: TObject);

    procedure IconMenuMouseEnter(Sender: TObject);
    procedure IconMenuMouseLeave(Sender: TObject);
    procedure IconLoad;
    {$ENDREGION}

    {$REGION ' Situation Board Procedure '}
    procedure SituationBoardClick(Sender: TObject);
    {$ENDREGION}

    {$REGION ' Obrolan Procedure '}
    procedure ObrolanClick(Sender: TObject);
    procedure btnUserChatClick(Sender: TObject);
    procedure btnMessageChatClick(Sender: TObject);
    procedure btnCloseChatClick(Sender: TObject);
    procedure lstUserChatDblClick(Sender: TObject);
    procedure btnBroadcastClick(Sender: TObject);
    procedure clbBroadcastClickCheck(Sender: TObject);
    procedure cbbFilterChange(Sender: TObject);
    procedure chkSelectAllClick(Sender: TObject);

    procedure ShowChatPopupNotify(IdSender, IdReceiver: Integer);
    procedure ShowReadNotify(IdUser: Integer);
    procedure ShowFileReadNotify(IdSender, IdReceiver: Integer; FileName: string);

    {$ENDREGION}

    {$REGION ' Telegram Procedure '}
    procedure TelegramClick(Sender: TObject);
    procedure ShowFilePopupNotify(IdSender : Integer; IdReceiver : Integer; FileName : string; FilePath : string; AFilePopupType : TFilePopupType);
    {$ENDREGION}

    {$REGION ' Video Conference Procedure '}
    procedure VideoConferenceClick(Sender: TObject);
    {$ENDREGION}

    {$REGION ' Tote Display Procedure '}
    procedure ToteDisplayClick(Sender: TObject);
    {$ENDREGION}

    {$REGION ' Situation Board Controller Procedure '}
    procedure SituationBoardControllerClick(Sender: TObject);
    {$ENDREGION}

    procedure LogOutClick(Sender: TObject);

    procedure btnSendChatClick(Sender: TObject);
    procedure lvReferensiSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);
    procedure btnRemoveReferensiClick(Sender: TObject);
    procedure btnAddAssetClick(Sender: TObject);
    procedure btnDeleteAssetClick(Sender: TObject);
    procedure btnEditAssetClick(Sender: TObject);
    procedure cbbFilterSelect(Sender: TObject);
    procedure editSearchKeyPressAsset(Sender: TObject; var Key: Char);
    procedure cbbSearchSelect(Sender: TObject);
    procedure lvAssetSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);
    procedure edtCariKeyPress(Sender: TObject; var Key: Char);
    procedure edtChatBoxKeyPress(Sender: TObject; var Key: Char);
    procedure imgRefreshClick(Sender: TObject);

  private
    iconName : string;
    filePath, imgChoice : string;

    flagTable : Boolean;
    SearchName : string;
    ItemSearchIndex : Integer;

    FFileDataList : TList;
    FFileReferensiList : TList;
    FRoleList : TList;
    FSubRoleList : TList;
    FUserRoleList : TList;
    FGameAreaList : TList;
    FTacticalSymbolList : TList;
    FAssetList : TList;

    FSelectedPengguna : TUserRole;
    FSelectedUserChat : TUserRole;
    FSelectedUserTelegram : TUserRole;
    FSelectedUserFileTransfer : TUserRole;
    FSelectedFileBeranda : TFile_Data;
    FSelectedFileReferensi : TFile_Data;
    FSelectedGameArea : TGame_Area_Definition;
    FSelectedTacticalSymbol : TTactical_Symbol;
    FSelectedAsset : TAsset;

    selectedUserChat : string;
    FUpdateList : Boolean;

    function GetApp(appName : String): Boolean;

    procedure RoundCornerOf(Control: TWinControl; val1, val2: Integer);
    procedure AddSearchTypeItems;
    procedure AddSearchTacticalSymbolItems;
    procedure AddSearchAssetItems;

    procedure AddCbbRole;
    procedure AddCbbSubRole;
    function GetRoleIndex(id : string):Integer;

    procedure IsiFilter;
    function LolosFilter(u: TUserRole): Boolean;

  public
    ChatOpen          : Boolean;
    TelegramOpen      : Boolean;
    FileTransferOpen  : Boolean;
    ChatPage          : Byte; {0: userpage; 1: chatpage}
    TelegramPage      : Byte; {0: userpage; 1: chatpage}
    FileTransferPage  : Byte; {0: userpage; 1: chatpage}

    function GetUserNameById(Id: Integer): string;
    function GetLastChatMessage(IdSender, IdReceiver: Integer): string;

    {Cicil Cantik}
    function GetLastTelegramMessage(IdSender, IdReceiver: Integer): string;
    function GetLastFileTransferMessage(IdSender, IdReceiver: Integer): string;

    procedure UpdateClientHistoryTelegram(IdSender, IdReceiver : Integer);
    procedure UpdateClientTelegram;
    procedure ShowNotificationTelegram;
    procedure ShowNotifikasiFileTransfer;

    procedure UpdateDataAset;

    procedure UpdateClientChatting;
    procedure ShowNotificationChat;
    procedure UpdateClientHistoryChat(IdSender, IdReceiver : Integer);

    procedure SetPanelInstruktur;
    procedure SetPanelOfficial;

    procedure SetPanelController;

    procedure LoadBackgroundByRole;

  end;

  function frmDisplayArea_Instance: TfrmDisplayArea;

var
  frmDisplayArea: TfrmDisplayArea;

implementation

uses
  uDataModule, uConsoleData;

{$R *.dfm}

function frmDisplayArea_Instance: TfrmDisplayArea;
begin
  if not Assigned(frmDisplayArea) then
    Application.CreateForm(TfrmDisplayArea, frmDisplayArea);

  Result := frmDisplayArea;
end;

procedure EnableComposited(WinControl:TWinControl);
var
  i:Integer;
  NewExStyle:DWORD;
begin
  NewExStyle := GetWindowLong(WinControl.Handle, GWL_EXSTYLE) or WS_EX_COMPOSITED;
  SetWindowLong(WinControl.Handle, GWL_EXSTYLE, NewExStyle);

  for I := 0 to WinControl.ControlCount - 1 do
    if WinControl.Controls[i] is TWinControl then
      EnableComposited(TWinControl(WinControl.Controls[i]));
end;

procedure TfrmDisplayArea.RoundCornerOf(Control: TWinControl; val1, val2: Integer);
var
  R : TRect;
  Rgn : HRGN;
begin
  with Control do
  begin
    R := ClientRect;
    Rgn := CreateRoundRectRgn(R.Left, R.Top, R.Right, R.Bottom, val1, val2);
    SetWindowRgn(Handle, Rgn, True) ;
    Invalidate
  end;
end;

procedure TfrmDisplayArea.btnAOTCClick(Sender: TObject);
begin
  if pnlLeft.Width > 50 then
  begin
    pnlLeft.Width := 50;
  end
  else
  begin
    pnlLeft.Width := 250;
  end;
end;

{$REGION ' Form Procedure '}

procedure TfrmDisplayArea.FormCreate(Sender: TObject);
begin
  EnableComposited(pnlMainBackground);
  EnableComposited(pnlTop);
  EnableComposited(pnlLeft);
  EnableComposited(pnlCenter);
  EnableComposited(pnlRight);

  RoundCornerOf(pnlMdmConsoleName, 15, 15);
  RoundCornerOf(pnlMdmOrganisasiTugas, 15, 15);
  RoundCornerOf(pnlMdmUserRole, 15, 15);
  RoundCornerOf(pnlMdmTahapan, 15, 15);

  FFileDataList := TList.Create;
  FRoleList := TList.Create;
  FSubRoleList := TList.Create;
  FUserRoleList := TList.Create;
  FGameAreaList := TList.Create;
  FFileReferensiList := TList.Create;
end;

procedure TfrmDisplayArea.FormDestroy(Sender: TObject);
begin
  FreeItemsAndFreeList(FFileDataList);
  FreeItemsAndFreeList(FRoleList);
  FreeItemsAndFreeList(FSubRoleList);
  FreeItemsAndFreeList(FUserRoleList);
  FreeItemsAndFreeList(FGameAreaList);
  FreeItemsAndFreeList(FFileReferensiList);
end;

procedure TfrmDisplayArea.FormShow(Sender: TObject);
begin

//  with simMgrClient.MyConsoleData do
//  begin
//    lblConsoleName.Caption := Identifier;
//    lblRole.Caption := UserRoleData.FRoleData.RoleAcronim;
//    lblSubRole.Caption := UserRoleData.FSubRoleData.SubRoleAcronim;
//    lblUserRoleIdentifier.Caption := UserRoleData.FData.UserRoleAcronim;

//    if UserRoleData.FData.SubRoleIndex = 5 then
//      imgMainBackground.Picture.LoadFromFile(vGameDataSetting.ImageBackgroundLogin + 'wallpaperNTWODisplayArea.png')
//    else if UserRoleData.FData.SubRoleIndex = 6 then
//      imgMainBackground.Picture.LoadFromFile(vGameDataSetting.ImageBackgroundLogin + 'wallpaperATWODisplayArea.png')
//    else if UserRoleData.FData.SubRoleIndex = 1 then
//      imgMainBackground.Picture.LoadFromFile(vGameDataSetting.ImageBackgroundLogin + 'wallpaperINWODisplayArea.png')
//    else if UserRoleData.FData.SubRoleIndex = 2 then
//      imgMainBackground.Picture.LoadFromFile(vGameDataSetting.ImageBackgroundLogin + 'wallpaperINWODisplayArea.png')
//  end;

  LoadBackgroundByRole;

  if vGameDataSetting.FormController then
  begin
    SetPanelController;
  end
  else
  begin
    SetPanelOfficial;
  end;

  pnlBerandaManajemenShow;
  pnlRight.Width := 0;
end;

{$ENDREGION}

{$REGION ' Beranda Procedure '}

procedure TfrmDisplayArea.BerandaClick(Sender: TObject);
begin
  pnlBerandaManajemenShow;
end;

procedure TfrmDisplayArea.pnlBerandaManajemenShow;
begin
  pnlMenejemenBeranda.BringToFront;

  with simMgrClient.MyConsoleData do
  begin
    lblConsoleName.Caption := Identifier;
    lblRole.Caption := UserRoleData.FRoleData.RoleAcronim;
    lblSubRole.Caption := UserRoleData.FSubRoleData.SubRoleAcronim;
    lblUserRoleIdentifier.Caption := UserRoleData.FData.UserRoleAcronim;
  end;

  CalendarView1.Date := Now;

  UpdateDataFile;
end;

procedure TfrmDisplayArea.btnDownloadClick(Sender: TObject);
var
  localDirTemp : String;
  serverDirTemp : String;
  localFileTemp : String;

begin
  if not Assigned(FSelectedFileBeranda) then
  begin
    ShowMessage('Please select an item.');
    Exit;
  end;
  if Assigned(FSelectedFileBeranda) then
  begin
    SelectDirectory('Select a directory', vGameDataSetting.LocalDirectory, localDirTemp);

    serverDirTemp := vGameDataSetting.FileDirectory + FSelectedFileBeranda.FData.Encripted_File_Name;
    localFileTemp := localDirTemp + '\' + FSelectedFileBeranda.FData.Nama_File;

    CopyFile(PWideChar(serverDirTemp), PWideChar(localFileTemp), False);
  end;

end;

procedure TfrmDisplayArea.btnUploadClick(Sender: TObject);
var
  addressTemp : PWideChar;
  filNameTemp : string;
  saveDialog : TSaveDialog;
  saveFileTemp : TFile_Data;
  fileDataTemp : TRecFile_Data;

begin
  saveDialog := TSaveDialog.Create(self);
  saveDialog.InitialDir := GetCurrentDir;
  saveDialog.Filter := 'Word file|*.docx|Excel file|*.xlsx|Power Point file|*.pptx';
  saveDialog.DefaultExt := 'docx';
  saveDialog.FilterIndex := 1;

  if saveDialog.Execute then
  begin
    addressTemp := PWideChar(saveDialog.FileName);
    filNameTemp := ExtractFileName(saveDialog.FileName);

    with fileDataTemp do
    begin
      Nama_File           := filNameTemp;
      Directory_Path      := vGameDataSetting.FileDirectory;
      Encripted_File_Name := '';
      Tipe_File           := ExtractFileExt(saveDialog.FileName);
      Modified_Date       := DateToStr(Now);
      Modified_By         := simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleAcronim;
      id_User             := simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex;

      if dmINWO.InsertFile(fileDataTemp) then
      begin
        dmINWO.UpdateFile(fileDataTemp);
        ShowMessage('Data has been saved');
      end;
    end;

    CopyFile(addressTemp, PWideChar(vGameDataSetting.FileDirectory + '\' + fileDataTemp.Encripted_File_Name), False);
  end
  else
    ShowMessage('Save file was cancelled');

  saveDialog.Free;

  UpdateDataFile;
end;

procedure TfrmDisplayArea.btnRemoveClick(Sender: TObject);
var
  warning : Integer;
  serverDirTemp : String;

begin
  if not Assigned(FSelectedFileBeranda) then
  begin
    ShowMessage('Please select an item.');
    Exit;
  end;

  warning := MessageDlg('Are you sure to delete this item?', mtConfirmation, mbOKCancel, 0);

  if warning = mrOK then
  begin
    if Assigned(FSelectedFileBeranda) then
    begin
      serverDirTemp := vGameDataSetting.FileDirectory + FSelectedFileBeranda.FData.Encripted_File_Name;

      with FSelectedFileBeranda.FData do
      begin
        if dmINWO.DeleteFile(ID_File) then
          ShowMessage('Data has been deleted');
      end;

      DeleteFile(serverDirTemp);
      FSelectedFileBeranda := nil;
    end;

    UpdateDataFile;
  end;
end;

procedure TfrmDisplayArea.lvFileDataSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);
begin
  FSelectedFileBeranda := nil;

  if Selected then
  begin
    if (Item = nil) or (item.Data = nil) then
    begin
      MessageDlg('File Corrupted', mtInformation, [mbOK], 0);
      Exit;
    end;

    FSelectedFileBeranda := Item.Data;
  end
end;

procedure TfrmDisplayArea.edtCariKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    UpdateDataFile;
  end;
end;

procedure TfrmDisplayArea.edtChatBoxKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    btnSendChatClick(nil);
  end;
end;

procedure TfrmDisplayArea.UpdateDataFile;
var
  i : Integer;
  fileDataTemp : TFile_Data;
  li : TListItem;

begin
  lvFileData.Items.Clear;

  if edtCari.Text <> '' then
  begin
    dmINWO.GetFilterSearchDataFile(FFileDataList, edtCari.Text)
  end
  else if edtCari.Text = '' then
  begin
    dmINWO.GetAllFile(FFileDataList);
  end;

//  dmINWO.GetAllFileByUserRoleId(simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex, FFileDataList);

  for i := 0 to FFileDataList.Count - 1 do
  begin
    fileDataTemp := FFileDataList.Items[i];

    if simMgrClient.MyConsoleData.Group = cgInstructor then
    begin
      li := lvFileData.Items.Add;
      li.SubItems.Add(fileDataTemp.FData.Nama_File);
      li.StateIndex := Integer(SetFileExtentionToEnum(fileDataTemp.FData.Tipe_File));
      li.SubItems.Add(fileDataTemp.FData.Directory_Path);
      li.SubItems.Add(fileDataTemp.FData.Modified_Date);
      li.SubItems.Add(fileDataTemp.FData.Modified_By);
      li.Data := fileDataTemp;
    end
    else
    begin
      if simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleAcronim = fileDataTemp.FData.Modified_By then
      begin
        li := lvFileData.Items.Add;
        li.SubItems.Add(fileDataTemp.FData.Nama_File);
        li.StateIndex := Integer(SetFileExtentionToEnum(fileDataTemp.FData.Tipe_File));
        li.SubItems.Add(fileDataTemp.FData.Directory_Path);
        li.SubItems.Add(fileDataTemp.FData.Modified_Date);
        li.SubItems.Add(fileDataTemp.FData.Modified_By);
        li.Data := fileDataTemp;
      end;
    end;
  end;
end;

{$ENDREGION}

{$REGION ' Asset Procedure '}

procedure TfrmDisplayArea.AssetClick(Sender: TObject);
begin
  pnlAsetManajemenShow;
end;

procedure TfrmDisplayArea.pnlAsetManajemenShow;
begin
  pnlMenejemenAsset.BringToFront;
  UpdateDataAset
end;

procedure TfrmDisplayArea.UpdateDataAset;
var
  i : Integer;
  AssetTemp : TAsset;
  li: TListItem;
  val_Domain : string;
  val_Category : string;
begin
  lvAsset.Items.Clear;

  if flagTable = True then
    dmINWO.GetSearchVehicleDef(ItemSearchIndex, SearchName, FAssetList)
  else
    dmINWO.GetAllVehicleDef(FAssetList);

  for i := 0 to FAssetList.Count - 1 do
  begin
    AssetTemp := FAssetList.Items[i];

    li := lvAsset.Items.Add;
    li.Caption := IntToStr(i+1);
    li.SubItems.Add(AssetTemp.FData.VehicleIdentifier);
    li.SubItems.Add(AssetTemp.FData.VehicleClass);
    li.SubItems.Add(AssetTemp.FData.VehicleNation);

    case AssetTemp.FData.PlatformDomain of
      0: val_Domain := 'Air';
      1: val_Domain := 'Surface';
      2: val_Domain := 'Subsurface';
      3: val_Domain := 'Land';
      4: val_Domain := 'Amphibious';
    end;

    li.SubItems.Add(val_Domain);

    li.Data := AssetTemp;
  end;
end;

procedure TfrmDisplayArea.btnAddAssetClick(Sender: TObject);
begin
  if not Assigned(frmAsset) then
    frmAsset := TfrmAsset.Create(Self);

  try
    with frmAsset do
    begin
      SelectedAsset := TAsset.Create;
      Show;
    end;
  finally
  end;
    UpdateDataAset;
end;

procedure TfrmDisplayArea.btnDeleteAssetClick(Sender: TObject);
var
  warning : Integer;
begin
  if not Assigned(FSelectedAsset) then
  begin
    ShowMessage('Please select an item.');
    Exit;
  end;
  if lvAsset.ItemIndex <> -1 then
  begin
    warning := MessageDlg('Are you sure to delete this item?', mtConfirmation, mbOKCancel, 0);

    if warning = mrOK then
    begin
      with FSelectedAsset.FData do
      begin
        {Pengecekan Relasi Dengan Host Sebagai Embarked}
        if dmINWO.GetThisVehicleInOtherPlatform(VehicleIndex) > 0 then
        begin
          ShowMessage('Cannot delete, This vehicle used as Embarked Platform by some Vehicle');
          Exit;
        end;

        dmINWO.DeleteFittedWeaponLauncherOnBoard(1, VehicleIndex);
        dmINWO.DeleteChaffLauncherOnBoard(VehicleIndex);

        dmINWO.DeleteRadarOnBoard(1, VehicleIndex);
        dmINWO.DeleteESMOnBoard(1, VehicleIndex);
        dmINWO.DeleteEODOnBoard(1, VehicleIndex);
        dmINWO.DeleteMADOnBoard(1, VehicleIndex);
        dmINWO.DeleteSonobuoyOnBoard(1, VehicleIndex);
        dmINWO.DeleteSonarOnBoard(1, VehicleIndex);

        dmINWO.DeleteFittedWeaponOnBoard(1, VehicleIndex);
        dmINWO.DeletePointEffectOnBoard(1, VehicleIndex);

        dmINWO.DeleteRadarNoiseJammerOnBoard(1, VehicleIndex);
        dmINWO.DeleteAirBubbleOnBoard(1, VehicleIndex);
        dmINWO.DeleteAcousticDecoyOnBoard(1, VehicleIndex);
        dmINWO.DeleteSelfDefensiveJammerOnBoard(1, VehicleIndex);
        dmINWO.DeleteTowedJammerDecoyOnBoard(1, VehicleIndex);
        dmINWO.DeleteFloatingDecoyOnBoard(1, VehicleIndex);
        dmINWO.DeleteChaffOnBoard(1, VehicleIndex);
        dmINWO.DeleteInfraredDecoyOnBoard(1, VehicleIndex);

        dmINWO.DeleteHostedPlatform(1, VehicleIndex);

        if dmINWO.DeleteVehicleDef(VehicleIndex) then
          ShowMessage('Data has been deleted');
      end;

      UpdateDataAset;
    end;
  end;
end;

procedure TfrmDisplayArea.btnEditAssetClick(Sender: TObject);
begin
  if not Assigned(FSelectedAsset) then
  begin
    ShowMessage('Please select an item.');
    Exit;
  end;
  if lvAsset.ItemIndex <> -1 then
  begin
    if not Assigned(frmAsset) then
      frmAsset := TfrmAsset.Create(Self);

    try
      with frmAsset do
      begin
        SelectedAsset := FSelectedAsset;
        Show;
      end;
    finally
    end;

//    UpdateDataAset;
  end;
end;

procedure TfrmDisplayArea.cbbFilterSelect(Sender: TObject);
begin
  cbbSearch.ItemIndex := 0;

  case cbbFilter.ItemIndex of
    0 : {All}
    begin
      editSearch.Clear;
      flagTable := False;
      UpdateDataAset;
      editSearch.Visible := False;
      cbbSearch.Visible := False;
    end;
    1 : {Class}
    begin
      editSearch.Clear;
      cbbSearch.Visible := False;
      editSearch.Visible := True;
    end;
    2 : {Nation}
    begin
      editSearch.Clear;
      cbbSearch.Visible := False;
      editSearch.Visible := True;
    end;
    3 : {Domain}
    begin
      AddSearchAssetItems;
      editSearch.Visible := False;
      cbbSearch.Visible := True;
      cbbSearch.ItemIndex := 0;
    end;
  end;
end;

procedure TfrmDisplayArea.editSearchKeyPressAsset(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if (editSearch.Text <> '') and (cbbFilter.ItemIndex > 0) then
    begin
      ItemSearchIndex := cbbFilter.ItemIndex;
      SearchName := editSearch.Text;
      flagTable := True;
      UpdateDataAset;
    end
    else if editSearch.Text = '' then
    begin
      flagTable := False;
      UpdateDataAset;
    end;
  end;
end;

procedure TfrmDisplayArea.cbbSearchSelect(Sender: TObject);
begin
  ItemSearchIndex := cbbFilter.ItemIndex;
  SearchName := IntToStr(cbbSearch.ItemIndex);
  flagTable := True;
  UpdateDataAset;
end;

procedure TfrmDisplayArea.AddCbbRole;
var
  i : Integer;
  roleTemp : TRole;
begin
  cbbSearchType.Items.Clear;

  dmINWO.GetAllRole(FRoleList);

  for i := 0 to FRoleList.Count - 1 do
  begin
    roleTemp := FRoleList.Items[i];
    cbbSearchType.Items.AddObject(roleTemp.FData.RoleAcronim, roleTemp);
  end;
end;

function TfrmDisplayArea.GetApp(appName: String): Boolean;
var
  connector, killer :THandle;
  stamped : LongBool;
  exe : TProcessEntry32;
  IDExe : Integer;
  flag : Boolean;

begin

  Result := False;

  connector := CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
  exe.dwSize := sizeOf(exe);
  stamped := Process32First(connector, exe);

  while stamped do
  begin
    stamped := Process32Next(connector, exe);

    if exe.szExeFile = appName then
    begin
      IDExe := exe.th32ProcessID;
      Result := True;
      Break
    end;

  end;
end;

function TfrmDisplayArea.GetLastChatMessage(IdSender,IdReceiver: Integer): string;
var
  tempList: TList;
  i: Integer;
  chat: TChatting;
begin
  Result := '';

  tempList := TList.Create;
  try
    SimManager.SimChatting.GetChattingBySending(IdReceiver, IdSender, tempList);

    if tempList.Count > 0 then
    begin
      chat := tempList.Items[tempList.Count - 1];
      Result := chat.ChatMessage;
    end;
  finally
    tempList.Free;
  end;

end;

function TfrmDisplayArea.GetLastFileTransferMessage(IdSender, IdReceiver: Integer): string;
var
  tempList: TList;
  i: Integer;
  FileTransfer: TFileTransfer;
begin
  Result := '';

  tempList := TList.Create;
  try
    SimManager.SimFileTransfer.GetFileTransferBySender(IdSender, tempList);

    if tempList.Count > 0 then
    begin
      FileTransfer := tempList.Items[tempList.Count - 1];
      Result := FileTransfer.FileTransferMessage;
    end;
  finally
    tempList.Free;
  end;

end;

function TfrmDisplayArea.GetLastTelegramMessage(IdSender, IdReceiver: Integer): string;
var
  tempList: TList;
  i: Integer;
  Telegram: TTelegram;
begin
  Result := '';

  tempList := TList.Create;
  try
    SimManager.SimTelegram.GetTelegramBySender(IdSender, tempList);

    if tempList.Count > 0 then
    begin
      Telegram := tempList.Items[tempList.Count - 1];
      Result := Telegram.TelegramMessage;
    end;
  finally
    tempList.Free;
  end;

end;

function TfrmDisplayArea.GetRoleIndex(id: string): Integer;
var
  i : Integer;
  roleTemp : TRole;
begin
  Result := 0;

  for i := 0 to FRoleList.Count - 1 do
  begin
    roleTemp := FRoleList.Items[i];

    if roleTemp.FData.RoleAcronim = id then
    begin
      Result := roleTemp.FData.RoleIndex;
      Break;
    end;
  end;
end;

function TfrmDisplayArea.GetUserNameById(Id: Integer): string;
var
  i   : Integer;
  Rec : TUserRole;
begin
  Result := 'UNKNOWN';

  for i := 0 to simMgrClient.SimUserRole.UserList.Count - 1 do
  begin
    Rec := simMgrClient.SimUserRole.UserList[i];

    if Assigned(Rec) then
    begin
      if Rec.FData.UserRoleIndex = Id then
      begin
        Result := Rec.FData.UserRoleAcronim + ' - ' + Rec.FSubRoleData.SubRoleIdentifier;
        Exit;
      end;
    end;
  end;

end;

procedure TfrmDisplayArea.AddCbbSubRole;
var
  i : Integer;
  subRoleTemp : TSubRole;
begin
  cbbSearchType.Items.Clear;

  dmINWO.GetAllSubRole(FSubRoleList);

  for i := 0 to FSubRoleList.Count - 1 do
  begin
    subRoleTemp := FSubRoleList.Items[i];
    cbbSearchType.Items.AddObject(subRoleTemp.FData.SubRoleAcronim, subRoleTemp);
  end;
end;

procedure TfrmDisplayArea.AddSearchAssetItems;
begin
  cbbSearch.Items.Clear;

  cbbSearch.Items.Add('Air');
  cbbSearch.Items.Add('Surface');
  cbbSearch.Items.Add('Subsurface');
  cbbSearch.Items.Add('Land');
  cbbSearch.Items.Add('Amphibious');
end;

procedure TfrmDisplayArea.lvAssetSelectItem(Sender: TObject; Item: TListItem;
  Selected: Boolean);
begin
  if Selected then
  begin
    if (Item = nil) or (Item.Data = nil) then
      Exit;

    FSelectedAsset := TAsset(lvAsset.Selected.Data);
  end;
end;

{$ENDREGION}

{$REGION ' Simbol Taktis Procedure '}

procedure TfrmDisplayArea.SimbolTaktisClick(Sender: TObject);
begin
  pnlSimbolTaktisManajemenShow;
end;

procedure TfrmDisplayArea.pnlSimbolTaktisManajemenShow;
begin
  pnlMenejemenSimbolTaktis.BringToFront;

  UpdateSimbolTaktis;
end;

procedure TfrmDisplayArea.AddSearchTacticalSymbolItems;
begin
  if cbbFilterSearch.ItemIndex = 1 then
  begin
    cbbSearchTipe.Items.Clear;
    cbbSearchTipe.Items.Add('TAKTIS TNI AL');
  end
  else if cbbFilterSearch.ItemIndex = 2 then
  begin
    cbbSearchTipe.Items.Add('PESAWAT TERBANG SAYAP PUTAR');
    cbbSearchTipe.Items.Add('ALAT KENDALI OPS');
    cbbSearchTipe.Items.Add('ANGKATAN LAIN');
    cbbSearchTipe.Items.Add('KAPAL');
    cbbSearchTipe.Items.Add('KEGIATAN-MANUVERA');
    cbbSearchTipe.Items.Add('KOMANDO');
    cbbSearchTipe.Items.Add('KOMANDO OPERASIONAL');
    cbbSearchTipe.Items.Add('LAINNYA');
    cbbSearchTipe.Items.Add('MARINIR');
    cbbSearchTipe.Items.Add('MEDAN');
    cbbSearchTipe.Items.Add('PANGKALAN');
    cbbSearchTipe.Items.Add('PESAWAT TERBANG SAYAP TETAP');
  end;
end;

procedure TfrmDisplayArea.cbbSearchtipeSelect(Sender: TObject);
begin
  ItemSearchIndex := cbbFilterSearch.ItemIndex;
  SearchName := IntToStr(cbbSearchTipe.ItemIndex);
  flagTable := True;
  UpdateSimbolTaktis;
end;

procedure TfrmDisplayArea.cbbFilterSearchSelect(Sender: TObject);
begin
  cbbSearchTipe.Clear;

  case cbbFilterSearch.ItemIndex of
    0: {All}
    begin
      edtTacticalSearch.Clear;
      flagTable := False;
      UpdateSimbolTaktis;
      edtTacticalSearch.BringToFront;
    end;
    1: {Tipe}
    begin
      AddSearchTacticalSymbolItems;
      cbbSearchTipe.ItemIndex := 0;
      cbbSearchTipe.BringToFront;
    end;
    2: {Kategori}
    begin
      AddSearchTacticalSymbolItems;
      cbbSearchTipe.ItemIndex := 0;
      cbbSearchTipe.BringToFront;
    end;

  end;
end;

procedure TfrmDisplayArea.UpdateSimbolTaktis;
var
  i : Integer;
  tacticalSymbolTemp : TTactical_Symbol;
  li : TListItem;
begin
  lvTacticalSymbol.Items.Clear;

  if flagTable = true then
     dmINWO.GetSearchTacticalSymbol(ItemSearchIndex, SearchName, FTacticalSymbolList)
  else
     dmINWO.GetAllTacticalSymbol(FTacticalSymbolList);

  for i := 0 to FTacticalSymbolList.Count -1 do
  begin
     tacticalSymbolTemp := FTacticalSymbolList.Items[i];

     li := lvTacticalSymbol.Items.Add;
     li.Caption := IntToStr(i+1);
     li.SubItems.Add(tacticalSymbolTemp.FData.Keterangan);
     li.SubItems.Add(IntToStr(tacticalSymbolTemp.FData.Tipe));
     li.SubItems.Add(IntToStr(tacticalSymbolTemp.FData.Kategori));
     li.SubItems.Add(tacticalSymbolTemp.FData.Path_Directori);

     li.Data := tacticalSymbolTemp;
  end;

end;

procedure TfrmDisplayArea.btnAddTacticalSymbolClick(Sender: TObject);
begin
  if not Assigned(frmSimbolTaktis) then
     frmSimbolTaktis := TfrmSimbolTaktis.Create(Self);

  try
    with frmSimbolTaktis do
    begin
      SelectedTacticalSymbol := TTactical_Symbol.Create;
      Show;
    end;
  finally
  end;
end;

procedure TfrmDisplayArea.lvTacticalSymbolleSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);
var
  imagepath :  string;
  serverDirTemp : String;
  localFileTemp : String;

begin
  FSelectedTacticalSymbol := nil;
  imgPreview.Picture := nil;
  lblNamaGambar.Caption := 'Nama Gambar: ';
  lblKeterangan.Caption := 'Keterangan: ';
  lblTipe.Caption       := 'Tipe: ';
  lblKategori.Caption   := 'Kategori: ';

  if Selected then
  begin
    if (Item = nil) or (Item.Data = nil) then
      Exit;

    FSelectedTacticalSymbol := TTactical_Symbol(lvTacticalSymbol.Selected.Data);

    imagepath := vGameDataSetting.FileSimbolTaktis + '\' + IntToStr(FSelectedTacticalSymbol.FData.Id_Tactical_Symbol) + '.png';

    if FileExists(imagepath) then
    begin
      imgPreview.Picture.LoadFromFile(imagepath);
      pnlRightTactical.Visible := True;
    end
    else
    begin
      ShowMessage('File gambar tidak ditemukan' + imagepath);
    end;

    lblNamaGambar.Caption := 'Nama Gambar: ' + IntToStr(FSelectedTacticalSymbol.FData.Id_Tactical_Symbol) + '.png';
    lblKeterangan.Caption := 'Keterangan: ' + Item.SubItems[0];
    lblTipe.Caption       := 'Tipe: ' + Item.SubItems[1];
    lblKategori.Caption   := 'Kategori: ' + Item.SubItems[2];

    FSelectedTacticalSymbol := Item.Data;
  end;
end;

procedure TfrmDisplayArea.btnEditTacticalSymbolClick(Sender: TObject);
begin
   if lvTacticalSymbol.ItemIndex <> -1 then
   begin
      if not Assigned(frmSimbolTaktis) then
        frmSimbolTaktis := TfrmSimbolTaktis.Create(Self);

      try
        with frmSimbolTaktis do
        begin
          SelectedTacticalSymbol := FSelectedTacticalSymbol;
          Show;
        end;
      finally
      end;
   end;
end;

procedure TfrmDisplayArea.btnDeleteTacticalSymbolClick(Sender: TObject);
var
  warning: Integer;
  serverDirTemp : String;
  serverDirTempBlue : String;
  serverDirTempRed : String;
begin

  if lvTacticalSymbol.ItemIndex < 0  then
    Exit;

  warning := MessageDlg('Are you sure delete this item?', mtConfirmation, mbOKCancel, 0);

  if warning = mrOK then
  begin
    if Assigned(FSelectedTacticalSymbol) then
    begin
      serverDirTemp     := vGameDataSetting.FileSimbolTaktis + '\' + IntToStr(FSelectedTacticalSymbol.FData.Id_Tactical_Symbol) + '.png';
      serverDirTempBlue := vGameDataSetting.FileSimbolTaktis + '\' + IntToStr(FSelectedTacticalSymbol.FData.Id_Tactical_Symbol) + '_Blue.png';
      serverDirTempRed  := vGameDataSetting.FileSimbolTaktis + '\' + IntToStr(FSelectedTacticalSymbol.FData.Id_Tactical_Symbol) + '_Red.png';

      with FSelectedTacticalSymbol.FData do
      begin
        if dmINWO.DeleteTacticalSymbol(Id_Tactical_Symbol)then
           ShowMessage('Data has been deleted');
      end;
    end;

    DeleteFile(serverDirTemp);
    DeleteFile(serverDirTempBlue);
    DeleteFile(serverDirTempRed);
    FSelectedTacticalSymbol := nil;

    UpdateSimbolTaktis;
  end;
end;

procedure TfrmDisplayArea.edtSearchKeyPressTactical(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if (edtTacticalSearch.Text <> '') and (cbbFilterSearch.ItemIndex > 0) then
    begin
      ItemSearchIndex := cbbFilterSearch.ItemIndex;
      SearchName := edtTacticalSearch.Text;
      flagTable := true;
      UpdateSimbolTaktis;
    end
    else if edtTacticalSearch.Text = '' then
    begin
      flagTable := false;
      UpdateSimbolTaktis;
    end;
  end;
end;

procedure TfrmDisplayArea.btnUnduhClick(Sender: TObject);
var
  localDirTemp   : String;
  serverDirTemp  : String;
  localFileTemp  : String;

  localDirTempBlue  : String;
  serverDirTempBlue : String;
  localFileTempBlue : String;

  localDirTempRed  : String;
  serverDirTempRed : String;
  localFileTempRed : String;
begin
  if Assigned(FSelectedTacticalSymbol) then
  begin
    SelectDirectory('Select a directory', vGameDataSetting.LocalDirectory, localDirTemp);

    serverDirTemp := vGameDataSetting.FileSimbolTaktis + '\' + IntToStr(FSelectedTacticalSymbol.FData.Id_Tactical_Symbol) + '.png';
    localFileTemp := localDirTemp + '\' + FSelectedTacticalSymbol.FData.Keterangan + '.png';

    serverDirTempBlue := vGameDataSetting.FileSimbolTaktis + '\' + IntToStr(FSelectedTacticalSymbol.FData.Id_Tactical_Symbol) + '_Blue.png';
    localFileTempBlue := localDirTemp + '\' + FSelectedTacticalSymbol.FData.Keterangan + '_Blue.png';

    serverDirTempRed := vGameDataSetting.FileSimbolTaktis + '\' + IntToStr(FSelectedTacticalSymbol.FData.Id_Tactical_Symbol) + '_Red.png';
    localFileTempRed := localDirTemp + '\' + FSelectedTacticalSymbol.FData.Keterangan + '_Red.png';

    CopyFile(PWideChar(serverDirTemp), PWideChar(localFileTemp), False);
    CopyFile(PWideChar(serverDirTempBlue), PWideChar(localFileTempBlue), False);
    CopyFile(PWideChar(serverDirTempRed), PWideChar(localFileTempRed), False);
  end;
end;

{$ENDREGION}

{$REGION ' Pengguna Procedure '}

procedure TfrmDisplayArea.PenggunaClick(Sender: TObject);
begin
  pnlPenggunaManajemenShow;
end;

procedure TfrmDisplayArea.pnlPenggunaManajemenShow;
begin
  pnlMenejemenPengguna.BringToFront;
  UpdateDataPengguna
end;

procedure TfrmDisplayArea.UpdateDataPengguna;
var
  i : Integer;
  roleTemp : TRole;
  subRoleTemp : TSubRole;
  userRoleTemp : TUserRole;
  li : TListItem;

begin
  lvUserRole.Items.Clear;

  if flagTable = true then
    dmINWO.GetSearchUserRole(ItemSearchIndex, SearchName, FUserRoleList)
  else
    dmINWO.GetAllUserRole(FUserRoleList);

  for i := 0 to FUserRoleList.Count - 1 do
  begin
    userRoleTemp := FUserRoleList.Items[i];
    li := lvUserRole.Items.Add;
    li.Caption := IntToStr(i+1);
    li.SubItems.Add(userRoleTemp.FData.UserRoleAcronim);
    li.SubItems.Add(userRoleTemp.FData.UserRoleIdentifier);

    subRoleTemp := SimManager.SimSubRole.getSubRoleByID(userRoleTemp.FData.SubRoleIndex);
    if Assigned(subRoleTemp) then
      li.SubItems.Add(subRoleTemp.FData.SubRoleAcronim)
    else
      li.SubItems.Add('');

    roleTemp := SimManager.SimRole.getRoleByID(userRoleTemp.FData.RoleIndex);
    if Assigned(roleTemp) then
      li.SubItems.Add(roleTemp.FData.RoleAcronim)
    else
      li.SubItems.Add('');

    li.SubItems.Add(userRoleTemp.FData.Username);
    li.SubItems.Add(userRoleTemp.FData.Password);

    li.Data := userRoleTemp;
  end;
end;

procedure TfrmDisplayArea.AddSearchTypeItems ;
begin
   if cbbxFilterSearch.ItemIndex = 2 then
  begin
    cbbSearchType.Items.Clear;
    cbbSearchType.Items.Add('INWO');
    cbbSearchType.Items.Add('NTWO');
    cbbSearchType.Items.Add('ATWO');
    cbbSearchType.Items.Add('LFWO');
    cbbSearchType.Items.Add('ALWO');
    cbbSearchType.Items.Add('CDWO');
    cbbSearchType.Items.Add('SUWO');
  end
  else if cbbxFilterSearch.ItemIndex = 3 then
  begin
    cbbSearchType.Items.Clear;
    cbbSearchType.Items.Add('KPL');
    cbbSearchType.Items.Add('STAFLAT');
    cbbSearchType.Items.Add('WASDAL');
    cbbSearchType.Items.Add('KOGAB');
    cbbSearchType.Items.Add('KOGASGABLA');
    cbbSearchType.Items.Add('KOGASGABFIB');
    cbbSearchType.Items.Add('PASRAT');
    cbbSearchType.Items.Add('KOGASRATMIN');
    cbbSearchType.Items.Add('KOGASHANTAI');
    cbbSearchType.Items.Add('SATGASDUK');
  end;
end;


procedure TfrmDisplayArea.btnAddClick(Sender: TObject);
begin
  if not Assigned(frmSummaryUserRole) then
    frmSummaryUserRole := TfrmSummaryUserRole.Create(self) ;

  try
    with frmSummaryUserRole do
    begin
      SelectedUserRole := TUserRole.Create;
      Show;
      SelectedUserRole.Free;
    end;
  finally
  end;
end;

procedure TfrmDisplayArea.btnEditClick(Sender: TObject);
begin
 if lvUserRole.ItemIndex <> -1 then
  begin
    if not Assigned(frmSummaryUserRole) then
       frmSummaryUserRole := TfrmSummaryUserRole.Create(Self);

    try
      with frmSummaryUserRole do
      begin
        SelectedUserRole := FSelectedPengguna;
        Show;
      end;
    finally
    end;
  end;
end;

procedure TfrmDisplayArea.btnDeleteClick(Sender: TObject);
var
  warning : Integer;
begin
  if lvUserRole.ItemIndex <> -1 then
  begin
    warning := MessageDlg('Are you sure to delete this item?', mtConfirmation, mbOKCancel, 0);

    if warning = mrOK then
    begin
      with FSelectedPengguna.FData do
      begin
        if dmINWO.DeleteUserRole(UserRoleIndex) then
          ShowMessage('Data has been deleted');
      end;

      UpdateDataPengguna;
    end;
  end;
end;

procedure TfrmDisplayArea.lvUserRoleSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);
begin
  if Selected  then
  begin
    if (Item = nil) or (item.Data = nil) then
      Exit;

    FSelectedPengguna := TUserRole(lvUserRole.Selected.Data);
  end;
end;

procedure TfrmDisplayArea.cbbSearchTypeSelect(Sender: TObject);
var
  roleTemp : TRole;
  subRoleTemp : TSubRole;

begin
  if cbbSearchType.ItemIndex = -1 then
    Exit;

  case cbbxFilterSearch.ItemIndex of
    1:
    begin
      roleTemp := TRole(cbbSearchType.Items.Objects[cbbSearchType.ItemIndex]);

      if Assigned(roleTemp) then
      begin
        SearchName := IntToStr(roleTemp.FData.RoleIndex);
      end;
    end;
    2:
    begin
      subRoleTemp := TSubRole(cbbSearchType.Items.Objects[cbbSearchType.ItemIndex]);

      if Assigned(subRoleTemp) then
      begin
        SearchName := IntToStr(subRoleTemp.FData.SubRoleIndex);
      end;
    end;
  end;

  ItemSearchIndex := cbbxFilterSearch.ItemIndex;
  flagTable := true;
  UpdateDataPengguna;
end;

procedure TfrmDisplayArea.cbbxFilterSearchSelect(Sender: TObject);
begin
  cbbSearchType.ItemIndex := 0;

  {All}
  if cbbxFilterSearch.ItemIndex = 0 then
  begin
    edtSearch.Clear;
    flagTable := false;
    UpdateDataPengguna;
    edtSearch.BringToFront;
  end
  {Role}
  else if cbbxFilterSearch.ItemIndex = 1 then
  begin
    AddCbbRole;

    if cbbSearchType.Items.Count > 0 then
      cbbSearchType.ItemIndex := 0;

    cbbSearchType.BringToFront;
  end
  {Sub Role}
  else if cbbxFilterSearch.ItemIndex = 2 then
  begin
    AddCbbSubRole;

    if cbbSearchType.Items.Count > 0 then
      cbbSearchType.ItemIndex := 0;

    cbbSearchType.BringToFront;
  end
  {User Role}
  else if cbbxFilterSearch.ItemIndex = 3 then
  begin
    edtSearch.BringToFront;
  end;
end;

procedure TfrmDisplayArea.edtSearchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if (edtSearch.Text <> '') and (cbbxFilterSearch.ItemIndex > 0) then
    begin
      ItemSearchIndex := cbbxFilterSearch.ItemIndex;
      SearchName := edtSearch.Text;
      flagTable := true;
      UpdateDataPengguna;
    end
    else if edtSearch.Text = '' then
    begin
      flagTable := false;
      UpdateDataPengguna;
    end;
  end;
end;

{$ENDREGION}

{$REGION ' Peta Procedure '}

procedure TfrmDisplayArea.PetaClick(Sender: TObject);
begin
  pnlPetaManajemenShow;
end;

procedure TfrmDisplayArea.pnlPetaManajemenShow;
begin
  pnlMenejemenPeta.BringToFront;

  UpdateGameAreaList;
end;

procedure TfrmDisplayArea.btnAddMapClick(Sender: TObject);
begin
  LoadFF_AppDBSetting('Setting.ini', dbEditSett);

  frmMapEditor := TfrmMapEditor.Create(Self);
  try
    frmMapEditor.SelectedGameArea := TGame_Area_Definition.Create;
    frmMapEditor.SelectedGameArea.FData.Detail_Map := 'ENC';

    if frmMapEditor.ShowModal = mrOk then
    begin
      // Opsi jika tombol OK mengembalikan mrOk
    end;

    FUpdateList := frmMapEditor.AfterClose;
    frmMapEditor.SelectedGameArea.Free;
  finally
    FreeAndNil(frmMapEditor);
  end;

  if FUpdateList then
    UpdateGameAreaList;

end;

procedure TfrmDisplayArea.btnEditMapClick(Sender: TObject);
begin
  if lvGameArea.ItemIndex = -1 then
  begin
    ShowMessage('Select Game Area !');
    Exit;
  end;

  LoadFF_AppDBSetting('Setting.ini', dbEditSett);

  frmMapEditor := TfrmMapEditor.Create(Self);
  try
    frmMapEditor.SelectedGameArea := FSelectedGameArea;
    frmMapEditor.ShowModal;

    FUpdateList := frmMapEditor.AfterClose;
  finally
    FreeAndNil(frmMapEditor);
  end;

  if FUpdateList then
    UpdateGameAreaList;

end;

procedure TfrmDisplayArea.btnPreviewClick(Sender: TObject);
begin
  if lvGameArea.ItemIndex = -1 then
  begin
    ShowMessage('Select Game Area !');
    Exit;
  end;

  if not Assigned(frmMapPreview) then
    frmMapPreview := TfrmMapPreview.Create(Self);

  try
    with frmMapPreview do
    begin
      SelectedGameArea := FSelectedGameArea;
      Show;
    end;
  finally
  end;

end;

procedure TfrmDisplayArea.btnDeleteMapClick(Sender: TObject);
var
  warning : Integer;
  tempList : TList;
  MapDirPath : string;

begin
  if lvGameArea.ItemIndex = -1 then
  begin
    ShowMessage('Select Game Area !');
    Exit;
  end;

  warning := MessageDlg('Are you sure to delete this Game Area ?', mtConfirmation, mbOKCancel, 0);

  if warning = mrOK then
  begin
    with FSelectedGameArea.FData do
    begin
      {Pengecekan Relasi Dengan Tabel Game Environment Definition}
      tempList := TList.Create;

      MapDirPath := dbEditSett.MapGSTGame + '\' + Game_Area_Identifier;
      DeleteGameAreaDirectory(MapDirPath, MapDirPath);

      if dmINWO.DeleteGameAreaDef(Game_Area_Index) then
        ShowMessage('Data has been deleted');
    end;

    UpdateGameAreaList;
  end;
end;

procedure TfrmDisplayArea.lvGameAreaSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);
begin
  if Selected  then
  begin
    if (Item = nil) or (item.Data = nil) then
      Exit;

    FSelectedGameArea := TGame_Area_Definition(lvGameArea.Selected.Data);
  end;
end;

procedure TfrmDisplayArea.edtSearchMapKeyPress(Sender: TObject; var Key: Char);
var
  i : Integer;
  gameArea : TGame_Area_Definition;
begin
  if Key = #13 then
  begin
    UpdateGameAreaList
  end;
end;

procedure TfrmDisplayArea.UpdateGameAreaList;
var
  i : Integer;
  gameAreaTemp : TGame_Area_Definition;
  li : TListItem;

begin
  lvGameArea.Items.Clear;

  if edtSearchMap.Text <> '' then
  begin
    dmINWO.GetFilterGameAreaDef(FGameAreaList, edtSearchMap.Text)
  end
  else if edtSearch.Text = '' then
  begin
    dmINWO.GetAllGameAreaDef(FGameAreaList);
  end;

  for i := 0 to FGameAreaList.Count - 1 do
  begin
    gameAreaTemp := FGameAreaList.Items[i];
    li := lvGameArea.Items.Add;
    li.Caption := IntToStr(i+1);
    li.SubItems.Add(gameAreaTemp.FData.Game_Area_Identifier);
    li.Data := gameAreaTemp;
  end;

end;

procedure TfrmDisplayArea.UpdatelvCommunicationAddres;
var
  i : Integer;
  userTemp : TUserRole;
//  consoleInfoTemp : TConsoleInfo;
  li : TListItem;
  consoleTemp : string;

begin
  lvCommunicatonAdrres.Items.Clear;

  for i := 0 to SimManager.SimUserRole.UserList.Count-1 do
  begin

    userTemp := SimManager.SimUserRole.UserList[i];

    if Assigned(userTemp) then
    begin
      if userTemp.isInUse then
      begin
        li := lvCommunicatonAdrres.Items.Add;
        li.Caption := userTemp.FData.UserRoleIdentifier;

        consoleTemp := SimManager.SimConsole.GetConsoleName(userTemp.ConsoleIP);

        li.SubItems.Add(consoleTemp);

        li.Data := userTemp;
      end;
    end;
  end;
end;

procedure TfrmDisplayArea.DeleteGameAreaDirectory(const aPathName,aFileName: string);
var
  F : TSearchRec;
begin
  if FindFirst(aFileName + '*.*', faAnyFile, F) = 0 then
  begin
    try
      repeat
        if (F.Attr and faDirectory <> 0) then
        begin
          if (F.Name <> '.') and (F.Name <> '..') then
            DeleteGameAreaDirectory(aPathName, aFileName + '\' + F.Name);
        end
        else
          DeleteFile(aPathName + '\' + F.Name);
      until FindNext(F) <> 0;
    finally
      FindClose(F);
    end;

    RemoveDir(aPathName);
  end;
end;

{$ENDREGION}

{$REGION ' Referensi Procedure '}

procedure TfrmDisplayArea.ReferensiClick(Sender: TObject);
begin
  pnlReferensiShow;
end;

procedure TfrmDisplayArea.pnlReferensiShow;
begin
  pnlMenejemenReferensi.BringToFront;

  UpdateDataReferensi
end;

procedure TfrmDisplayArea.btnDownloadReferensiClick(Sender: TObject);
var
  localDirTemp : String;
  serverDirTemp : String;
  localFileTemp : String;

begin
  if Assigned(FSelectedFileReferensi) then
  begin
    SelectDirectory('Select a directory', vGameDataSetting.LocalDirectory, localDirTemp);

    serverDirTemp :=  vGameDataSetting.FileReferensi + '\' + IntToStr(FSelectedFileReferensi.FData.ID_File) +
                      FSelectedFileReferensi.FData.Tipe_File;

    localFileTemp := localDirTemp + '\' + FSelectedFileReferensi.FData.Encripted_File_Name + FSelectedFileReferensi.FData.Tipe_File;

    CopyFile(PWideChar(serverDirTemp), PWideChar(localFileTemp), False);
  end;
end;

procedure TfrmDisplayArea.btnUploadReferensiClick(Sender: TObject);
begin
  if not Assigned(frmReferensi) then
    frmReferensi := TfrmReferensi.Create(Self);

  try
    with frmReferensi do
    begin
      SelectedReferensi := TFile_Data.Create;
      Show;
    end;
  finally
  end;

  UpdateDataReferensi;
end;

procedure TfrmDisplayArea.btnRemoveReferensiClick(Sender: TObject);
var
  warning : Integer;
  serverDirTemp : String;

begin
  warning := MessageDlg('Are you sure to delete this item?', mtConfirmation, mbOKCancel, 0);

  if warning = mrOK then
  begin
    if Assigned(FSelectedFileReferensi) then
    begin
    serverDirTemp :=  vGameDataSetting.FileReferensi + '\' + IntToStr(FSelectedFileReferensi.FData.ID_File) +
                      FSelectedFileReferensi.FData.Tipe_File;

      with FSelectedFileReferensi.FData do
      begin
        if dmINWO.DeleteReferensi(ID_File) then
          ShowMessage('Data has been deleted');
      end;

      DeleteFile(serverDirTemp);
      FSelectedFileReferensi := nil;
    end;

    UpdateDataReferensi;
  end;
end;

procedure TfrmDisplayArea.lvReferensiSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);
var
  docxpath :  string;
  serverDirTemp : String;
  localFileTemp : String;
begin
  FSelectedFileReferensi := nil;

  if Selected then
  begin
    if (Item = nil) or (item.Data = nil) then
      Exit;

    FSelectedFileReferensi := TFile_Data(lvReferensi.Selected.Data);
    docxpath := FSelectedFileReferensi.FData.Directory_Path + '\' + IntToStr(FSelectedFileReferensi.FData.ID_File);

    FSelectedFileReferensi := Item.Data;
  end;
end;

procedure TfrmDisplayArea.UpdateDataReferensi;
var
  i : Integer;
  fileDataTemp : TFile_Data;
  li : TListItem;

begin
  lvReferensi.Items.Clear;

   if flagTable = true then
      dmINWO.GetSearchReferensi(ItemSearchIndex, SearchName, FFileReferensiList)
   else
      dmINWO.GetAllReferensi(FFileReferensiList);

  for i := 0 to FFileReferensiList.Count - 1 do
  begin
    fileDataTemp := FFileReferensiList.Items[i];

    if not vGameDataSetting.FormController then
    begin
      if fileDataTemp.FData.Role <> vGameDataSetting.Role then
        Continue;
    end;

    li := lvReferensi.Items.Add;
    li.SubItems.Add(fileDataTemp.FData.Nama_File);
    li.StateIndex := Integer(SetFileExtentionToEnum(fileDataTemp.FData.Tipe_File));
    li.SubItems.Add(fileDataTemp.FData.Kategori);

    case fileDataTemp.FData.Role of
      0 : li.SubItems.Add('INWO');
      1 : li.SubItems.Add('ATWO');
      2 : li.SubItems.Add('NTWO');
      3 : li.SubItems.Add('ALWO');
      4 : li.SubItems.Add('CDWO');
      5 : li.SubItems.Add('LFWO');
      6 : li.SubItems.Add('SUWO');
    end;

    li.SubItems.Add(fileDataTemp.FData.Modified_Date);

    li.Data := fileDataTemp;
  end;
end;

procedure TfrmDisplayArea.cbbSearchReferensiSelect(Sender: TObject);
begin
  {All}
  if cbbKategoriReferensi.ItemIndex = 0 then
  begin
    edtSearchReferensi.Clear;
    edtSearchReferensi.Visible := False;
    flagTable := False;
    UpdateDataReferensi;
  end
  {Nama Dokumen}
  else if cbbKategoriReferensi.ItemIndex = 1 then
  begin
    edtSearchReferensi.Visible := True;
    edtSearchReferensi.Text;
  end
  {Kategori}
  else if cbbKategoriReferensi.ItemIndex = 2 then
  begin
    edtSearchReferensi.Visible := True;
    edtSearchReferensi.Text;
  end
  {Role}
  else if cbbKategoriReferensi.ItemIndex = 3 then
  begin
    edtSearchReferensi.Visible := True;
    edtSearchReferensi.Text;
  end
end;

procedure TfrmDisplayArea.edtSearchKeyPressReferensi(Sender: TObject; var Key: Char);
var
  i : Integer;
  searchReferensi : TFile_Data;
begin
  if Key = #13 then
  begin
    if (edtSearchReferensi.Text <> '') and (cbbKategoriReferensi.ItemIndex > 0) then
    begin
      ItemSearchIndex := cbbKategoriReferensi.ItemIndex;
      SearchName := edtSearchReferensi.Text;
      flagTable := true;

      if cbbKategoriReferensi.ItemIndex = 3 then
      begin
        if edtSearchReferensi.Text = 'INWO' then
          SearchName := '0'
        else if edtSearchReferensi.Text = 'ATWO' then
          SearchName := '1'
        else if edtSearchReferensi.Text = 'NTWO' then
          SearchName := '2'
        else if edtSearchReferensi.Text = 'ALWO' then
          SearchName := '3'
        else if edtSearchReferensi.Text = 'CDWO' then
          SearchName := '4'
        else if edtSearchReferensi.Text = 'LFWO' then
          SearchName := '5'
        else if edtSearchReferensi.Text = 'SUWO' then
          SearchName := '6'
        else
          Exit
      end;

      UpdateDataReferensi;
    end
    else if edtSearchReferensi.Text = '' then
    begin
      flagTable := false;
      UpdateDataReferensi;
    end;
  end;
end;

{$ENDREGION}

{$REGION ' Office Editor Procedure '}

procedure TfrmDisplayArea.OfficeEditorClick(Sender: TObject);
begin
  if pnlRight.Width = 130 then
  begin
    pnlRight.Width := 0;
  end
  else
  begin
    pnlRight.Width := 130;
    pnlMainOfficeEditor.BringToFront;
  end;
end;

procedure TfrmDisplayArea.IconLoad;
begin
  if iconName = 'imgMsWord' then
  begin
    imgMsWord.Picture.LoadFromFile(filePath + iconName + imgChoice);
  end
  else if iconName = 'imgMsExcel' then
  begin
    imgMsExcel.Picture.LoadFromFile(filePath + iconName + imgChoice);
  end
  else if iconName = 'imgMsPowerPoint' then
  begin
    imgMsPowerPoint.Picture.LoadFromFile(filePath + iconName + imgChoice);
  end
  else if iconName = 'imgMsPaint' then
  begin
    imgMsPaint.Picture.LoadFromFile(filePath + iconName + imgChoice);
  end
  else if iconName = 'imgChrome' then
  begin
    imgChrome.Picture.LoadFromFile(filePath + iconName + imgChoice);
  end
end;

procedure TfrmDisplayArea.IconMenuMouseEnter(Sender: TObject);
begin
  iconName := TImage(sender).Name;
  filePath := 'data\Image DBEditor\Interface\Background\';
  imgChoice := '_Select.png';

  IconLoad;
end;

procedure TfrmDisplayArea.IconMenuMouseLeave(Sender: TObject);
begin
  iconName := TImage(sender).Name;
  filePath := 'data\Image DBEditor\Interface\Background\';
  imgChoice := '.png';

  IconLoad;
end;

procedure TfrmDisplayArea.imgMsExcelClick(Sender: TObject);
begin
  try
    ShellExecute(Handle, 'open', PWideChar('EXCEL'), nil, nil, SW_SHOW) ;
  except
    Exception.Create('Error');
  end;
end;

procedure TfrmDisplayArea.imgMsPaintClick(Sender: TObject);
begin
  try
    ShellExecute(Handle, 'open', PWideChar('mspaint'), nil, nil, SW_SHOW) ;
  except
    Exception.Create('Error');
  end;
end;

procedure TfrmDisplayArea.imgMsPowerPointClick(Sender: TObject);
begin
  try
    ShellExecute(Handle, 'open', PWideChar('POWERPNT'), nil, nil, SW_SHOW) ;
  except
    Exception.Create('Error');
  end;
end;

procedure TfrmDisplayArea.imgMsWordClick(Sender: TObject);
begin
  try
    ShellExecute(Handle, 'open', PWideChar('WINWORD'), nil, nil, SW_SHOW) ;
  except
    Exception.Create('Error');
  end;
end;

procedure TfrmDisplayArea.imgRefreshClick(Sender: TObject);
begin
  UpdatelvCommunicationAddres;
end;

procedure TfrmDisplayArea.SituationBoardControllerClick(Sender: TObject);
begin
  {$REGION ' Session Server '}
  if not GetApp('RemoteController.exe') then
  begin
    try
      ShellExecute(Handle, 'open', PWideChar('RemoteController'), nil, nil, SW_SHOW) ;
    except
      Exception.Create('Error');
    end;
  end
  else
    ShowMessage('Can not Run, double load RemoteController');
  {$ENDREGION}
end;

procedure TfrmDisplayArea.imgChromeClick(Sender: TObject);
begin
  try
    ShellExecute(Handle, 'open', PWideChar('chrome'), nil, nil, SW_SHOW) ;
  except
    Exception.Create('Error');
  end;
end;

{$ENDREGION}

{$REGION ' Situation Board Procedure '}

procedure TfrmDisplayArea.SituationBoardClick(Sender: TObject);
begin
  frmSituationBoard.lblUserRole.Caption := '   User Role : ' + simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleAcronim;
  frmSituationBoard.lblTabSelect.Caption := ' --- ';
  frmSituationBoard.Show;
//  frmSituationBoard := TfrmSituationBoard.Create(Self);
//  try
//    with frmSituationBoard do
//    begin
//      Show;
//    end;
//
//  finally
//    frmSituationBoard.Free;
//  end;
end;

{$ENDREGION}

{$REGION ' Obrolan Procedure '}

procedure TfrmDisplayArea.ObrolanClick(Sender: TObject);
begin
  if pnlRight.Width > 0 then
  begin
    btnCloseChatClick(Sender)
  end
  else
  begin
    pnlRight.Width := 430;
    pnlMainChatting.BringToFront;
    lstUserChat.BringToFront;
    ChatPage := 0;
    pnlChatBawah.Visible := False;
    pnlFilter.Visible := False;
    chkSelectAll.Visible := False;
    lblNamaChat.Caption := 'CHAT';
    ChatOpen := True;
    imgNotifikasi.Visible := False;
    UpdateClientChatting;
  end;
end;

procedure TfrmDisplayArea.btnCloseChatClick(Sender: TObject);
begin
  pnlRight.Width := 0;
  lstUserChat.BringToFront;
  lblNamaChat.Caption := 'CHAT';
  ChatPage := 0;
  ChatOpen := False;
  mmoChat.Clear;
  edtChatBox.Clear;
  pnlChatBawah.Visible := False;
  pnlFilter.Visible := False;
  chkSelectAll.Checked := False;
end;

procedure TfrmDisplayArea.btnMessageChatClick(Sender: TObject);
begin
//  mmoChat.BringToFront;
end;

procedure TfrmDisplayArea.btnUserChatClick(Sender: TObject);
begin
  ChatPage := 0;
  edtChatBox.Clear;
  pnlChatBawah.Visible := False;
  mmoChat.Clear;
  lblNamaChat.Caption := 'CHAT';
  pnlFilter.Visible := False;
  lstUserChat.BringToFront;
  UpdateClientChatting;
  chkSelectAll.Checked := False;
end;

procedure TfrmDisplayArea.btnBroadcastClick(Sender: TObject);
var
  i : Integer;
  userRoleTemp : TUserRole;
begin
  if Sender <> nil then   // hanya saat tombol broadcast ditekan
  begin
    cbbFilterUserRole.ItemIndex := 0;
    cbbFilterSubRole.ItemIndex := 0;
  end;

  IsiFilter;
  pnlFilter.Visible := True;
  ChatPage := 2;
  mmoChat.Clear;
  edtChatBox.Clear;
  lblNamaChat.Caption := 'BROADCAST';
  pnlChatBawah.Visible := False;

  clbBroadcast.Items.Clear;
  for i := 0 to simMgrClient.SimUserRole.UserList.Count - 1 do
  begin
    userRoleTemp := simMgrClient.SimUserRole.UserList[i];
    if Assigned(userRoleTemp) and userRoleTemp.isInUse and
       (userRoleTemp.FData.UserRoleIndex <> simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) and
       LolosFilter(userRoleTemp) then
    begin
      clbBroadcast.Items.AddObject(userRoleTemp.FData.UserRoleAcronim + ' - ' +
        userRoleTemp.FSubRoleData.SubRoleIdentifier, userRoleTemp);
    end;
  end;

  // buat testing
  // {$REGION 'Testing chat diri sendiri'}
  //    clbBroadcast.Items.AddObject('[SELF TEST] ' + simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleAcronim, simMgrClient.MyConsoleData.UserRoleData);
  // {$ENDREGION}

  clbBroadcast.BringToFront;
  UpdateClientChatting;
  chkSelectAll.Visible := True;
  clbBroadcastClickCheck(nil);
end;

procedure TfrmDisplayArea.clbBroadcastClickCheck(Sender: TObject);
var
  i, jumlah : Integer;
begin
  jumlah := 0;
  for i := 0 to clbBroadcast.Items.Count - 1 do
    if clbBroadcast.Checked[i] then
      Inc(jumlah);

  if not pnlChatBawah.Visible then
    pnlChatBawah.Top := pnlChatBawah.Parent.ClientHeight;  // paksa paling bawah

  pnlChatBawah.Visible := jumlah > 0;

  // OnClick dimatikan sementara agar tidak mencentang ulang semua item
  chkSelectAll.OnClick := nil;
  chkSelectAll.Checked := (jumlah > 0) and (jumlah = clbBroadcast.Items.Count);
  chkSelectAll.OnClick := chkSelectAllClick;
end;

procedure TfrmDisplayArea.chkSelectAllClick(Sender: TObject);
var
  i : Integer;
begin
  for i := 0 to clbBroadcast.Items.Count - 1 do
    clbBroadcast.Checked[i] := chkSelectAll.Checked;

  clbBroadcastClickCheck(nil);  // supaya pnlBottomChat ikut diperbarui
end;

procedure TfrmDisplayArea.lstUserChatDblClick(Sender: TObject);
var
  i : Integer;
  chatTemp : Tchatting;
  flagTemp : Boolean;
  lst : TCustomListBox;
begin
  lst := TCustomListBox(Sender);
  if lst.ItemIndex = -1 then
    Exit;

  ChatPage := 1;
  FSelectedUserChat := TUserRole(lst.Items.Objects[lst.ItemIndex]);
  chkSelectAll.Visible := False;
  mmoChat.BringToFront;
  lblNamaChat.Caption := FSelectedUserChat.FData.UserRoleIdentifier + ' - ' + FSelectedUserChat.FSubRoleData.SubRoleIdentifier;
  pnlFilter.Visible := False;
  edtChatBox.Clear;
  if not pnlChatBawah.Visible then
  begin
    pnlChatBawah.Top := pnlChatBawah.Parent.ClientHeight;
    pnlChatBawah.Visible := True;
  end;

  UpdateClientHistoryChat(FSelectedUserChat.FData.UserRoleIndex, simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex);

  flagTemp := False;
  for i := 0 to SimManager.SimChatting.ChattingList.Count - 1  do
  begin
    chatTemp := SimManager.SimChatting.ChattingList.Items[i];

    if (chatTemp.IdUserRoleSending = FSelectedUserChat.FData.UserRoleIndex) and
       (chatTemp.IdUserRoleReceive = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) and
       (chatTemp.ChatStatus <> 2) then
    begin
      flagTemp := True;
    end;
  end;

  if flagTemp then
    simMgrClient.SendChatRead(FSelectedUserChat.FData.UserRoleIndex);
end;

procedure TfrmDisplayArea.UpdateClientHistoryChat(IdSender, IdReceiver: Integer);
var
  tempList : TList;
  i : Integer;
  chattingTemp : TChatting;
  userRoleTemp : TUserRole;
  namaRole : string;
begin

  tempList := TList.Create;
  try
  if ((Assigned(FSelectedUserChat)) and ((IdSender = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) and
     (IdReceiver = FSelectedUserChat.FData.UserRoleIndex))) or ((Assigned(FSelectedUserChat)) and ((IdReceiver = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) and
     (IdSender = FSelectedUserChat.FData.UserRoleIndex)))then
  begin

    SimManager.SimChatting.GetChattingBySending(IdReceiver, IdSender, tempList);

    mmoChat.Clear;
    for i := 0 to tempList.Count - 1 do
    begin
      chattingTemp := tempList.Items[i];

      {Ngeprint chatting yg kamu kirim}
      if chattingTemp.IdUserRoleSending = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex then
      begin
        mmoChat.Font.Color := clBlack;

        if chattingTemp.ChatStatus = 0 then
          mmoChat.Lines.Add('You : ---> Send ')
        else
          mmoChat.Lines.Add('You : ---> Read ');

        mmoChat.Lines.Add(chattingTemp.ChatMessage);
        mmoChat.Lines.Add('');
      end;

      {Ngeprint chatting yg ngirim}
      if (chattingTemp.IdUserRoleSending = FSelectedUserChat.FData.UserRoleIndex) then
      begin
        mmoChat.Font.Color := clBlue;

        mmoChat.Lines.Add(FSelectedUserChat.FData.UserRoleAcronim + ' - ' + FSelectedUserChat.FSubRoleData.SubRoleIdentifier + ' : ' );
        mmoChat.Lines.Add(chattingTemp.ChatMessage);
        mmoChat.Lines.Add('');
      end;
    end;
  end;
  finally
    tempList.Free;
  end;
end;

procedure TfrmDisplayArea.UpdateClientHistoryTelegram(IdSender, IdReceiver: Integer);
var
  tempList : TList;
  i : Integer;
  TelegramTemp : TTelegram;
  userRoleTemp : TUserRole;
  namaRole : string;
begin

//  TelegramTemp := TList.Create;
//  try
//  if ((Assigned(FSelectedUserChat)) and ((IdSender = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) and
//     (IdReceiver = FSelectedUserChat.FData.UserRoleIndex))) or ((Assigned(FSelectedUserChat)) and ((IdReceiver = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) and
//     (IdSender = FSelectedUserChat.FData.UserRoleIndex)))then
//  begin
//
//    SimManager.SimChatting.GetChattingBySending(IdReceiver, IdSender, TelegramTemp);

//    mmoChat.Clear;
//    for i := 0 to TelegramTemp.Count - 1 do
//    begin
//      TelegramTemp := TelegramTemp.Items[i];
//
//      {Ngeprint chatting yg kamu kirim}
//      if TelegramTemp.IdUserRoleSendingTelegram = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex then
//      begin
//        mmoChat.Font.Color := clBlack;
//
//        if TelegramTemp.TelegramStatus = 0 then
//          mmoChat.Lines.Add('You : ---> Send ')
//        else
//          mmoChat.Lines.Add('You : ---> Read ');
//
//        mmoChat.Lines.Add(TelegramTemp.TelegramMessage);
//        mmoChat.Lines.Add('');
//      end;
//
//      {Ngeprint chatting yg ngirim}
//      if (TelegramTemp.IdUserRoleSendingTelegram = FSelectedUserChat.FData.UserRoleIndex) then
//      begin
//        mmoChat.Font.Color := clBlue;
//
//        mmoChat.Lines.Add(FSelectedUserChat.FData.UserRoleAcronim + ' - ' + FSelectedUserChat.FSubRoleData.SubRoleIdentifier + ' : ' );
//        mmoChat.Lines.Add(TelegramTemp.TelegramMessage);
//        mmoChat.Lines.Add('');
//      end;
//    end;
//  end;
//  finally
//    TelegramTemp.Free;
//  end;
end;

procedure TfrmDisplayArea.UpdateClientTelegram;
begin
  ShowMessage( 'Berhasil' );
end;

procedure TfrmDisplayArea.btnSendChatClick(Sender: TObject);
var
  rec : TRecTCPChatting;
  i : Integer;
begin
  if Trim(edtChatBox.Text) = '' then
    Exit;

  rec.OrderID := 0;
  rec.SenderUserRoleId := simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex;
  FillChar(rec.ChatMessage, SizeOf(rec.ChatMessage), 0);
  rec.ChatMessage := edtChatBox.Text;
  rec.ChatStatus := 0; {centang1}

  if ChatPage = 2 then
  begin
    // broadcast: kirim ke semua yang dicentang
    for i := 0 to clbBroadcast.Items.Count - 1 do
    begin
      if clbBroadcast.Checked[i] then
      begin
        rec.ReceiverUserRoleId := TUserRole(clbBroadcast.Items.Objects[i]).FData.UserRoleIndex;
        simMgrClient.netSend_CmdSendMessage(rec);
        clbBroadcast.Checked[i] := False;
      end;
    end;

    clbBroadcastClickCheck(nil);  // reset Select All dan sembunyikan pnlChatBawah
  end
  else
  begin
    // chat satu user (seperti kode asli)
    rec.ReceiverUserRoleId := FSelectedUserChat.FData.UserRoleIndex;
    simMgrClient.netSend_CmdSendMessage(rec);
  end;

  edtChatBox.Clear;
end;

procedure TfrmDisplayArea.UpdateClientChatting;
var
  i, j : Integer;
  userRoleTemp : TUserRole;
  chatTemp : Tchatting;
  sumTemp : Integer;
  idx : Integer;
begin
  IsiFilter;
  lstUserChat.Items.Clear;

  for i := 0 to simMgrClient.SimUserRole.UserList.Count - 1 do
  begin
    userRoleTemp := simMgrClient.SimUserRole.UserList[i];
    if Assigned(userRoleTemp) then
    begin
      if (userRoleTemp.isInUse) and
         (userRoleTemp.FData.UserRoleIndex <> simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) and
         LolosFilter(userRoleTemp) then
      begin
        sumTemp := 0;
        for j := 0 to SimManager.SimChatting.ChattingList.Count - 1  do
        begin
          chatTemp := SimManager.SimChatting.ChattingList.Items[j];

          if (chatTemp.IdUserRoleSending = userRoleTemp.FData.UserRoleIndex) and
             (chatTemp.IdUserRoleReceive = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) and
             (chatTemp.ChatStatus <> 2) then
          begin
            sumTemp := sumTemp + 1;
          end;
        end;

        if sumTemp > 0 then
          lstUserChat.Items.AddObject(userRoleTemp.FData.UserRoleAcronim + ' - ' + userRoleTemp.FSubRoleData.SubRoleIdentifier + '     (' + sumTemp.ToString + ' Unread)', userRoleTemp)
        else
          lstUserChat.Items.AddObject(userRoleTemp.FData.UserRoleAcronim + ' - ' + userRoleTemp.FSubRoleData.SubRoleIdentifier , userRoleTemp)
      end;
    end;
  end;

  // salin teks (beserta jumlah unread) ke list broadcast
  for i := 0 to clbBroadcast.Items.Count - 1 do
  begin
    idx := lstUserChat.Items.IndexOfObject(clbBroadcast.Items.Objects[i]);
    if idx >= 0 then
      clbBroadcast.Items[i] := lstUserChat.Items[idx];
  end;

  // buat testing
  // {$REGION 'Testing chat diri sendiri'}
  //    lstUserChat.Items.AddObject('[SELF TEST] ' + simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleAcronim, simMgrClient.MyConsoleData.UserRoleData);
  // {$ENDREGION}
end;

procedure TfrmDisplayArea.IsiFilter;
var
  i : Integer;
  u : TUserRole;
  userRole, subRole : string;
begin
  userRole := cbbFilterUserRole.Text;
  subRole := cbbFilterSubRole.Text;

  cbbFilterUserRole.Items.Text := 'All User Role';
  cbbFilterSubRole.Items.Text := 'All Sub Role';

  for i := 0 to simMgrClient.SimUserRole.UserList.Count - 1 do
  begin
    u := simMgrClient.SimUserRole.UserList[i];
    if Assigned(u) and u.isInUse and
       (u.FData.UserRoleIndex <> simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) then
    begin
      if cbbFilterUserRole.Items.IndexOf(u.FData.UserRoleAcronim) < 0 then
        cbbFilterUserRole.Items.Add(u.FData.UserRoleAcronim);
      if cbbFilterSubRole.Items.IndexOf(u.FSubRoleData.SubRoleIdentifier) < 0 then
        cbbFilterSubRole.Items.Add(u.FSubRoleData.SubRoleIdentifier);
    end;
  end;

  // kembalikan pilihan; kalau sudah tidak ada, kembali ke "Semua"
  cbbFilterUserRole.ItemIndex := cbbFilterUserRole.Items.IndexOf(userRole);
  if cbbFilterUserRole.ItemIndex < 0 then cbbFilterUserRole.ItemIndex := 0;

  cbbFilterSubRole.ItemIndex := cbbFilterSubRole.Items.IndexOf(subRole);
  if cbbFilterSubRole.ItemIndex < 0 then cbbFilterSubRole.ItemIndex := 0;
end;

function TfrmDisplayArea.LolosFilter(u: TUserRole): Boolean;
begin
  Result := (ChatPage <> 2) or
    ((cbbFilterUserRole.ItemIndex <= 0) or (cbbFilterUserRole.Text = u.FData.UserRoleAcronim)) and
    ((cbbFilterSubRole.ItemIndex <= 0) or (cbbFilterSubRole.Text = u.FSubRoleData.SubRoleIdentifier));
end;

procedure TfrmDisplayArea.cbbFilterChange(Sender: TObject);
begin
  if ChatPage = 2 then
    btnBroadcastClick(nil)
  else
    UpdateClientChatting;
end;

{$ENDREGION}

{$REGION ' Telegram Procedure '}

procedure TfrmDisplayArea.TelegramClick(Sender: TObject);
begin
  if not Assigned(frmTelegram) then
    frmTelegram := TfrmTelegram.Create(Self);

  try
    if frmTelegram.Showing then
      frmTelegram.Close
    else
      frmTelegram.Show;

    imgNotifikasiTel.Visible := False;
  finally
  end;
end;


procedure TfrmDisplayArea.ToteDisplayClick(Sender: TObject);
begin
  if not Assigned(frmToteDisplay) then
    frmToteDisplay := TfrmToteDisplay.Create(Self);

  try
    if frmToteDisplay.Showing then
      frmToteDisplay.Close
    else
      frmToteDisplay.Show;
  finally
  end;
end;

{$ENDREGION}

{$REGION ' Video Conference Procedure '}

procedure TfrmDisplayArea.VideoConferenceClick(Sender: TObject);
begin
  if not Assigned(frmFileManager) then
    frmFileManager := TfrmFileManager.Create(Self);

  try
    if frmFileManager.Showing then
      frmFileManager.Close
    else
      frmFileManager.Show;

    imgNotifikasiFil.Visible := False;
  finally
  end;
end;

{$ENDREGION}

procedure TfrmDisplayArea.SetPanelController;
begin
  {ini untuk Resource}
  pnlUserRole.Height := 35;
  pnlResources.Height := 250;

  {ini untuk Services}
  pnlVideoConference.Height := 35;
  pnlToteDisplay.Height := 35;

  if simMgrClient.MyConsoleData.Group = cgInstructor then
  begin
    pnlSituationBoardController.Height := 0;
    pnlLogout.Height := 0;
  end
  else
    pnlSituationBoardController.Height := 35;
  pnlServices.Height := 285;

  btnUploadReferensi.Visible := True;
  btnDeleteReferensi.Visible := True;
end;

procedure TfrmDisplayArea.SetPanelInstruktur;
begin
//  {ini untuk user role}
//  pnlUserRole.Height := 35;
//
//  {ini untuk resource}
//  pnlResources.Height := 250;
//
//  pnlToteDisplay.Height := 35;
//  pnlServices.Height := 250;
//
//  pnlVideoConference.Height := 0;
//
//  btnUploadReferensi.Visible := True;
//  btnDeleteReferensi.Visible := True;
end;

procedure TfrmDisplayArea.SetPanelOfficial;
begin
  {ini untuk Resource}
  pnlUserRole.Height := 0;
  pnlResources.Height := 215;

  {ini untuk Services}
  pnlVideoConference.Height := 35;
  pnlToteDisplay.Height := 0;
  pnlSituationBoardController.Height := 0;
  pnlServices.Height := 215;

  btnUploadReferensi.Visible := False;
  btnDeleteReferensi.Visible := False;
end;

procedure TfrmDisplayArea.ShowChatPopupNotify(IdSender, IdReceiver: Integer);
var
  SenderName: string;
  Msg: string;
begin
  if IdReceiver <> simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex then
    Exit;

  SenderName := GetUserNameById(IdSender);
  Msg        := GetLastChatMessage(IdSender, IdReceiver);

  if not Assigned(frmPopChat) then
    frmPopChat := TfrmPopChat.Create(Application);

  frmPopChat.ShowMessagePopup(IdSender,SenderName,Msg,'',IdReceiver,fptNone);

  trycnMessage.BalloonTitle := 'Chat Masuk';
  trycnMessage.BalloonHint  := SenderName + ': ' + Msg;
  trycnMessage.BalloonFlags := bfInfo;
  trycnMessage.ShowBalloonHint;
//  imgNotifikasi.Visible := True;
end;

procedure TfrmDisplayArea.ShowFilePopupNotify(IdSender: Integer; IdReceiver: Integer; FileName: string; FilePath: string;
AFilePopupType: TFilePopupType);
var
  UserName: string;
begin
  if IdSender = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex then
    Exit;

  {$REGION 'SENDER'}
  if (IdSender = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) and
     (IdSender <> IdReceiver) then
  begin
    UserName := GetUserNameById(IdReceiver);

    if not Assigned(frmPopChat) then
      frmPopChat := TfrmPopChat.Create(Application);

    frmPopChat.ShowMessagePopup(IdReceiver, UserName, 'File berhasil terkirim : ' + FileName, '', IdSender, fptNone);

    trycnMessage.BalloonTitle := 'File Terkirim';
    trycnMessage.BalloonHint  := 'Berhasil dikirim ke ' + UserName;
    trycnMessage.BalloonFlags := bfInfo;
    trycnMessage.ShowBalloonHint;
  end;
  {$ENDREGION}

  {$REGION 'RECEIVER'}
  if IdSender = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex then
    Exit;

  if IdReceiver = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex then
  begin
    UserName := GetUserNameById(IdSender);

    if not Assigned(frmPopChat) then
      frmPopChat := TfrmPopChat.Create(Application);

    frmPopChat.ShowMessagePopup(IdSender, UserName, 'File masuk : ' + FileName, FilePath, IdReceiver, AFilePopupType);

    trycnMessage.BalloonTitle := 'File Masuk';
    trycnMessage.BalloonHint  := UserName + ': ' + FileName;
    trycnMessage.BalloonFlags := bfInfo;
    trycnMessage.ShowBalloonHint;
//    imgNotifikasi.Visible := True;
  end;
  {$ENDREGION}
end;

procedure TfrmDisplayArea.ShowReadNotify(IdUser: Integer);
var
  UserName : string;
begin
  UserName := GetUserNameById(IdUser);

  trycnMessage.BalloonTitle := 'Chat Dibaca';
  trycnMessage.BalloonHint  := UserName + ' telah membaca pesan Anda';
  trycnMessage.BalloonFlags := bfInfo;
  trycnMessage.ShowBalloonHint;

  if not Assigned(frmPopChat) then
    frmPopChat := TfrmPopChat.Create(Application);

  frmPopChat.ShowMessagePopup(IdUser,UserName,'telah membaca pesan Anda', '',simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex,fptNone);
//  imgNotifikasi.Visible := False;
end;

procedure TfrmDisplayArea.ShowFileReadNotify(IdSender, IdReceiver: Integer;FileName: string);
var
  UserName: string;
begin
  if IdReceiver <> simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex then
    Exit;

  UserName := GetUserNameById(IdSender);

  trycnMessage.BalloonTitle := 'File Dibaca';
  trycnMessage.BalloonHint  := UserName + ' telah membuka file ' + FileName;
  trycnMessage.BalloonFlags := bfInfo;
  trycnMessage.ShowBalloonHint;

  if not Assigned(frmPopChat) then
    frmPopChat := TfrmPopChat.Create(Application);

  frmPopChat.ShowMessagePopup(IdSender, UserName,'telah membuka file ' + FileName,'', IdReceiver,fptNone);
//  imgNotifikasi.Visible := False;
end;

procedure TfrmDisplayArea.ShowNotificationChat;
var
  i : Integer;
  chatTemp : Tchatting;
  flagTemp : Boolean;

begin
  imgNotifikasi.Visible := not ChatOpen;

  if ChatOpen and (ChatPage = 1) then
  begin

    if not Assigned(FSelectedUserChat) then
      Exit;

    flagTemp := False;
    for i := 0 to SimManager.SimChatting.ChattingList.Count - 1  do
    begin
      chatTemp := SimManager.SimChatting.ChattingList.Items[i];

      if (chatTemp.IdUserRoleSending = FSelectedUserChat.FData.UserRoleIndex) and
         (chatTemp.IdUserRoleReceive = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) and
         (chatTemp.ChatStatus <> 2) then
      begin
        flagTemp := True;
      end;
    end;

    if flagTemp then
      simMgrClient.SendChatRead(FSelectedUserChat.FData.UserRoleIndex);
  end;

end;

procedure TfrmDisplayArea.ShowNotificationTelegram;
var
  i : Integer;
  TelegramTemp : TTelegram;
  flagTemp : Boolean;

begin
  imgNotifikasiTel.Visible := not TelegramOpen;

  if TelegramOpen and (TelegramPage = 1) then
  begin

    if not Assigned(FSelectedUserTelegram) then
      Exit;

    flagTemp := False;
    for i := 0 to SimManager.SimTelegram.TelegramList.Count - 1  do
    begin
      TelegramTemp := SimManager.SimTelegram.TelegramList.Items[i];

      if (TelegramTemp.IdUserRoleSendingTelegram = FSelectedUserChat.FData.UserRoleIndex) and
         (TelegramTemp.IdUserRoleReceiveTelegram = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) and
         (TelegramTemp.TelegramStatus <> 2) then
      begin
        flagTemp := True;
      end;
    end;

    if flagTemp then
      simMgrClient.SendChatRead(FSelectedUserChat.FData.UserRoleIndex);
  end;

end;

procedure TfrmDisplayArea.ShowNotifikasiFileTransfer;
var
  i : Integer;
  FileTransferTemp : TFileTransfer;
  flagTemp : Boolean;

begin
  imgNotifikasiFil.Visible := not TelegramOpen;

  if FileTransferOpen and (FileTransferPage = 1) then
  begin

    if not Assigned(FSelectedUserFileTransfer) then
      Exit;

    flagTemp := False;
    for i := 0 to SimManager.SimTelegram.TelegramList.Count - 1  do
    begin
      FileTransferTemp := SimManager.SimTelegram.TelegramList.Items[i];

      if (FileTransferTemp.IdUserRoleSendingFileTransfer = FSelectedUserFileTransfer.FData.UserRoleIndex) and
         (FileTransferTemp.IdUserRoleReceiveFileTransfer = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) and
         (FileTransferTemp.FileTransferStatus <> 2) then
      begin
        flagTemp := True;
      end;
    end;

    if flagTemp then
      simMgrClient.SendFileTransferRead(FSelectedUserFileTransfer.FData.UserRoleIndex);
  end;

end;

procedure TfrmDisplayArea.LoadBackgroundByRole;
const
  RoleNames: array[0..6] of string =
    ('INWO', 'ATWO', 'NTWO', 'ALWO', 'CDWO', 'LFWO', 'SUWO');
var
  basePath, fullPath: string;
begin
  basePath := ExtractFilePath(Application.ExeName) +
              'data\Image DBEditor\Interface\Background\';

  fullPath := basePath + 'BackgroundDisplayArea.png'; // default

  if (vGameDataSetting.Role >= Low (RoleNames)) and
     (vGameDataSetting.Role <= High(RoleNames)) then
  begin
    if FileExists(basePath + 'BackgroundDisplayArea_' +
                  RoleNames[vGameDataSetting.Role] + '.png') then
      fullPath := basePath + 'BackgroundDisplayArea_' +
                  RoleNames[vGameDataSetting.Role] + '.png';
  end;

  if FileExists(fullPath) then
    imgMainBackground.Picture.LoadFromFile(fullPath);
end;

procedure TfrmDisplayArea.LogOutClick(Sender: TObject);
var
  rec : TRecTCP_UserRole;

begin
  if Assigned(simMgrClient.MyConsoleData) then
  begin
    rec.OrderID := CORD_ID_LOGOUT;
    rec.UserRoleId := simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex;
    rec.ConsoleIP := simMgrClient.MyConsoleData.IpAdrres;
    rec.UserRoleInUse := False;

    simMgrClient.netSend_CmdUserState(rec);
  end;

//  Close;
end;

end.
