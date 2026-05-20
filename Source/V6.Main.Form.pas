//Summary
//  Main application form
//
//Compiler
//  Delphi
//
//Namespace
//  V6
//
//Description
//  Main form for V6 POC application with left navigation, dashboard,
//  orders, activity log, and comprehensive business management
//
//Copyright
//  (c) POC Implementation
unit V6.Main.Form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.Generics.Collections, System.UITypes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons,
  V6.Core.Customer, V6.Core.Quote, V6.Core.Product, V6.Core.Order, V6.Core.ActivityLog;

type
  TMainForm = class(TForm)
    pnlNavBar: TPanel;
    pnlNavHeader: TPanel;
    lblNavTitle: TLabel;
    lblNavVersion: TLabel;
    btnCollapseNav: TButton;
    pnlNavButtons: TPanel;
    lblNavSection1: TLabel;
    lblNavSection2: TLabel;
    lblNavSection3: TLabel;
    btnNavCustomers: TButton;
    btnNavQuotes: TButton;
    btnNavOrders: TButton;
    btnNavProducts: TButton;
    btnNavReports: TButton;
    btnNavActivity: TButton;
    btnNavSettings: TButton;
    pnlWorkArea: TPanel;
    PageControl1: TPageControl;
    tsQuotes: TTabSheet;
    tsOrders: TTabSheet;
    tsProducts: TTabSheet;
    tsCustomers: TTabSheet;
    tsReports: TTabSheet;
    tsActivity: TTabSheet;
    tsSettings: TTabSheet;
    StatusBar1: TStatusBar;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    N1: TMenuItem;
    Exit1: TMenuItem;
    ViewGoTo1: TMenuItem;
    mnuViewQuotes: TMenuItem;
    mnuViewOrders: TMenuItem;
    mnuViewProducts: TMenuItem;
    mnuViewCustomers: TMenuItem;
    Help1: TMenuItem;
    About1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure About1Click(Sender: TObject);
    procedure btnCollapseNavClick(Sender: TObject);
    procedure btnNavCustomersClick(Sender: TObject);
    procedure btnNavQuotesClick(Sender: TObject);
    procedure btnNavOrdersClick(Sender: TObject);
    procedure btnNavProductsClick(Sender: TObject);
    procedure btnNavReportsClick(Sender: TObject);
    procedure btnNavActivityClick(Sender: TObject);
    procedure btnNavSettingsClick(Sender: TObject);
    procedure mnuViewCustomersClick(Sender: TObject);
    procedure mnuViewQuotesClick(Sender: TObject);
    procedure mnuViewOrdersClick(Sender: TObject);
    procedure mnuViewProductsClick(Sender: TObject);
  private
    FCustomerManager: TCustomerManager;
    FQuoteManager: TQuoteManager;
    FProductCatalog: TProductCatalog;
    FOrderManager: TOrderManager;
    FNavExpanded: Boolean;
    FSearchResults: TList<TCustomer>;
    FProductSearchResults: TList<TProduct>;
    FQuoteSearchResults: TList<TQuote>;
    // Dynamic controls
    lvCustomers, lvQuotes, lvProducts, lvOrders, lvActivity: TListView;
    memReport: TMemo;
    procedure BuildCustomerPage;
    procedure BuildQuotePage;
    procedure BuildOrderPage;
    procedure BuildProductPage;
    procedure BuildReportPage;
    procedure BuildActivityPage;
    procedure BuildSettingsPage;
    procedure RefreshCustomerList;
    procedure RefreshQuoteList;
    procedure RefreshProductList;
    procedure RefreshOrderList;
    procedure RefreshActivityList;
    procedure InitializeSampleData;
    procedure UpdateStatusBar;
    procedure AutoSizeLastColumn(LV: TListView);
    procedure SetNavExpanded(AExpanded: Boolean);
    procedure SwitchToPage(AIndex: Integer);
    procedure ListViewCustomDraw(Sender: TCustomListView;
      Item: TListItem; State: TCustomDrawState; var DefaultDraw: Boolean);
    function CustomerDisplayName(CustomerID: Integer): string;
    // Event handlers created at runtime
    procedure btnAddCustomerClick(Sender: TObject);
    procedure btnEditCustomerClick(Sender: TObject);
    procedure btnDeleteCustomerClick(Sender: TObject);
    procedure btnCreateQuoteClick(Sender: TObject);
    procedure btnViewQuoteClick(Sender: TObject);
    procedure btnDeleteQuoteClick(Sender: TObject);
    procedure btnAddProductClick(Sender: TObject);
    procedure btnEditProductClick(Sender: TObject);
    procedure btnDuplicateProductClick(Sender: TObject);
    procedure btnDeleteProductClick(Sender: TObject);
    procedure btnCreateOrderClick(Sender: TObject);
    procedure btnRunSummaryClick(Sender: TObject);
    procedure btnRunLowStockClick(Sender: TObject);
    procedure btnRunQuoteReportClick(Sender: TObject);
    procedure btnSaveSettingsClick(Sender: TObject);
    procedure lvCustomersDblClick(Sender: TObject);
    procedure lvQuotesDblClick(Sender: TObject);
    procedure lvProductsDblClick(Sender: TObject);
  end;

var
  MainForm: TMainForm;

implementation

{$R *.dfm}

uses
  System.DateUtils,
  ST.Core.Utils, V6.Customer.Detail.Form, V6.Product.Detail.Form, V6.UI.QuoteEditor;

const
  NAV_EXPANDED_WIDTH = 180;
  NAV_COLLAPSED_WIDTH = 54;
  CLR_ROW_ALT = $00FFF8F0;
  CLR_ACCENT = $00E67E22;

function CreateToolbar(AParent: TWinControl; AColor: TColor): TPanel;
begin
  Result := TPanel.Create(AParent);
  Result.Parent := AParent;
  Result.Align := alTop;
  Result.Height := 50;
  Result.BevelOuter := bvNone;
  Result.Color := AColor;
  Result.ParentBackground := False;
end;

function CreateToolBtn(AParent: TWinControl; const ACaption: string;
  var ALeft: Integer; AOnClick: TNotifyEvent): TSpeedButton;
