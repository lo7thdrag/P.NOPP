unit ufrmTelegram;

interface

uses
  Winapi.Windows, System.IOUtils, Winapi.Messages, System.SysUtils, System.Variants, System.Win.ComObj, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage, Winapi.ShellAPI,
  Vcl.ExtCtrls, Vcl.Buttons, ImageButton, Vcl.ComCtrls, Vcl.Imaging.jpeg, uSimMgr_Client, uClassData, uT3SimManager, uRecordData, uLibSetting,
  AdvGroupBox, ufrmFileManager, System.Types,

  ufPopChat, Vcl.CheckLst;

type
  TfrmTelegram = class(TForm)
    pnlRight: TPanel;
    pnlLeft: TPanel;
    lblBtnTelegramMasuk: TLabel;
    imgbtnDraft: TImageButton;
    lblDraft: TLabel;
    lblBtnTelegramTerkirim: TLabel;
    pnlTelegramMasuk: TPanel;
    pnlDraft: TPanel;
    pnlTelegramTerkirim: TPanel;
    lblTelegram: TLabel;
    pnlSendTelegram: TPanel;
    ImgBtnTelegramMasuk: TImageButton;
    ImgBtnTelegramTerkirim: TImageButton;
    ImgBtnBuatTelegramTerbatas: TImageButton;
    lblBuatTelegramTerbatas: TLabel;
    pnlBuatTelegramTerbatas: TPanel;
    pnlBuatTelegramRahasia: TPanel;
    ImgBtnBuatTelegramRahasia: TImageButton;
    lblBuatTelegramRahasia: TLabel;
    AdvGroupBox1: TAdvGroupBox;
    imgBtnKirimTelegram: TImageButton;
    pnlKirimTelegram: TPanel;
    lblKirimTelegram: TLabel;
    btnClosePanelSendTelegram: TImageButton;
    pnlBase: TPanel;
    lstbxTelegramFileName1: TListBox;
    AdvGroupBox2: TAdvGroupBox;
    lblSendTelegram: TLabel;
    pnlSend: TPanel;
    imgbtnSend: TImageButton;
    lblSend: TLabel;
    pnlInbox: TPanel;
    lvInbox: TListView;
    pnlSent: TPanel;
    Label1: TLabel;
    lvSent: TListView;
    ImageButton1: TImageButton;
    ImageButton2: TImageButton;
    imgbtnOpen: TImageButton;
    lblOpen: TLabel;
    Label3: TLabel;
    imgbtnOpenSent: TImageButton;
    lblOpenSent: TLabel;
    ODTelegram: TOpenDialog;
    pnlSendTo: TPanel;
    lblTo: TLabel;
    cbbxTo: TComboBox;
    btnUserChat: TSpeedButton;
    btnBroadcast: TSpeedButton;
    pnlBroadcast: TPanel;
    clbBroadcast: TCheckListBox;
    Label2: TLabel;
    pnlFileName: TPanel;
    lblFile: TLabel;
    pnlChooseFile: TPanel;
    ImgBtnPilihFile: TImageButton;
    lblPilihFile: TLabel;
    edtTelegramFileName: TEdit;
    pnlFilter: TPanel;
    chkSelectAll: TCheckBox;
    cbbFilterUserRole: TComboBox;
    cbbFilterSubRole: TComboBox;
    Label4: TLabel;
    procedure btnBuatTelegramTerbatasClick(Sender: TObject);
    procedure btnBuatTelegramRahasiaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnOpenTelegramClick(Sender: TObject);
    procedure btnKirimClick(Sender: TObject);
    procedure cbbxToDropDown(Sender: TObject);
    procedure pnlTelegramMasukClick(Sender: TObject);
    procedure pnlTelegramTerkirimClick(Sender: TObject);
    procedure btnClosePanelSendTelegramClick(Sender: TObject);
    procedure imgBtnKirimTelegramClick(Sender: TObject);
    procedure lblPilihFileClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure imgbtnDraftClick(Sender: TObject);
    procedure cbbxToSelect(Sender: TObject);
    procedure lblOpenClick(Sender: TObject);
    procedure lvInboxSelectItem(Sender: TObject; Item: TListItem;
      Selected: Boolean);
    procedure lvSentSelectItem(Sender: TObject; Item: TListItem;
      Selected: Boolean);
    procedure lblOpenSentClick(Sender: TObject);
    procedure btnBroadcastClick(Sender: TObject);
    procedure btnUserChatClick(Sender: TObject);
    procedure chkSelectAllClick(Sender: TObject);
    procedure clbBroadcastClickCheck(Sender: TObject);
    procedure cbbFilterUserRoleChange(Sender: TObject);
  private
    FLastFileCount: Integer;
    FLastFileName : string;
    FSelectedUserTelegram : TUserRole;

    FSelectedInboxTelegram : TTelegram;
    FSelectedSentTelegram : TTelegram;

    ipTelegramSentTo : string;

    SourceFile, DestFolder, DestFile, FileName: string;

    procedure IsiFilter;
    function LolosFilter(u: TUserRole): Boolean;
  public
    { Public declarations }
    fileNameArray : array of string;
    pathFileArray : array of string;
    TelegramPage      : Byte; {0: userpage; 1: chatpage}

    function GetSenderFromPath(FilePath:string):string;

    procedure UpdateClientTelegramList;
    procedure OpenApplicationFileFolder(FullPath: String);
    procedure UpdateFilenameComboBox;
    procedure UpdateInboxTelegram;
    procedure UpdateSentTelegram;
  end;