var
  W: Integer;
begin
  Result := TSpeedButton.Create(AParent);
  Result.Parent := AParent;
  Result.Caption := ACaption;
  Result.Flat := True;
  Result.Font.Name := 'Segoe UI';
  Result.Font.Size := 9;
  Result.Font.Color := $00333333;
  W := Length(ACaption) * 8 + 32;
  if W < 80 then W := 80;
  Result.SetBounds(ALeft, 10, W, 32);
  Result.OnClick := AOnClick;
  ALeft := ALeft + W + 8;
end;

function CreateListView(AParent: TWinControl): TListView;
begin
  Result := TListView.Create(AParent);
  Result.Parent := AParent;
  Result.Align := alClient;
  Result.ViewStyle := vsReport;
  Result.RowSelect := True;
  Result.ReadOnly := True;
  Result.GridLines := True;
  Result.HideSelection := False;
  Result.DoubleBuffered := True;
  Result.Color := clWhite;
  Result.Font.Name := 'Segoe UI';
  Result.Font.Size := 10;
end;

{ TMainForm }

procedure TMainForm.FormCreate(Sender: TObject);
begin
  FCustomerManager := TCustomerManager.Create;
  FQuoteManager := TQuoteManager.Create;
  FProductCatalog := TProductCatalog.Create;
  FOrderManager := TOrderManager.Create;
  FNavExpanded := True;
  FSearchResults := nil;
  FProductSearchResults := nil;
  FQuoteSearchResults := nil;

  PageControl1.Style := tsFlatButtons;
  PageControl1.TabHeight := 1;
  PageControl1.TabWidth := 1;

  BuildQuotePage;
  BuildOrderPage;
  BuildProductPage;
  BuildCustomerPage;
  BuildReportPage;
  BuildActivityPage;
  BuildSettingsPage;

  InitializeSampleData;
  SetNavExpanded(True);
  SwitchToPage(0);
  UpdateStatusBar;
  FormResize(Self);
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  if Assigned(FSearchResults) then FSearchResults.Free;
  if Assigned(FProductSearchResults) then FProductSearchResults.Free;
  if Assigned(FQuoteSearchResults) then FQuoteSearchResults.Free;
  FOrderManager.Free;
  FCustomerManager.Free;
  FQuoteManager.Free;
  FProductCatalog.Free;
end;

procedure TMainForm.FormResize(Sender: TObject);
begin
  if Assigned(lvCustomers) then AutoSizeLastColumn(lvCustomers);
  if Assigned(lvQuotes) then AutoSizeLastColumn(lvQuotes);
  if Assigned(lvProducts) then AutoSizeLastColumn(lvProducts);
  if Assigned(lvOrders) then AutoSizeLastColumn(lvOrders);
  if Assigned(lvActivity) then AutoSizeLastColumn(lvActivity);
end;

procedure TMainForm.AutoSizeLastColumn(LV: TListView);
var
  I, UsedWidth: Integer;
begin
  if LV.Columns.Count = 0 then Exit;
  UsedWidth := 0;
  for I := 0 to LV.Columns.Count - 2 do
    UsedWidth := UsedWidth + LV.Columns[I].Width;
  LV.Columns[LV.Columns.Count - 1].Width := LV.ClientWidth - UsedWidth - 4;
end;

procedure TMainForm.ListViewCustomDraw(Sender: TCustomListView;
  Item: TListItem; State: TCustomDrawState; var DefaultDraw: Boolean);
begin
  if Odd(Item.Index) then
    Sender.Canvas.Brush.Color := CLR_ROW_ALT
  else
    Sender.Canvas.Brush.Color := clWhite;
  DefaultDraw := True;
end;

{ --- Page Builders --- }

procedure TMainForm.BuildCustomerPage;
var
  tb: TPanel;
  L: Integer;
begin
  tb := CreateToolbar(tsCustomers, $00F8F8F8);
  L := 12;
  CreateToolBtn(tb, 'Add customer', L, btnAddCustomerClick);
  CreateToolBtn(tb, 'Edit', L, btnEditCustomerClick);
  CreateToolBtn(tb, 'Delete', L, btnDeleteCustomerClick);

  lvCustomers := CreateListView(tsCustomers);
  lvCustomers.OnDblClick := lvCustomersDblClick;
  lvCustomers.OnCustomDrawItem := ListViewCustomDraw;
  with lvCustomers.Columns.Add do begin Caption := 'ID'; Width := 50; end;
  with lvCustomers.Columns.Add do begin Caption := 'Name'; Width := 150; end;
  with lvCustomers.Columns.Add do begin Caption := 'Email'; Width := 200; end;
  with lvCustomers.Columns.Add do begin Caption := 'Phone'; Width := 120; end;
end;

procedure TMainForm.BuildQuotePage;
var
  tb: TPanel;
  L: Integer;
begin
  tb := CreateToolbar(tsQuotes, $00F8F8F8);
  L := 12;
  CreateToolBtn(tb, 'New quote', L, btnCreateQuoteClick);
  CreateToolBtn(tb, 'Open quote', L, btnViewQuoteClick);
  CreateToolBtn(tb, 'Delete', L, btnDeleteQuoteClick);

  lvQuotes := CreateListView(tsQuotes);
  lvQuotes.OnDblClick := lvQuotesDblClick;
  lvQuotes.OnCustomDrawItem := ListViewCustomDraw;
  with lvQuotes.Columns.Add do begin Caption := 'ID'; Width := 50; end;
  with lvQuotes.Columns.Add do begin Caption := 'Customer'; Width := 120; end;
  with lvQuotes.Columns.Add do begin Caption := 'Reference'; Width := 100; end;
  with lvQuotes.Columns.Add do begin Caption := 'Date'; Width := 85; end;
  with lvQuotes.Columns.Add do begin Caption := 'Status'; Width := 75; end;
  with lvQuotes.Columns.Add do begin Caption := 'Items'; Width := 50; end;
  with lvQuotes.Columns.Add do begin Caption := 'Total'; Width := 90; end;
end;

procedure TMainForm.BuildOrderPage;
var
  tb: TPanel;
  L: Integer;
begin
  tb := CreateToolbar(tsOrders, $00F8F8F8);
  L := 12;
  CreateToolBtn(tb, 'Create order', L, btnCreateOrderClick);

  lvOrders := CreateListView(tsOrders);
  lvOrders.OnCustomDrawItem := ListViewCustomDraw;
  with lvOrders.Columns.Add do begin Caption := 'Order ID'; Width := 65; end;
  with lvOrders.Columns.Add do begin Caption := 'Reference'; Width := 90; end;
  with lvOrders.Columns.Add do begin Caption := 'Customer'; Width := 120; end;
  with lvOrders.Columns.Add do begin Caption := 'Status'; Width := 85; end;
  with lvOrders.Columns.Add do begin Caption := 'Priority'; Width := 70; end;
  with lvOrders.Columns.Add do begin Caption := 'Progress'; Width := 65; end;
  with lvOrders.Columns.Add do begin Caption := 'Due Date'; Width := 85; end;
  with lvOrders.Columns.Add do begin Caption := 'Assigned'; Width := 100; end;
end;

procedure TMainForm.BuildProductPage;
var
  tb: TPanel;
  L: Integer;
begin
  tb := CreateToolbar(tsProducts, $00F8F8F8);
  L := 12;
  CreateToolBtn(tb, 'Add product', L, btnAddProductClick);
  CreateToolBtn(tb, 'Edit', L, btnEditProductClick);
  CreateToolBtn(tb, 'Duplicate', L, btnDuplicateProductClick);
  CreateToolBtn(tb, 'Delete', L, btnDeleteProductClick);

  lvProducts := CreateListView(tsProducts);
  lvProducts.OnDblClick := lvProductsDblClick;
  lvProducts.OnCustomDrawItem := ListViewCustomDraw;
  with lvProducts.Columns.Add do begin Caption := 'Code'; Width := 90; end;
  with lvProducts.Columns.Add do begin Caption := 'Description'; Width := 180; end;
  with lvProducts.Columns.Add do begin Caption := 'Type'; Width := 70; end;
  with lvProducts.Columns.Add do begin Caption := 'Material'; Width := 80; end;
  with lvProducts.Columns.Add do begin Caption := 'Price'; Width := 75; end;
  with lvProducts.Columns.Add do begin Caption := 'Dimensions'; Width := 100; end;
  with lvProducts.Columns.Add do begin Caption := 'Stock'; Width := 55; end;
  with lvProducts.Columns.Add do begin Caption := 'Active'; Width := 50; end;
end;

procedure TMainForm.BuildReportPage;
var
  tb: TPanel;
  L: Integer;
begin
  tb := CreateToolbar(tsReports, $00F8F8F8);
  L := 12;
  CreateToolBtn(tb, 'Summary', L, btnRunSummaryClick);
  CreateToolBtn(tb, 'Low Stock', L, btnRunLowStockClick);
  CreateToolBtn(tb, 'Quote Analysis', L, btnRunQuoteReportClick);

  memReport := TMemo.Create(tsReports);
  memReport.Parent := tsReports;
  memReport.Align := alClient;
  memReport.ReadOnly := True;
  memReport.ScrollBars := ssVertical;
  memReport.Font.Name := 'Consolas';
  memReport.Font.Size := 10;
  memReport.Color := clWhite;
end;

procedure TMainForm.BuildActivityPage;
var
  tb: TPanel;
begin
  tb := CreateToolbar(tsActivity, $00F8F8F8);
  with TLabel.Create(tb) do begin Parent := tb; Left := 16; Top := 16;
    Caption := 'Application Activity Log'; Font.Name := 'Segoe UI';
    Font.Size := 11; Font.Style := [fsBold]; Font.Color := $00444444; end;

  lvActivity := CreateListView(tsActivity);
  lvActivity.OnCustomDrawItem := ListViewCustomDraw;
  with lvActivity.Columns.Add do begin Caption := 'Time'; Width := 140; end;
  with lvActivity.Columns.Add do begin Caption := 'User'; Width := 100; end;
  with lvActivity.Columns.Add do begin Caption := 'Category'; Width := 80; end;
  with lvActivity.Columns.Add do begin Caption := 'Action'; Width := 160; end;
  with lvActivity.Columns.Add do begin Caption := 'Detail'; Width := 300; end;
end;

procedure TMainForm.BuildSettingsPage;
var
  pnl: TPanel;
  grp: TGroupBox;

  function AddGroup(const ACaption: string; ATop, AHeight: Integer): TGroupBox;
  begin
    Result := TGroupBox.Create(pnl);
    Result.Parent := pnl;
    Result.Left := 20;
    Result.Top := ATop;
    Result.Width := 500;
    Result.Height := AHeight;
    Result.Caption := ' ' + ACaption + ' ';
    Result.Color := clWhite;
    Result.ParentBackground := False;
    Result.Font.Name := 'Segoe UI';
    Result.Font.Size := 9;
  end;

  function AddLabelEdit(AParent: TWinControl; const ALbl, ADefault: string;
    ATop: Integer): TEdit;
  begin
    with TLabel.Create(AParent) do begin Parent := AParent; Left := 20; Top := ATop + 4;
      Caption := ALbl; Font.Name := 'Segoe UI'; Font.Size := 9; end;
    Result := TEdit.Create(AParent);
    Result.Parent := AParent;
    Result.Left := 160;
    Result.Top := ATop;
    Result.Width := 300;
    Result.Height := 24;
    Result.Text := ADefault;
    Result.Font.Name := 'Segoe UI';
    Result.Font.Size := 9;
  end;

var
  Btn: TButton;