var
  frmTelegram: TfrmTelegram;

implementation

{$R *.dfm}

function TfrmTelegram.GetSenderFromPath(FilePath:string):string;
var
  Temp : TStringList;
begin
  Result := 'Unknown';
  Temp   := TStringList.Create;

  try
    ExtractStrings(['\'], [], PChar(FilePath), Temp);

    if Temp.Count >= 3 then
      Result := Temp[Temp.Count-3];
  finally
    Temp.Free;
  end;
end;

procedure TfrmTelegram.btnBroadcastClick(Sender: TObject);
var
  i : Integer;
  userRoleTemp : TUserRole;
begin
  pnlSendTo.Visible := False;
  pnlBroadcast.Visible := True;
  pnlFileName.Top := 248;
  edtTelegramFileName.Text := '';

  if Sender <> nil then
  begin
    cbbFilterUserRole.ItemIndex := 0;
    cbbFilterSubRole.ItemIndex := 0;
  end;

  IsiFilter;
  pnlFilter.Visible := True;
  TelegramPage := 2;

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
  UpdateClientTelegramList;
  chkSelectAll.Visible := True;
  clbBroadcastClickCheck(nil);
end;

procedure TfrmTelegram.btnBuatTelegramRahasiaClick(Sender: TObject);
var
  WordFileName           : string;
  WordFileNameTemplate   : string;
  DraftTemplatePath      : string;
begin
  WordFileNameTemplate := IncludeTrailingPathDelimiter(ExtractFilePath(Application.ExeName)) + 'data\Template Telegram 2.docx';

  if not FileExists(WordFileNameTemplate) then
  begin
    ShowMessage('Template Telegram Rahasia tidak ditemukan.');
    Exit;
  end;

  DraftTemplatePath := IncludeTrailingPathDelimiter(vGameDataSetting.LocalDirectory) + 'Telegram\DRAFT\Template';

  ForceDirectories(DraftTemplatePath);

  WordFileName := IncludeTrailingPathDelimiter(DraftTemplatePath) + 'TelegramRahasia_' + FormatDateTime('dd-mm-yy_hh-nn-ss', Now) + '.docx';

  if not CopyFile(PChar(WordFileNameTemplate), PChar(WordFileName), False) then
  begin
    ShowMessage('Gagal membuat file Telegram Rahasia.');
    Exit;
  end;

  ShellExecute(0, 'open', PChar(WordFileName), nil, nil, SW_SHOW);
end;

procedure TfrmTelegram.btnBuatTelegramTerbatasClick(Sender: TObject);
var
  WordFileName         : string;
  WordTemplatePath     : string;
  DraftTemplatePath    : string;
begin
  WordTemplatePath := IncludeTrailingPathDelimiter(ExtractFilePath(Application.ExeName)) + 'data\Template Telegram 1.docx';

  if not FileExists(WordTemplatePath) then
  begin
    ShowMessage('Template Telegram Terbatas tidak ditemukan.');
    Exit;
  end;

  DraftTemplatePath := IncludeTrailingPathDelimiter(vGameDataSetting.LocalDirectory) + 'Telegram\DRAFT\Template';

  ForceDirectories(DraftTemplatePath);

  WordFileName := IncludeTrailingPathDelimiter(DraftTemplatePath) + 'TelegramTerbatas_' + FormatDateTime('dd-mm-yy_hh-nn-ss', Now) + '.docx';

  if not CopyFile(PChar(WordTemplatePath), PChar(WordFileName), False) then
  begin
    ShowMessage('Gagal membuat file Telegram Terbatas.');
    Exit;
  end;

  ShellExecute(0, 'open', PChar(WordFileName), nil, nil, SW_SHOW);
end;

procedure TfrmTelegram.btnClosePanelSendTelegramClick(Sender: TObject);
begin
  ipTelegramSentTo := '';
  pnlSendTelegram.Visible := False;
  cbbxTo.ItemIndex := -1;
  SetLength(fileNameArray,0);
  SetLength(pathFileArray,0);
//  lstbxTelegramFileName.Clear;
  frmTelegram.Width := 214;
end;

procedure TfrmTelegram.btnKirimClick(Sender: TObject);
var
  rec : TRecTCPTelegram;
//  DateTimeNowTemp  : string;
//  SentPath         : string;
//  SenderFolderName : string;
//
  i           : Integer;
//  rec         : TRecTCPFileSync;
//  FS          : TFileStream;
//  BufferSize  : Integer;
//
//  TotalSent   : Int64;
//  ChunkNo     : Integer;
//  FileSize    : Int64;
//
//  ReceiverID  : Integer;
//  recsend : TRecTCPSendChatUserRole;

//  SourceFile, DestFile: string;
begin
  {$REGION ' CICIL CANTIK '}

  {$REGION ' Send File '}
  if CopyFile(PChar(SourceFile), PChar(DestFile), False) then
  begin
    {$REGION ' Send Paket '}
    rec.OrderID := SEND_TELEGRAMM;
    rec.SenderUserRoleId := simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex;
    rec.ReceiverUserRoleId := FSelectedUserTelegram.FData.UserRoleIndex;
    rec.TelegramAddres := DestFolder;
    FillChar(rec.TelegramMessage, SizeOf(rec.TelegramMessage), 0);
    rec.TelegramMessage := FileName;
    rec.TelegramStatus := 0; {centang1}

    if TelegramPage = 2 then
    begin
      {broadcast}
      for i := 0 to clbBroadcast.Items.Count - 1 do
      begin
        if clbBroadcast.Checked[i] then
        begin
          if Assigned(clbBroadcast.Items.Objects[i]) and
             (clbBroadcast.Items.Objects[i] is TUserRole) then
          begin
            rec.ReceiverUserRoleId := TUserRole(clbBroadcast.Items.Objects[i]).FData.UserRoleIndex;
            simMgrClient.netSend_CmdSendTelegram(rec);
          end;
          clbBroadcast.Checked[i] := False;
        end;
//          rec.ReceiverUserRoleId := TUserRole(clbBroadcast.Items.Objects[i]).FData.UserRoleIndex;
//          simMgrClient.netSend_CmdSendTelegram(rec);
//          clbBroadcast.Checked[i] := False;
      end;
      {reset Select All dan sembunyikan panel bawah jika dipakai}
      clbBroadcastClickCheck(nil);
    end
    else
    begin
      {kirim ke satu user}
      rec.ReceiverUserRoleId := FSelectedUserTelegram.FData.UserRoleIndex;
      simMgrClient.netSend_CmdSendTelegram(rec);
    end;

    edtTelegramFileName.Text := '';
//    simMgrClient.netSend_CmdSendTelegram(rec);
//    edtTelegramFileName.Text := '';
    {$ENDREGION}

    ShowMessage('File berhasil dikirim ');
  end
  else
  begin
    ShowMessage('Gagal menyalin file. Kode error Windows: ' + IntToStr(GetLastError));
  end;
  {$ENDREGION}

//   edtChatBox.Clear;
  {$ENDREGION}
  {$REGION ' DENTA '}
//  if cbbxTo.ItemIndex = -1 then
//  begin
//    ShowMessage('Choose who you want to share file to!');
//    Exit;
//  end;
//
//  if Length(pathFileArray) = 0 then
//  begin
//    ShowMessage('Choose file first!');
//    Exit;
//  end;
//
//  ReceiverID       := TUserRole(cbbxTo.Items.Objects[cbbxTo.ItemIndex]).FData.UserRoleIndex;
//  SenderFolderName := simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleAcronim + '-' + simMgrClient.MyConsoleData.UserRoleData.FSubRoleData.SubRoleIdentifier;
//
//  DateTimeNowTemp := FormatDateTime('dd-mm-yy_hh;nn;ss', Now);
//  SentPath        := IncludeTrailingPathDelimiter(vGameDataSetting.LocalDirectory) + 'Telegram\SENT\' + cbbxTo.Text + '\' + DateTimeNowTemp;
//
//  ForceDirectories(SentPath);
//
//  for i := 0 to High(pathFileArray) do
//  begin
//    if not FileExists(pathFileArray[i]) then
//      Continue;
//
//    try
//      TotalSent := 0;
//      ChunkNo := 0;
//      FileSize := 0;
//
//      {$REGION 'Send File Info'}
//      FillChar(rec, SizeOf(rec), 0);
//
//      rec.OrderID    := SEND_FILE_INFO;
//      rec.FileName   := fileNameArray[i];
//      rec.FolderName := DateTimeNowTemp;
////      rec.SenderName := simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleAcronim;
//      rec.SenderName := SenderFolderName;
//
//      FS := TFileStream.Create(pathFileArray[i], fmOpenRead or fmShareDenyNone);
//
//      try
//        FileSize := FS.Size;
//        rec.FileSize := FileSize;
//      finally
//        FS.Free;
//      end;
//
//      rec.SenderIP           := simMgrClient.MyConsoleData.UserRoleData.ConsoleIP;
//      rec.SenderUserRoleId   := simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex;
//      rec.ReceiverUserRoleId := ReceiverID;
//
//      simMgrClient.netSend_CmdFileSendTelegram(rec);
//
//      FS := TFileStream.Create(pathFileArray[i],fmOpenRead or fmShareDenyNone);
//      {$ENDREGION}
//
//      {$REGION 'Send File Data'}
//      try
//        while FS.Position < FS.Size do
//        begin
//          FillChar(rec.Data, SizeOf(rec.Data), 0);
//
//          BufferSize := FS.Read(rec.Data, SizeOf(rec.Data));
//
//          if BufferSize <= 0 then
//            Break;
//
//          Inc(ChunkNo);
//          Inc(TotalSent, BufferSize);
//
//          rec.OrderID    := SEND_FILE_DATA;
//          rec.FileName   := fileNameArray[i];
//          rec.FolderName := DateTimeNowTemp;
////          rec.SenderName := simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleAcronim;
//          rec.SenderName := SenderFolderName;
//          rec.Position   := FS.Position - BufferSize;
//          rec.DataSize   := BufferSize;
//
//          rec.SenderUserRoleId   := simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex;
//          rec.ReceiverUserRoleId := ReceiverID;
//
//          simMgrClient.netSend_CmdFileSendTelegram(rec);
//        end;
//
//      finally
//        FS.Free;
//      end;
//      {$ENDREGION}
//
//      if TotalSent <> FileSize then
//      begin
//        ShowMessage('File tidak selesai dibaca!' + #13#10 + 'File : ' + fileNameArray[i] + #13#10 + 'File Size  : ' + IntToStr(FileSize) + ' byte' + #13#10 +
//          'Total Sent : ' + IntToStr(TotalSent) + ' byte' + #13#10 + 'Chunk  : ' + IntToStr(ChunkNo));
//
//        Continue;
//      end;
//
//      {$REGION 'Send Finish'}
//      FillChar(rec, SizeOf(rec), 0);
//
//      rec.OrderID            := SEND_FILE_FINISH;
//      rec.FileName           := fileNameArray[i];
//      rec.FolderName         := DateTimeNowTemp;
//      rec.SenderName         := SenderFolderName;
//      rec.FileSize           := FileSize;
//      rec.SenderUserRoleId   := simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex;
//      rec.ReceiverUserRoleId := ReceiverID;
//      rec.Status             := 0;
//
//      simMgrClient.netSend_CmdFileSendTelegram(rec);
//
//      CopyFile(PChar(pathFileArray[i]), PChar(IncludeTrailingPathDelimiter(SentPath) + fileNameArray[i]), False);
//      {$ENDREGION}
//
//    except
//      on E: Exception do
//      begin
//        ShowMessage('Error send file:' + #13#10 + fileNameArray[i] + #13#10 + E.Message);
//      end;
//    end;
//  end;
//
//  btnClosePanelSendTelegramClick(Sender);
//
//  ShowMessage('Telegram successfully sent!');
  {$ENDREGION}
end;

procedure TfrmTelegram.Button1Click(Sender: TObject);
var
path : string;
begin
  if not Assigned(frmFileManager) then
    frmFileManager := TfrmFileManager.Create(Self);

  frmFileManager.Show;
end;

procedure TfrmTelegram.btnOpenTelegramClick(Sender: TObject);
var
WordApplication, WordFile: Variant;
begin
//
end;

procedure TfrmTelegram.btnUserChatClick(Sender: TObject);
begin
  pnlSendTo.Visible := True;
  pnlBroadcast.Visible := False;
  pnlFileName.Top := 123;
  cbbxTo.Text := '';
  edtTelegramFileName.Text := '';
end;

procedure TfrmTelegram.cbbFilterUserRoleChange(Sender: TObject);
begin
  if TelegramPage = 2 then
    btnBroadcastClick(nil)
  else
    UpdateClientTelegramList;
end;

procedure TfrmTelegram.cbbxToDropDown(Sender: TObject);
begin
  UpdateClientTelegramList;
end;

procedure TfrmTelegram.cbbxToSelect(Sender: TObject);
var
  userRoleTemp : TUserRole;
  ipTemp : string;

begin
  if cbbxTo.ItemIndex = -1 then
    Exit;

//  userRoleTemp := TUserRole(cbbxTo.Items.Objects[cbbxTo.ItemIndex]);

  FSelectedUserTelegram := TUserRole(cbbxTo.Items.Objects[cbbxTo.ItemIndex]);

//  ipTelegramSentTo := userRoleTemp.ConsoleIP;
end;

procedure TfrmTelegram.chkSelectAllClick(Sender: TObject);
var
  i : Integer;
begin
  for i := 0 to clbBroadcast.Items.Count - 1 do
    clbBroadcast.Checked[i] := chkSelectAll.Checked;

  clbBroadcastClickCheck(nil);  // supaya pnlBottomChat ikut diperbarui
end;

procedure TfrmTelegram.clbBroadcastClickCheck(Sender: TObject);
var
  i, jumlah : Integer;
begin
  jumlah := 0;
  for i := 0 to clbBroadcast.Items.Count - 1 do
    if clbBroadcast.Checked[i] then
      Inc(jumlah);

  // OnClick dimatikan sementara agar tidak mencentang ulang semua item
  chkSelectAll.OnClick := nil;
  chkSelectAll.Checked := (jumlah > 0) and (jumlah = clbBroadcast.Items.Count);
  chkSelectAll.OnClick := chkSelectAllClick;
end;

procedure TfrmTelegram.FormShow(Sender: TObject);
begin
  pnlSendTelegram.Visible := False;
//  lstbxTelegramFileName.Clear;
  frmTelegram.Width := 214;

  FLastFileCount := 0;
end;

procedure TfrmTelegram.imgBtnKirimTelegramClick(Sender: TObject);
begin
  pnlInbox.Visible := False;
  pnlSent.Visible := False;
  pnlSendTelegram.Visible := True;
  pnlSendTelegram.BringToFront;
  cbbxTo.ItemIndex := -1;
  ipTelegramSentTo := '';
  frmTelegram.Width := 681;
end;

procedure TfrmTelegram.IsiFilter;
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

  {kembalikan pilihan; kalau sudah tidak ada, kembali ke "Semua"}
  cbbFilterUserRole.ItemIndex := cbbFilterUserRole.Items.IndexOf(userRole);
  if cbbFilterUserRole.ItemIndex < 0 then cbbFilterUserRole.ItemIndex := 0;

  cbbFilterSubRole.ItemIndex := cbbFilterSubRole.Items.IndexOf(subRole);
  if cbbFilterSubRole.ItemIndex < 0 then cbbFilterSubRole.ItemIndex := 0;
end;

procedure TfrmTelegram.lblOpenClick(Sender: TObject);
var
  rec : TRecTCPTelegram;
  Inboxpath, sourceFileTemp : string;

begin
  if not Assigned(FSelectedInboxTelegram) then
    Exit;

  if FSelectedInboxTelegram.TelegramStatus <> 1 then
  begin
    rec.OrderID := READ_TELEGRAMM;
    rec.TelegramId := FSelectedInboxTelegram.IdTelegram;
    rec.SenderUserRoleId := FSelectedInboxTelegram.IdUserRoleSendingTelegram;
    rec.ReceiverUserRoleId := FSelectedInboxTelegram.IdUserRoleReceiveTelegram;
    rec.TelegramStatus := 1; {centang1}

    simMgrClient.netSend_CmdSendTelegram(rec);
  end;

  sourceFileTemp := FSelectedInboxTelegram.TelegramAddres + '\' + FSelectedInboxTelegram.TelegramMessage;

  Inboxpath := IncludeTrailingPathDelimiter(vGameDataSetting.LocalDirectory) + 'Telegram\INBOX\' ;

  if not TDirectory.Exists(Inboxpath) then
    TDirectory.CreateDirectory(Inboxpath);

  Inboxpath := Inboxpath + FSelectedInboxTelegram.TelegramMessage;

  CopyFile(PWideChar(sourceFileTemp), PWideChar(Inboxpath), False);

  if CopyFile(PWideChar(sourceFileTemp), PWideChar(Inboxpath), False) then
    ShellExecute(0, 'open', PChar(Inboxpath), nil, nil, SW_SHOW)
  else
    ShowMessage('Data gagal di buka');
end;

procedure TfrmTelegram.lblOpenSentClick(Sender: TObject);
var
  SentPath, sourceFileTemp: string;

begin
  if not Assigned(FSelectedSentTelegram) then
    Exit;

  sourceFileTemp := FSelectedSentTelegram.TelegramAddres + '\' + FSelectedSentTelegram.TelegramMessage;

  SentPath := IncludeTrailingPathDelimiter(vGameDataSetting.LocalDirectory) + 'Telegram\SENT\' ;

  if not TDirectory.Exists(SentPath) then
    TDirectory.CreateDirectory(SentPath);

  SentPath := SentPath + FSelectedSentTelegram.TelegramMessage;

  CopyFile(PWideChar(sourceFileTemp), PWideChar(SentPath), False);

  if CopyFile(PWideChar(sourceFileTemp), PWideChar(SentPath), False) then
    ShellExecute(0, 'open', PChar(SentPath), nil, nil, SW_SHOW)
  else
    ShowMessage('Data gagal di buka');
end;

procedure TfrmTelegram.lblPilihFileClick(Sender: TObject);
var
  OpenDialog   : TOpenDialog;
  i            : Integer;
  TelegramPath : string;

  ReceiverID, SenderFolderName, DateTimeNowTemp, SentPath : string;
begin
    if cbbxTo.ItemIndex = -1 then
  begin
    ShowMessage('Choose who you want to share file to!');
    Exit;
  end;

  OpenDialog := TOpenDialog.Create(Self);
  try
    TelegramPath := IncludeTrailingPathDelimiter(vGameDataSetting.FileTelegram);

//    OpenDialog.InitialDir := TelegramPath;
    OpenDialog.Options    := OpenDialog.Options + [ofAllowMultiSelect];
    OpenDialog.Filter     := 'Dokumen Word (*.doc, *.docx)|*.doc;*.docx|File Word (*.doc, *.docx)|*.doc;*.docx|';

    if OpenDialog.Execute then
    begin
      SourceFile := OpenDialog.FileName;

      ReceiverID       := TUserRole(cbbxTo.Items.Objects[cbbxTo.ItemIndex]).ConsoleIP;
      SenderFolderName := simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleAcronim + '-' + simMgrClient.MyConsoleData.UserRoleData.FSubRoleData.SubRoleIdentifier;

      DateTimeNowTemp := FormatDateTime('dd-mm-yy_hh;nn;ss', Now);
//      SentPath        := IncludeTrailingPathDelimiter(vGameDataSetting.LocalDirectory) + 'Telegram\SENT\' + cbbxTo.Text + '\' + DateTimeNowTemp;

      FileName := ExtractFileName(SourceFile);

//      if not DirectoryExists(SentPath) then
//        ForceDirectories(SentPath);

      DestFolder := TelegramPath + SenderFolderName + '\' + DateTimeNowTemp;

      if not DirectoryExists(DestFolder) then
        ForceDirectories(DestFolder);

      DestFile := DestFolder + '\' + FileName;

      edtTelegramFileName.Clear;
      edtTelegramFileName.Text := FileName;

    end
    else
    begin
      ShowMessage('Choose file was cancelled');
      Exit;
    end;

  finally
    OpenDialog.Free;
  end;

//  UpdateFilenameComboBox;
end;

function TfrmTelegram.LolosFilter(u: TUserRole): Boolean;
begin
  Result := (TelegramPage <> 2) or
    ((cbbFilterUserRole.ItemIndex <= 0) or (cbbFilterUserRole.Text = u.FData.UserRoleAcronim)) and
    ((cbbFilterSubRole.ItemIndex <= 0) or (cbbFilterSubRole.Text = u.FSubRoleData.SubRoleIdentifier));
end;

procedure TfrmTelegram.lvInboxSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);
begin
  imgbtnOpen.Enabled := Selected;
  lblOpen.Enabled := Selected;

  if Selected then
  begin
    if (Item = nil) or (Item.Data = nil) then
    Exit;

    FSelectedInboxTelegram := TTelegram(lvInbox.Selected.Data);

  end;
end;

procedure TfrmTelegram.lvSentSelectItem(Sender: TObject; Item: TListItem;
  Selected: Boolean);
begin
  imgbtnOpenSent.Enabled := Selected;
  lblOpenSent.Enabled := Selected;

  if Selected then
  begin
    if (Item = nil) or (Item.Data = nil) then
    Exit;

    FSelectedSentTelegram := TTelegram(lvSent.Selected.Data);
  end;
end;

procedure TfrmTelegram.UpdateFilenameComboBox;
begin
//  lstbxTelegramFileName.Clear;
//  lstbxTelegramFileName.Items.AddStrings(TArray<string>(fileNameArray));
//  lstbxTelegramFileName.Items.AddStrings(TArray<string>(fileNameArray));
end;

procedure TfrmTelegram.UpdateInboxTelegram;
var
  tempList : TList;
  li : TListItem;
  i : Integer;
  TelegramTemp : TTelegram;
  namaRole : string;

  userTemp : TUserRole;
begin

  tempList := TList.Create;

  SimManager.SimTelegram.GetTelegramByReceiver(simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex, tempList);

  lvInbox.Clear;

  for i := 0 to tempList.Count - 1 do
  begin
    TelegramTemp := tempList.Items[i];

    li := lvInbox.Items.Add;

    userTemp := SimManager.SimUserRole.getUserRoleByID(TelegramTemp.IdUserRoleSendingTelegram);

    if Assigned(userTemp) then
      li.Caption := userTemp.FData.UserRoleIdentifier
    else
      li.Caption := TelegramTemp.IdUserRoleSendingTelegram.ToString;

    li.SubItems.Add(TelegramTemp.TelegramMessage);

    {Ngeprint Telegram yg kamu kirim}
    if TelegramTemp.TelegramStatus = 0 then
      li.SubItems.Add('Belum Terbaca ')
    else
      li.SubItems.Add('Terbaca ');

    li.Data := TelegramTemp;

  end;
end;

procedure TfrmTelegram.UpdateSentTelegram;
var
  tempList : TList;
  li : TListItem;
  i : Integer;
  TelegramTemp : TTelegram;
  namaRole : string;

  userTemp : TUserRole;
begin

  tempList := TList.Create;

  SimManager.SimTelegram.GetTelegramBySender(simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex, tempList);

  lvSent.Clear;

  for i := 0 to tempList.Count - 1 do
  begin
    TelegramTemp := tempList.Items[i];

    li := lvSent.Items.Add;

    if Assigned(TelegramTemp) then
    begin
      userTemp := SimManager.SimUserRole.getUserRoleByID(TelegramTemp.IdUserRoleReceiveTelegram);

      if Assigned(userTemp) then
        li.Caption := userTemp.FData.UserRoleIdentifier
      else
        li.Caption := TelegramTemp.IdUserRoleReceiveTelegram.ToString;

      li.SubItems.Add(TelegramTemp.TelegramMessage);

      {Ngeprint Telegram yg kamu kirim}
      if TelegramTemp.TelegramStatus = 0 then
        li.SubItems.Add('Terkirim ')
      else
        li.SubItems.Add('Terbaca ');

      li.Data := TelegramTemp;
    end;
  end;
end;

procedure TfrmTelegram.OpenApplicationFileFolder(FullPath: String);
begin
  ShellExecute(Application.Handle, PChar('open'), PChar(FullPath), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmTelegram.pnlTelegramMasukClick(Sender: TObject);
var
  path : string;
begin
  pnlSent.Visible := False;
  pnlSendTelegram.Visible := False;
  pnlInbox.Visible := True;
  pnlInbox.BringToFront;
  frmTelegram.Width := 681;

  UpdateInboxTelegram;

//  path := IncludeTrailingPathDelimiter(vGameDataSetting.LocalDirectory) + 'Telegram\INBOX';
//
//  if not TDirectory.Exists(path) then
//    TDirectory.CreateDirectory(path);
//
//  ShellExecute(0, 'open', PChar(path), nil, nil, SW_SHOW);
end;

procedure TfrmTelegram.imgbtnDraftClick(Sender: TObject);
var
  DraftPath: string;
begin
  DraftPath := IncludeTrailingPathDelimiter(vGameDataSetting.LocalDirectory) + 'Telegram\DRAFT';

  if not TDirectory.Exists(DraftPath) then
    TDirectory.CreateDirectory(DraftPath);

  ShellExecute(0, 'open', PChar(DraftPath), nil, nil, SW_SHOW);
end;

procedure TfrmTelegram.pnlTelegramTerkirimClick(Sender: TObject);
var
  SentPath: string;
begin
  pnlInbox.Visible := False;
  pnlSendTelegram.Visible := False;
  pnlSent.Visible := True;
  pnlSent.BringToFront;
  frmTelegram.Width := 681;

  UpdateSentTelegram;

//  SentPath := IncludeTrailingPathDelimiter(vGameDataSetting.LocalDirectory) + 'Telegram\SENT';
//
//  if not TDirectory.Exists(SentPath) then
//    TDirectory.CreateDirectory(SentPath);
//
//  ShellExecute(0, 'open', PChar(SentPath), nil, nil, SW_SHOW);
end;

procedure TfrmTelegram.UpdateClientTelegramList;
var
//  i : Integer;
//  userRoleTemp : TUserRole;
  i, j : Integer;
  userRoleTemp : TUserRole;
  telegramTemp : TTelegram;
  sumTemp : Integer;
  idx : Integer;
begin
  {$REGION ' LAMA '}
//  cbbxTo.Items.Clear;
//
//  for i := 0 to SimManager.SimUserRole.UserList.Count - 1 do
//  begin
//    userRoleTemp := simMgrClient.SimUserRole.UserList[i];
//    if Assigned(userRoleTemp) then
//    begin
//      if (userRoleTemp.isInUse) and (userRoleTemp.FData.UserRoleIndex <> simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) then
//      begin
//        cbbxTo.Items.AddObject(userRoleTemp.FData.UserRoleAcronim + ' - ' + userRoleTemp.FSubRoleData.SubRoleIdentifier, userRoleTemp);
//      end;
//    end;
//  end;
//
//  // Testing
////  {$REGION 'Testing chat diri sendiri'}
////    cbbxTo.Items.AddObject('[SELF TEST] ' + simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleAcronim, simMgrClient.MyConsoleData.UserRoleData);
////  {$ENDREGION}
//
//  if cbbxTo.Items.Count > 0 then
//  begin
//    cbbxTo.ItemIndex := 0;
//    cbbxToSelect(nil);
//  end;
  {$ENDREGION}

  {$REGION ' BARU '}
  cbbxTo.Items.Clear;

  for i := 0 to SimManager.SimUserRole.UserList.Count - 1 do
  begin
    userRoleTemp := simMgrClient.SimUserRole.UserList[i];
    if Assigned(userRoleTemp) then
    begin
      if (userRoleTemp.isInUse) and
         (userRoleTemp.FData.UserRoleIndex <> simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) then
      begin
        sumTemp := 0;
        for j := 0 to SimManager.SimTelegram.TelegramList.Count - 1 do
        begin
          telegramTemp := SimManager.SimTelegram.TelegramList.Items[j];

          if (telegramTemp.IdUserRoleSendingTelegram = userRoleTemp.FData.UserRoleIndex) and
             (telegramTemp.IdUserRoleReceiveTelegram = simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleIndex) then
          begin
            sumTemp := sumTemp + 1;
          end;
        end;

        if sumTemp > 0 then
          cbbxTo.Items.AddObject(userRoleTemp.FData.UserRoleAcronim + ' - ' + userRoleTemp.FSubRoleData.SubRoleIdentifier + '     (' + sumTemp.ToString + ' Unread)', userRoleTemp)
        else
          cbbxTo.Items.AddObject(userRoleTemp.FData.UserRoleAcronim + ' - ' + userRoleTemp.FSubRoleData.SubRoleIdentifier, userRoleTemp);
      end;
    end;
  end;

  {salin teks (beserta jumlah unread) ke list broadcast jika memakai clbBroadcast yang sama}
  for i := 0 to clbBroadcast.Items.Count - 1 do
  begin
    idx := cbbxTo.Items.IndexOfObject(clbBroadcast.Items.Objects[i]);
    if idx >= 0 then
      clbBroadcast.Items[i] := cbbxTo.Items[idx];
  end;

  // Testing
//  {$REGION 'Testing chat diri sendiri'}
//    cbbxTo.Items.AddObject('[SELF TEST] ' + simMgrClient.MyConsoleData.UserRoleData.FData.UserRoleAcronim, simMgrClient.MyConsoleData.UserRoleData);
//  {$ENDREGION}

  if cbbxTo.Items.Count > 0 then
  begin
    cbbxTo.ItemIndex := 0;
    cbbxToSelect(nil);
  end;
  {$ENDREGION}
end;

end.