begin
  pnl := TPanel.Create(tsSettings);
  pnl.Parent := tsSettings;
  pnl.Align := alClient;
  pnl.BevelOuter := bvNone;
  pnl.Color := $00F0F0F0;
  pnl.ParentBackground := False;

  grp := AddGroup('Company Information', 20, 120);
  AddLabelEdit(grp, 'Company name:', 'V6 POC Ltd', 28);
  AddLabelEdit(grp, 'Phone:', '+64 9 555 0100', 60);
  AddLabelEdit(grp, 'Email:', 'info@v6poc.example.com', 92);

  grp := AddGroup('Defaults', 156, 100);
  AddLabelEdit(grp, 'Default tax rate %:', '15', 30);
  AddLabelEdit(grp, 'Lead time (days):', '7', 64);

  grp := AddGroup('User Interface', 272, 70);
  with TCheckBox.Create(grp) do begin Parent := grp; Left := 20; Top := 32;
    Width := 150; Caption := 'Show grid lines'; Checked := True; end;
  with TCheckBox.Create(grp) do begin Parent := grp; Left := 200; Top := 32;
    Width := 200; Caption := 'Alternating row colors'; Checked := True; end;

  Btn := TButton.Create(pnl);
  Btn.Parent := pnl;
  Btn.Left := 20;
  Btn.Top := 360;
  Btn.Width := 130;
  Btn.Height := 34;
  Btn.Caption := 'Apply Settings';
  Btn.OnClick := btnSaveSettingsClick;
end;

{ --- Navigation --- }

procedure TMainForm.btnCollapseNavClick(Sender: TObject);
begin
  SetNavExpanded(not FNavExpanded);
end;

procedure TMainForm.SetNavExpanded(AExpanded: Boolean);
const
  BTN_H = 34;
  BTN_GAP = 4;
  SECTION_GAP = 14;
  SECTION_LBL_H = 14;
var
  BtnW, BtnLeft, Y: Integer;

  procedure PlaceSection(Lbl: TLabel);
  begin
    if FNavExpanded then
    begin
      Lbl.Left := 12;
      Lbl.Top := Y;
      Lbl.Visible := True;
      Inc(Y, SECTION_LBL_H + 4);
    end
    else
      Lbl.Visible := False;
  end;

  procedure LayoutBtn(Btn: TButton; const AExpandedCap, ACollapsedCap: string);
  begin
    Btn.SetBounds(BtnLeft, Y, BtnW, BTN_H);
    if FNavExpanded then
      Btn.Caption := AExpandedCap
    else
      Btn.Caption := ACollapsedCap;
    Inc(Y, BTN_H + BTN_GAP);
  end;

begin
  FNavExpanded := AExpanded;
  pnlNavBar.DisableAlign;
  try
    if FNavExpanded then
    begin
      pnlNavBar.Width := NAV_EXPANDED_WIDTH;
      btnCollapseNav.Caption := #$AB;
      lblNavVersion.Visible := True;
      BtnW := NAV_EXPANDED_WIDTH - 12;
      BtnLeft := 6;
    end
    else
    begin
      pnlNavBar.Width := NAV_COLLAPSED_WIDTH;
      btnCollapseNav.Caption := #$BB;
      lblNavVersion.Visible := False;
      BtnW := NAV_COLLAPSED_WIDTH - 8;
      BtnLeft := 4;
    end;

    Y := 6;
    PlaceSection(lblNavSection1);
    LayoutBtn(btnNavQuotes,    '  Quotes',    'Q');
    LayoutBtn(btnNavOrders,    '  Orders',    'O');
    LayoutBtn(btnNavProducts,  '  Products',  'P');

    if FNavExpanded then Inc(Y, SECTION_GAP);
    PlaceSection(lblNavSection2);
    LayoutBtn(btnNavCustomers, '  Customers', 'C');
    LayoutBtn(btnNavReports,   '  Reports',   'R');
    LayoutBtn(btnNavActivity,  '  Activity',  'A');

    if FNavExpanded then Inc(Y, SECTION_GAP);
    PlaceSection(lblNavSection3);
    LayoutBtn(btnNavSettings,  '  Settings',  'S');
  finally
    pnlNavBar.EnableAlign;
  end;
  btnCollapseNav.Left := pnlNavBar.Width - btnCollapseNav.Width - 6;
  lblNavTitle.Visible := FNavExpanded;
end;

procedure TMainForm.SwitchToPage(AIndex: Integer);
var
  AllBtns: array[0..6] of TButton;
  Pages: array[0..6] of TTabSheet;
  I: Integer;
begin
  AllBtns[0] := btnNavQuotes;
  AllBtns[1] := btnNavOrders;
  AllBtns[2] := btnNavProducts;
  AllBtns[3] := btnNavCustomers;
  AllBtns[4] := btnNavReports;
  AllBtns[5] := btnNavActivity;
  AllBtns[6] := btnNavSettings;

  Pages[0] := tsQuotes;
  Pages[1] := tsOrders;
  Pages[2] := tsProducts;
  Pages[3] := tsCustomers;
  Pages[4] := tsReports;
  Pages[5] := tsActivity;
  Pages[6] := tsSettings;

  PageControl1.ActivePage := Pages[AIndex];
  for I := 0 to High(AllBtns) do
    if I = AIndex then
      AllBtns[I].Font.Style := [fsBold]
    else
      AllBtns[I].Font.Style := [];

  if AIndex = 5 then
    RefreshActivityList;
  FormResize(Self);
end;

procedure TMainForm.btnNavQuotesClick(Sender: TObject);     begin SwitchToPage(0); end;
procedure TMainForm.btnNavOrdersClick(Sender: TObject);     begin SwitchToPage(1); end;
procedure TMainForm.btnNavProductsClick(Sender: TObject);   begin SwitchToPage(2); end;
procedure TMainForm.btnNavCustomersClick(Sender: TObject);  begin SwitchToPage(3); end;
procedure TMainForm.btnNavReportsClick(Sender: TObject);    begin SwitchToPage(4); end;
procedure TMainForm.btnNavActivityClick(Sender: TObject);   begin SwitchToPage(5); end;
procedure TMainForm.btnNavSettingsClick(Sender: TObject);   begin SwitchToPage(6); end;

procedure TMainForm.mnuViewQuotesClick(Sender: TObject);    begin SwitchToPage(0); end;
procedure TMainForm.mnuViewOrdersClick(Sender: TObject);    begin SwitchToPage(1); end;
procedure TMainForm.mnuViewProductsClick(Sender: TObject);  begin SwitchToPage(2); end;
procedure TMainForm.mnuViewCustomersClick(Sender: TObject); begin SwitchToPage(3); end;

{ --- Data Refresh --- }

procedure TMainForm.RefreshCustomerList;
var
  I: Integer;
  C: TCustomer;
  Item: TListItem;
begin
  lvCustomers.Items.BeginUpdate;
  try
    lvCustomers.Items.Clear;
    for I := 0 to FCustomerManager.GetCustomerCount - 1 do
    begin
      C := FCustomerManager.GetCustomerByIndex(I);
      Item := lvCustomers.Items.Add;
      Item.Caption := IntToStr(C.CustomerID);
      Item.SubItems.Add(C.Name);
      Item.SubItems.Add(C.Email);
      Item.SubItems.Add(C.Phone);
    end;
  finally
    lvCustomers.Items.EndUpdate;
  end;
end;

procedure TMainForm.RefreshQuoteList;
const
  StatusNames: array[TQuoteStatus] of string = ('Pending','Approved','Rejected','Completed');
var
  I: Integer;
  Q: TQuote;
  Item: TListItem;
begin
  lvQuotes.Items.BeginUpdate;
  try
    lvQuotes.Items.Clear;
    for I := 0 to FQuoteManager.GetQuoteCount - 1 do
    begin
      Q := FQuoteManager.GetQuoteByIndex(I);
      Item := lvQuotes.Items.Add;
      Item.Caption := IntToStr(Q.QuoteID);
      Item.SubItems.Add(CustomerDisplayName(Q.CustomerID));
      Item.SubItems.Add(Q.Reference);
      Item.SubItems.Add(DateToStr(Q.QuoteDate));
      Item.SubItems.Add(StatusNames[Q.Status]);
      Item.SubItems.Add(IntToStr(Q.Items.Count));
      Item.SubItems.Add(CurrToStr(Q.GetGrandTotal));
    end;
  finally
    lvQuotes.Items.EndUpdate;
  end;
end;

procedure TMainForm.RefreshOrderList;
const
  OrdStatus: array[TOrderStatus] of string = ('New','In Progress','On Hold','Completed','Cancelled');
  OrdPriority: array[TOrderPriority] of string = ('Low','Normal','High','Urgent');
var
  I: Integer;
  O: TOrder;
  Item: TListItem;
begin
  lvOrders.Items.BeginUpdate;
  try
    lvOrders.Items.Clear;
    for I := 0 to FOrderManager.GetOrderCount - 1 do
    begin
      O := FOrderManager.GetOrderByIndex(I);
      Item := lvOrders.Items.Add;
      Item.Caption := IntToStr(O.OrderID);
      Item.SubItems.Add(O.OrderRef);
      Item.SubItems.Add(CustomerDisplayName(O.CustomerID));
      Item.SubItems.Add(OrdStatus[O.Status]);
      Item.SubItems.Add(OrdPriority[O.Priority]);
      Item.SubItems.Add(IntToStr(O.ProgressPercent) + '%');
      Item.SubItems.Add(DateToStr(O.DueDate));
      Item.SubItems.Add(O.AssignedTo);
    end;
  finally
    lvOrders.Items.EndUpdate;
  end;
end;

procedure TMainForm.RefreshProductList;
const
  TypeNames: array[TProductType] of string = ('Window', 'Door', 'Accessory');
  MatNames: array[TProductMaterial] of string = ('Aluminium', 'Timber', 'uPVC', 'Composite', 'Steel');
var
  I: Integer;
  P: TProduct;
  Item: TListItem;
begin
  lvProducts.Items.BeginUpdate;
  try
    lvProducts.Items.Clear;
    for I := 0 to FProductCatalog.GetProductCount - 1 do
    begin
      P := FProductCatalog.GetProductByIndex(I);
      Item := lvProducts.Items.Add;
      Item.Caption := P.ProductCode;
      Item.SubItems.Add(P.Description);
      Item.SubItems.Add(TypeNames[P.ProductType]);
      Item.SubItems.Add(MatNames[P.Material]);
      Item.SubItems.Add(CurrToStr(P.BasePrice));
      Item.SubItems.Add(Format('%.0f x %.0f', [P.Width, P.Height]));
      Item.SubItems.Add(IntToStr(P.StockQty));
      if P.Active then Item.SubItems.Add('Yes') else Item.SubItems.Add('No');
    end;
  finally
    lvProducts.Items.EndUpdate;
  end;
end;

procedure TMainForm.RefreshActivityList;
var
  I: Integer;
  E: TActivityEntry;
  Item: TListItem;
begin
  lvActivity.Items.BeginUpdate;
  try
    lvActivity.Items.Clear;
    for I := 0 to GlobalActivityLog.EntryCount - 1 do
    begin
      E := GlobalActivityLog.GetEntry(I);
      Item := lvActivity.Items.Add;
      Item.Caption := FormatDateTime('yyyy-mm-dd hh:nn:ss', E.Timestamp);
      Item.SubItems.Add(E.UserName);
      Item.SubItems.Add(TActivityLog.CategoryName(E.Category));
      Item.SubItems.Add(E.Action);
      Item.SubItems.Add(E.Detail);
    end;
  finally
    lvActivity.Items.EndUpdate;
  end;
end;

{ --- Sample Data --- }

procedure TMainForm.InitializeSampleData;
var
  Q: TQuote;
  P: TProduct;
  O: TOrder;
begin
  FCustomerManager.AddCustomer('John Smith', 'john@email.com', '555-0101', '123 Main St');
  FCustomerManager.AddCustomer('Jane Doe', 'jane@email.com', '555-0102', '456 Oak Ave');
  FCustomerManager.AddCustomer('Bob Wilson', 'bob@email.com', '555-0103', '789 Pine Rd');
  FCustomerManager.GetCustomer(2).TaxExempt := True;

  P := FProductCatalog.AddProduct('WIN-001', 'Standard Casement Window', ptWindow, 250.00, 1200, 1200);
  P.Material := pmAluminium; P.GlassType := gtDoubleGlazed; P.Color := 'White';
  P.Supplier := 'GlassWorks Ltd'; P.StockQty := 15; P.MinOrderQty := 5; P.Weight := 28.5;

  P := FProductCatalog.AddProduct('WIN-002', 'Large Fixed Window', ptWindow, 350.00, 1500, 1500);
  P.Material := pmAluminium; P.GlassType := gtDoubleGlazed; P.Color := 'Silver';
  P.Supplier := 'GlassWorks Ltd'; P.StockQty := 8; P.MinOrderQty := 3; P.Weight := 42.0;

  P := FProductCatalog.AddProduct('WIN-003', 'Timber Awning Window', ptWindow, 480.00, 900, 600);
  P.Material := pmTimber; P.GlassType := gtDoubleGlazed; P.Color := 'Natural Oak';
  P.Supplier := 'TimberFrame Co'; P.StockQty := 3; P.MinOrderQty := 5; P.LeadTimeDays := 14; P.Weight := 18.0;

  P := FProductCatalog.AddProduct('DOOR-001', 'Entry Door - Solid Panel', ptDoor, 750.00, 900, 2100);
  P.Material := pmTimber; P.GlassType := gtNone; P.Color := 'Dark Walnut';
  P.Supplier := 'DoorMaster NZ'; P.StockQty := 6; P.MinOrderQty := 2; P.Weight := 55.0;

  P := FProductCatalog.AddProduct('DOOR-002', 'Sliding Door 3-Panel', ptDoor, 1200.00, 1800, 2100);
  P.Material := pmAluminium; P.GlassType := gtDoubleGlazed; P.Color := 'Charcoal';
  P.Supplier := 'GlassWorks Ltd'; P.StockQty := 2; P.MinOrderQty := 2; P.LeadTimeDays := 14; P.Weight := 95.0;

  P := FProductCatalog.AddProduct('ACC-001', 'Window Handle - Locking', ptAccessory, 35.00, 0, 0);
  P.Material := pmAluminium; P.GlassType := gtNone; P.Color := 'Satin Chrome';
  P.Supplier := 'Hardware Direct'; P.StockQty := 50; P.MinOrderQty := 20; P.Weight := 0.25;

  P := FProductCatalog.AddProduct('ACC-002', 'Door Closer - Overhead', ptAccessory, 120.00, 0, 0);
  P.Material := pmSteel; P.GlassType := gtNone; P.Color := 'Silver';
  P.Supplier := 'Hardware Direct'; P.StockQty := 12; P.MinOrderQty := 5; P.Weight := 2.8;

  Q := FQuoteManager.CreateQuote(1);
  Q.Reference := 'POC-1001'; Q.SiteName := 'Northridge'; Q.SiteAddress := '12 River Rd';
  Q.TaxRatePercent := 15;
  Q.AddItem('Standard Casement Window', 3, 250.00, 1, 1200, 1200, qltProduct, 10, True);
  Q.AddItem('Entry Door - Solid Panel', 1, 750.00, 4, 900, 2100, qltProduct, 0, True);
  Q.AddItem('Promo discount', 1, 50, 0, 0, 0, qltDiscount, 0, True);

  Q := FQuoteManager.CreateQuote(2);
  Q.Reference := 'POC-1002'; Q.Status := qsApproved; Q.TaxExempt := True;
  Q.AddItem('Large Fixed Window', 2, 350.00, 2, 1500, 1500, qltProduct, 0, True);
  Q.AddItem('Freight to site', 1, 85, 0, 0, 0, qltFreight, 0, False);

  O := FOrderManager.CreateOrder(2, 2);
  O.Status := osInProgress; O.Priority := opHigh;
  O.AssignedTo := 'Workshop A'; O.ProgressPercent := 45;
  O.DueDate := IncDay(Now, 5);

  O := FOrderManager.CreateOrder(1, 1);
  O.Status := osNew; O.Priority := opNormal;
  O.AssignedTo := 'Workshop B'; O.ProgressPercent := 0;
  O.DueDate := IncDay(Now, 12);

  GlobalActivityLog.Log(acSystem, 'Application started', 'V6 POC initialized');
  GlobalActivityLog.Log(acCustomer, 'Sample data loaded', '3 customers created');
  GlobalActivityLog.Log(acProduct, 'Catalog populated', '7 products loaded');
  GlobalActivityLog.Log(acQuote, 'Quotes created', '2 sample quotes with line items');
  GlobalActivityLog.Log(acOrder, 'Orders created', '2 manufacturing orders from quotes');

  RefreshCustomerList;
  RefreshQuoteList;
  RefreshProductList;
  RefreshOrderList;
end;

{ --- Customer Actions --- }

procedure TMainForm.btnAddCustomerClick(Sender: TObject);
var
  C: TCustomer;
begin
  C := FCustomerManager.AddCustomer;
  if TCustomerDetailForm.Execute(C, True) then
  begin
    GlobalActivityLog.Log(acCustomer, 'Customer created', C.Name);
    RefreshCustomerList; UpdateStatusBar;
  end
  else
    FCustomerManager.DeleteCustomer(C.CustomerID);
end;

procedure TMainForm.btnEditCustomerClick(Sender: TObject);
var
  C: TCustomer;
begin
  if lvCustomers.Selected = nil then Exit;
  C := FCustomerManager.GetCustomer(StrToInt(lvCustomers.Selected.Caption));
  if Assigned(C) and TCustomerDetailForm.Execute(C, False) then
  begin
    GlobalActivityLog.Log(acCustomer, 'Customer updated', C.Name);
    RefreshCustomerList;
  end;
end;

procedure TMainForm.btnDeleteCustomerClick(Sender: TObject);
begin
  if lvCustomers.Selected = nil then Exit;
  if MessageDlg('Delete this customer?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    GlobalActivityLog.Log(acCustomer, 'Customer deleted', 'ID ' + lvCustomers.Selected.Caption);
    FCustomerManager.DeleteCustomer(StrToInt(lvCustomers.Selected.Caption));
    RefreshCustomerList; UpdateStatusBar;
  end;
end;

procedure TMainForm.lvCustomersDblClick(Sender: TObject);
begin
  btnEditCustomerClick(Sender);
end;

{ --- Quote Actions --- }

procedure TMainForm.btnCreateQuoteClick(Sender: TObject);
var
  Q: TQuote;
begin
  if FCustomerManager.GetCustomerCount = 0 then
  begin
    ShowMessage('Add a customer first.');
    Exit;
  end;

  Q := FQuoteManager.CreateQuote(
    FCustomerManager.GetCustomerByIndex(0).CustomerID);
  Q.Reference := Format('QTE-%4.4d', [Q.QuoteID]);

  if Tv6QuoteEditor.CreateNewQuote(Q, FCustomerManager, FProductCatalog) then
  begin
    GlobalActivityLog.Log(acQuote, 'Quote created',
      Q.Reference + ' for ' + CustomerDisplayName(Q.CustomerID));
    RefreshQuoteList;
    UpdateStatusBar;
  end
  else
  begin
    FQuoteManager.DeleteQuote(Q.QuoteID);
  end;
end;

procedure TMainForm.btnViewQuoteClick(Sender: TObject);
var
  Q: TQuote;
begin
  if lvQuotes.Selected = nil then begin ShowMessage('Select a quote.'); Exit; end;
  Q := FQuoteManager.GetQuote(StrToIntDef(lvQuotes.Selected.Caption, 0));
  if not Assigned(Q) then Exit;
  if Tv6QuoteEditor.OpenQuote(Q, CustomerDisplayName(Q.CustomerID), FProductCatalog) then
  begin
    GlobalActivityLog.Log(acQuote, 'Quote edited', Q.Reference);
    RefreshQuoteList; UpdateStatusBar;
  end;
end;

procedure TMainForm.btnDeleteQuoteClick(Sender: TObject);
begin
  if lvQuotes.Selected = nil then Exit;
  if MessageDlg('Delete this quote?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    GlobalActivityLog.Log(acQuote, 'Quote deleted', 'ID ' + lvQuotes.Selected.Caption);
    FQuoteManager.DeleteQuote(StrToIntDef(lvQuotes.Selected.Caption, 0));
    RefreshQuoteList; UpdateStatusBar;
  end;
end;

procedure TMainForm.lvQuotesDblClick(Sender: TObject);
begin
  btnViewQuoteClick(Sender);
end;

{ --- Order Actions --- }

procedure TMainForm.btnCreateOrderClick(Sender: TObject);
var
  Q: TQuote;
  O: TOrder;
begin
  if lvQuotes.Selected = nil then
  begin
    ShowMessage('Select a quote from the Quotes page first, then create an order.');
    Exit;
  end;
  Q := FQuoteManager.GetQuote(StrToIntDef(lvQuotes.Selected.Caption, 0));
  if not Assigned(Q) then Exit;
  O := FOrderManager.CreateOrder(Q.QuoteID, Q.CustomerID);
  O.AssignedTo := 'Unassigned';
  GlobalActivityLog.Log(acOrder, 'Order created', O.OrderRef + ' from quote ' + Q.Reference);
  RefreshOrderList; UpdateStatusBar;
  ShowMessage('Order ' + O.OrderRef + ' created from quote ' + Q.Reference);
end;

{ --- Product Actions --- }

procedure TMainForm.btnAddProductClick(Sender: TObject);
var
  P: TProduct;
begin
  P := FProductCatalog.AddProduct;
  if TProductDetailForm.Execute(P, True) then
  begin
    GlobalActivityLog.Log(acProduct, 'Product added', P.ProductCode + ' - ' + P.Description);
    RefreshProductList; UpdateStatusBar;
  end
  else
    FProductCatalog.DeleteProduct(P.ProductID);
end;

procedure TMainForm.btnEditProductClick(Sender: TObject);
var
  P: TProduct;
begin
  if lvProducts.Selected = nil then begin ShowMessage('Select a product.'); Exit; end;
  P := FProductCatalog.FindProductByCode(lvProducts.Selected.Caption);
  if Assigned(P) and TProductDetailForm.Execute(P, False) then
  begin
    GlobalActivityLog.Log(acProduct, 'Product updated', P.ProductCode);
    RefreshProductList;
  end;
end;

procedure TMainForm.btnDuplicateProductClick(Sender: TObject);
var
  Src, Dup: TProduct;
begin
  if lvProducts.Selected = nil then begin ShowMessage('Select a product.'); Exit; end;
  Src := FProductCatalog.FindProductByCode(lvProducts.Selected.Caption);
  if not Assigned(Src) then Exit;
  Dup := FProductCatalog.AddProduct;
  Dup.ProductCode := Src.ProductCode + '-COPY';
  Dup.Description := Src.Description + ' (copy)';
  Dup.ProductType := Src.ProductType; Dup.BasePrice := Src.BasePrice;
  Dup.Width := Src.Width; Dup.Height := Src.Height;
  Dup.Material := Src.Material; Dup.GlassType := Src.GlassType;
  Dup.Color := Src.Color; Dup.Supplier := Src.Supplier;
  Dup.MinOrderQty := Src.MinOrderQty; Dup.LeadTimeDays := Src.LeadTimeDays;
  Dup.Weight := Src.Weight; Dup.Notes := 'Duplicated from ' + Src.ProductCode;
  if TProductDetailForm.Execute(Dup, True) then
  begin
    GlobalActivityLog.Log(acProduct, 'Product duplicated', Dup.ProductCode + ' from ' + Src.ProductCode);
    RefreshProductList; UpdateStatusBar;
  end
  else
    FProductCatalog.DeleteProduct(Dup.ProductID);
end;

procedure TMainForm.btnDeleteProductClick(Sender: TObject);
var
  P: TProduct;
begin
  if lvProducts.Selected = nil then Exit;
  if MessageDlg('Delete this product?', mtConfirmation, [mbYes, mbNo], 0) <> mrYes then Exit;
  P := FProductCatalog.FindProductByCode(lvProducts.Selected.Caption);
  if Assigned(P) then
  begin
    GlobalActivityLog.Log(acProduct, 'Product deleted', P.ProductCode);
    FProductCatalog.DeleteProduct(P.ProductID);
    RefreshProductList; UpdateStatusBar;
  end;
end;

procedure TMainForm.lvProductsDblClick(Sender: TObject);
begin
  btnEditProductClick(Sender);
end;

{ --- Reports --- }

procedure TMainForm.btnRunSummaryClick(Sender: TObject);
var
  I: Integer;
  TotalVal: Currency;
  ActiveOrd: TList<TOrder>;
  LowStock: TList<TProduct>;
begin
  memReport.Lines.Clear;
  memReport.Lines.Add('================================================================');
  memReport.Lines.Add('  BUSINESS SUMMARY            ' + FormatDateTime('yyyy-mm-dd hh:nn', Now));
  memReport.Lines.Add('================================================================');
  memReport.Lines.Add('');
  memReport.Lines.Add(Format('  Customers:       %d', [FCustomerManager.GetCustomerCount]));
  memReport.Lines.Add(Format('  Products:        %d', [FProductCatalog.GetProductCount]));
  memReport.Lines.Add(Format('  Quotes:          %d', [FQuoteManager.GetQuoteCount]));
  memReport.Lines.Add(Format('  Orders:          %d', [FOrderManager.GetOrderCount]));
  memReport.Lines.Add('');
  TotalVal := 0;
  for I := 0 to FQuoteManager.GetQuoteCount - 1 do
    TotalVal := TotalVal + FQuoteManager.GetQuoteByIndex(I).GetGrandTotal;
  memReport.Lines.Add(Format('  Total quote value:    %s', [CurrToStr(TotalVal)]));
  ActiveOrd := FOrderManager.GetActiveOrders;
  try memReport.Lines.Add(Format('  Active orders:        %d', [ActiveOrd.Count]));
  finally ActiveOrd.Free; end;
  LowStock := FProductCatalog.GetLowStockProducts;
  try memReport.Lines.Add(Format('  Low stock alerts:     %d', [LowStock.Count]));
  finally LowStock.Free; end;
  memReport.Lines.Add('');
  memReport.Lines.Add('================================================================');
end;

procedure TMainForm.btnRunLowStockClick(Sender: TObject);
var
  LowStock: TList<TProduct>;
  P: TProduct;
  I: Integer;
begin
  memReport.Lines.Clear;
  memReport.Lines.Add('================================================================');
  memReport.Lines.Add('  LOW STOCK REPORT            ' + FormatDateTime('yyyy-mm-dd hh:nn', Now));
  memReport.Lines.Add('================================================================');
  memReport.Lines.Add('');
  memReport.Lines.Add(Format('  %-12s %-24s %8s %8s  %-14s', ['Code','Description','Stock','MinOrd','Supplier']));
  memReport.Lines.Add('  ' + StringOfChar('-', 72));
  LowStock := FProductCatalog.GetLowStockProducts;
  try
    for I := 0 to LowStock.Count - 1 do
    begin
      P := LowStock[I];
      memReport.Lines.Add(Format('  %-12s %-24s %8d %8d  %-14s',
        [P.ProductCode, P.Description, P.StockQty, P.MinOrderQty, P.Supplier]));
    end;
    memReport.Lines.Add('');
    memReport.Lines.Add(Format('  Total: %d items need reorder', [LowStock.Count]));
  finally
    LowStock.Free;
  end;
  memReport.Lines.Add('================================================================');
end;

procedure TMainForm.btnRunQuoteReportClick(Sender: TObject);
const
  SNames: array[TQuoteStatus] of string = ('Pending','Approved','Rejected','Completed');
var
  I: Integer;
  Q: TQuote;
begin
  memReport.Lines.Clear;
  memReport.Lines.Add('================================================================');
  memReport.Lines.Add('  QUOTE ANALYSIS              ' + FormatDateTime('yyyy-mm-dd hh:nn', Now));
  memReport.Lines.Add('================================================================');
  memReport.Lines.Add('');
  memReport.Lines.Add(Format('  %-6s %-12s %-14s %-10s %6s %12s', ['ID','Reference','Customer','Status','Items','Total']));
  memReport.Lines.Add('  ' + StringOfChar('-', 66));
  for I := 0 to FQuoteManager.GetQuoteCount - 1 do
  begin
    Q := FQuoteManager.GetQuoteByIndex(I);
    memReport.Lines.Add(Format('  %-6d %-12s %-14s %-10s %6d %12s', [
      Q.QuoteID, Q.Reference, CustomerDisplayName(Q.CustomerID),
      SNames[Q.Status], Q.Items.Count, CurrToStr(Q.GetGrandTotal)]));
  end;
  memReport.Lines.Add('');
  memReport.Lines.Add('================================================================');
end;

{ --- Settings --- }

procedure TMainForm.btnSaveSettingsClick(Sender: TObject);
begin
  GlobalActivityLog.Log(acSystem, 'Settings updated', 'User applied new settings');
  ShowMessage('Settings applied.');
end;

{ --- Helpers --- }

function TMainForm.CustomerDisplayName(CustomerID: Integer): string;
var
  C: TCustomer;
begin
  C := FCustomerManager.GetCustomer(CustomerID);
  if Assigned(C) then Result := C.Name else Result := '(Unknown)';
end;

procedure TMainForm.UpdateStatusBar;
begin
  StatusBar1.Panels[0].Text := Format('V6 POC  v%s', [TSTCoreUtils.GetApplicationVersion]);
  StatusBar1.Panels[1].Text := 'User: ' + TSTCoreUtils.GetUserName;
  StatusBar1.Panels[2].Text := Format('Customers %d | Products %d | Quotes %d | Orders %d',
    [FCustomerManager.GetCustomerCount, FProductCatalog.GetProductCount,
     FQuoteManager.GetQuoteCount, FOrderManager.GetOrderCount]);
  StatusBar1.Panels[3].Text := FormatDateTime('ddd dd mmm hh:nn', Now);
end;

procedure TMainForm.Exit1Click(Sender: TObject);
begin
  Close;
end;

procedure TMainForm.About1Click(Sender: TObject);
begin
  ShowMessage('V6 POC Application'#13#10 +
    'Version: ' + TSTCoreUtils.GetApplicationVersion + #13#10#13#10 +
    'Window and Door Management System'#13#10 +
    'Quotes | Orders | Products | Customers'#13#10 +
    'Reports | Activity Log | Settings'#13#10#13#10 +
    'POC using default Delphi VCL components only');
end;

end.
