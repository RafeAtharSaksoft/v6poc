//Summary
//  Quote line-item editor (POC analogue of V6.UI.QuoteEditor / TQuoteDlg)
//
//Compiler
//  Delphi
//
//Namespace
//  V6
//
//Description
//  Quote & site header, tax, validity, product and manual lines, line discounts,
//  and subtotal / tax / grand totals. Edits buffered until OK (see FEditLines).
//
//Copyright
//  (c) POC Implementation
unit V6.Quote.Detail.Form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.Generics.Collections, System.UITypes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls,
  V6.Core.Quote, V6.Core.Product;

type
  TQuoteDetailForm = class(TForm)
    pnlTop: TPanel;
    GroupHeader: TGroupBox;
    lblQuoteId: TLabel;
    lblCustomerCap: TLabel;
    cmbCustomer: TComboBox;
    lblReferenceCap: TLabel;
    edtReference: TEdit;
    lblNotesCap: TLabel;
    memoNotes: TMemo;
    lblStatusCap: TLabel;
    cmbStatus: TComboBox;
    lblTaxCap: TLabel;
    edtTaxRate: TEdit;
    chkTaxExempt: TCheckBox;
    lblValidCap: TLabel;
    dtpValidUntil: TDateTimePicker;
    lblSiteNameCap: TLabel;
    edtSiteName: TEdit;
    lblSiteAddrCap: TLabel;
    memoSiteAddress: TMemo;
    pnlProductRow: TPanel;
    lblProductCap: TLabel;
    lblQtyCap: TLabel;
    cmbProduct: TComboBox;
    edtQty: TEdit;
    btnAddFromProduct: TButton;
    pnlDiscRow: TPanel;
    lblLineDiscCap: TLabel;
    edtLineDiscPct: TEdit;
    btnApplyLineDisc: TButton;
    grpManual: TGroupBox;
    lblManType: TLabel;
    lblManDesc: TLabel;
    lblManQty: TLabel;
    lblManPrice: TLabel;
    cmbManualKind: TComboBox;
    edtManualDesc: TEdit;
    edtManualQty: TEdit;
    edtManualPrice: TEdit;
    chkManualTaxable: TCheckBox;
    btnAddManualLine: TButton;
    lvLines: TListView;
    PanelBottom: TPanel;
    lblSubCap: TLabel;
    lblSubVal: TLabel;
    lblTaxAmtCap: TLabel;
    lblTaxVal: TLabel;
    lblGrandCap: TLabel;
    lblGrandTotal: TLabel;
    btnRemoveLine: TButton;
    btnOK: TButton;
    btnCancel: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnAddFromProductClick(Sender: TObject);
    procedure btnRemoveLineClick(Sender: TObject);
    procedure btnAddManualLineClick(Sender: TObject);
    procedure btnApplyLineDiscClick(Sender: TObject);
    procedure TaxControlsChanged(Sender: TObject);
  private
    FQuote: TQuote;
    FProductCatalog: TProductCatalog;
    FEditLines: TObjectList<TQuoteItem>;
    FIsNewQuote: Boolean;
    procedure ReloadProductCombo;
    procedure RefreshLineList;
    procedure RefreshTotals;
    function SelectedItem: TQuoteItem;
    function StatusFromCombo: TQuoteStatus;
    procedure StatusToCombo(AStatus: TQuoteStatus);
    procedure ApplyEditsToQuote;
    function ManualKindToLineType(Index: Integer): TQuoteLineType;
    function LineTypeDisplayName(const T: TQuoteLineType): string;
    function ParseTaxRate: Double;
    function SelectedCustomerID: Integer;
  public
    class function Execute(AQuote: TQuote; const ACustomerCaption: string;
      AProductCatalog: TProductCatalog): Boolean; overload;
    class function ExecuteNew(AQuote: TQuote; ACustomerMgr: TObject;
      AProductCatalog: TProductCatalog): Boolean;
  end;

implementation

{$R *.dfm}

uses
  System.Math,
  System.DateUtils,
  V6.BL.Frame.Dimensions,
  V6.BL.Pricing,
  V6.Core.Customer;

procedure TQuoteDetailForm.FormCreate(Sender: TObject);
begin
  FEditLines := nil;
  lvLines.ViewStyle := vsReport;
  lvLines.RowSelect := True;
  lvLines.ReadOnly := True;
  edtTaxRate.OnChange := TaxControlsChanged;
  chkTaxExempt.OnClick := TaxControlsChanged;
end;

procedure TQuoteDetailForm.FormDestroy(Sender: TObject);
begin
  if Assigned(FEditLines) then
    FEditLines.Free;
end;

procedure TQuoteDetailForm.FormResize(Sender: TObject);
var
  I, UsedWidth: Integer;
begin
  if lvLines.Columns.Count = 0 then
    Exit;
  UsedWidth := 0;
  for I := 0 to lvLines.Columns.Count - 2 do
    UsedWidth := UsedWidth + lvLines.Columns[I].Width;
  lvLines.Columns[lvLines.Columns.Count - 1].Width := lvLines.ClientWidth - UsedWidth - 4;
end;

function TQuoteDetailForm.ParseTaxRate: Double;
var
  FS: TFormatSettings;
begin
  FS := TFormatSettings.Invariant;
  Result := StrToFloatDef(Trim(edtTaxRate.Text), 15, FS);
  if Result < 0 then
    Result := 0;
  if Result > 100 then
    Result := 100;
end;

procedure TQuoteDetailForm.TaxControlsChanged(Sender: TObject);
begin
  RefreshTotals;
end;

function TQuoteDetailForm.LineTypeDisplayName(const T: TQuoteLineType): string;
begin
  case T of
    qltService: Result := 'Service';
    qltFreight: Result := 'Freight';
    qltDiscount: Result := 'Discount';
  else
    Result := 'Product';
  end;
end;

function TQuoteDetailForm.ManualKindToLineType(Index: Integer): TQuoteLineType;
begin
  case Index of
    1: Result := qltService;
    2: Result := qltFreight;
    3: Result := qltDiscount;
  else
    Result := qltProduct;
  end;
end;

procedure TQuoteDetailForm.ReloadProductCombo;
var
  I: Integer;
  P: TProduct;
begin
  cmbProduct.Items.BeginUpdate;
  try
    cmbProduct.Items.Clear;
    for I := 0 to FProductCatalog.GetProductCount - 1 do
    begin
      P := FProductCatalog.GetProductByIndex(I);
      cmbProduct.Items.AddObject(Format('%s - %s', [P.ProductCode, P.Description]), P);
    end;
  finally
    cmbProduct.Items.EndUpdate;
  end;
  if cmbProduct.Items.Count > 0 then
    cmbProduct.ItemIndex := 0;
end;

procedure TQuoteDetailForm.RefreshLineList;
var
  I: Integer;
  Line: TQuoteItem;
  Row: TListItem;
begin
  lvLines.Items.BeginUpdate;
  try
    lvLines.Items.Clear;
    if not Assigned(FEditLines) then
      Exit;
    for I := 0 to FEditLines.Count - 1 do
    begin
      Line := FEditLines[I];
      Row := lvLines.Items.Add;
      Row.Caption := LineTypeDisplayName(Line.LineType);
      Row.SubItems.Add(Line.Description);
      Row.SubItems.Add(IntToStr(Line.Quantity));
      Row.SubItems.Add(CurrToStr(Line.UnitPrice));
      Row.SubItems.Add(FormatFloat('0.#', Line.LineDiscountPercent));
      if Line.Taxable then
        Row.SubItems.Add('Y')
      else
        Row.SubItems.Add('N');
      Row.SubItems.Add(v6FormatOpeningMm(Line.WidthMm, Line.HeightMm));
      Row.SubItems.Add(CurrToStr(Line.GetTotal));
      Row.Data := Line;
    end;
  finally
    lvLines.Items.EndUpdate;
  end;
  RefreshTotals;
end;

procedure TQuoteDetailForm.RefreshTotals;
var
  L: TQuoteItem;
  Sub, TaxNet: Currency;
  Tax, Grand: Currency;
  Rate: Double;
  Exempt: Boolean;
begin
  Sub := 0;
  TaxNet := 0;
  if Assigned(FEditLines) then
    for L in FEditLines do
    begin
      Sub := Sub + L.GetTotal;
      if L.Taxable then
        TaxNet := TaxNet + L.GetTotal;
    end;
  Rate := ParseTaxRate;
  Exempt := chkTaxExempt.Checked;
  Tax := v6TaxFromTaxableNet(TaxNet, Rate, Exempt);
  Grand := v6RoundCurrency(Sub + Tax);
  lblSubVal.Caption := CurrToStr(Sub);
  lblTaxVal.Caption := CurrToStr(Tax);
  lblGrandTotal.Caption := CurrToStr(Grand);
end;

function TQuoteDetailForm.SelectedItem: TQuoteItem;
begin
  Result := nil;
  if lvLines.Selected <> nil then
    Result := TQuoteItem(lvLines.Selected.Data);
end;

function TQuoteDetailForm.StatusFromCombo: TQuoteStatus;
begin
  case cmbStatus.ItemIndex of
    1: Result := qsApproved;
    2: Result := qsRejected;
    3: Result := qsCompleted;
  else
    Result := qsPending;
  end;
end;

procedure TQuoteDetailForm.StatusToCombo(AStatus: TQuoteStatus);
begin
  case AStatus of
    qsApproved: cmbStatus.ItemIndex := 1;
    qsRejected: cmbStatus.ItemIndex := 2;
    qsCompleted: cmbStatus.ItemIndex := 3;
  else
    cmbStatus.ItemIndex := 0;
  end;
end;

function TQuoteDetailForm.SelectedCustomerID: Integer;
begin
  Result := 0;
  if cmbCustomer.ItemIndex >= 0 then
    Result := Integer(cmbCustomer.Items.Objects[cmbCustomer.ItemIndex]);
end;

procedure TQuoteDetailForm_LoadCustomers(Form: TQuoteDetailForm;
  AMgr: TCustomerManager; ASelectedID: Integer);
var
  I, Sel: Integer;
  C: TCustomer;
begin
  Form.cmbCustomer.Items.BeginUpdate;
  try
    Form.cmbCustomer.Items.Clear;
    Sel := -1;
    for I := 0 to AMgr.GetCustomerCount - 1 do
    begin
      C := AMgr.GetCustomerByIndex(I);
      Form.cmbCustomer.Items.AddObject(
        C.Name + ' (' + C.Company + ')', TObject(C.CustomerID));
      if C.CustomerID = ASelectedID then
        Sel := I;
    end;
  finally
    Form.cmbCustomer.Items.EndUpdate;
  end;
  if Sel >= 0 then
    Form.cmbCustomer.ItemIndex := Sel
  else if Form.cmbCustomer.Items.Count > 0 then
    Form.cmbCustomer.ItemIndex := 0;
end;

class function TQuoteDetailForm.Execute(AQuote: TQuote; const ACustomerCaption: string;
  AProductCatalog: TProductCatalog): Boolean;
var
  Form: TQuoteDetailForm;
  I: Integer;
  FS: TFormatSettings;
begin
  FS := TFormatSettings.Invariant;
  Form := TQuoteDetailForm.Create(nil);
  try
    Form.FQuote := AQuote;
    Form.FProductCatalog := AProductCatalog;
    Form.FIsNewQuote := False;
    Form.FEditLines := TObjectList<TQuoteItem>.Create(True);
    for I := 0 to AQuote.Items.Count - 1 do
      Form.FEditLines.Add(AQuote.Items[I].Clone);
    Form.Caption := Format('Quote %d - %s', [AQuote.QuoteID, ACustomerCaption]);
    Form.lblQuoteId.Caption := 'Quote ID: ' + IntToStr(AQuote.QuoteID);
    Form.cmbCustomer.Items.Add(ACustomerCaption);
    Form.cmbCustomer.ItemIndex := 0;
    Form.cmbCustomer.Enabled := False;
    Form.edtReference.Text := AQuote.Reference;
    Form.memoNotes.Text := AQuote.Notes;
    Form.StatusToCombo(AQuote.Status);
    Form.edtTaxRate.Text := FloatToStr(AQuote.TaxRatePercent, FS);
    Form.chkTaxExempt.Checked := AQuote.TaxExempt;
    Form.dtpValidUntil.Date := DateOf(AQuote.ValidUntil);
    Form.edtSiteName.Text := AQuote.SiteName;
    Form.memoSiteAddress.Lines.Text := AQuote.SiteAddress;
    Form.ReloadProductCombo;
    Form.edtQty.Text := '1';
    Form.cmbManualKind.ItemIndex := 0;
    Form.edtManualDesc.Clear;
    Form.edtManualQty.Text := '1';
    Form.edtManualPrice.Text := '0';
    Form.chkManualTaxable.Checked := True;
    Form.RefreshLineList;
    Form.FormResize(Form);
    Result := Form.ShowModal = mrOK;
  finally
    Form.Free;
  end;
end;

class function TQuoteDetailForm.ExecuteNew(AQuote: TQuote; ACustomerMgr: TObject;
  AProductCatalog: TProductCatalog): Boolean;
var
  Form: TQuoteDetailForm;
  FS: TFormatSettings;
begin
  FS := TFormatSettings.Invariant;
  Form := TQuoteDetailForm.Create(nil);
  try
    Form.FQuote := AQuote;
    Form.FProductCatalog := AProductCatalog;
    Form.FIsNewQuote := True;
    Form.FEditLines := TObjectList<TQuoteItem>.Create(True);
    Form.Caption := 'New Quote';
    Form.lblQuoteId.Caption := 'Quote ID: ' + IntToStr(AQuote.QuoteID);
    TQuoteDetailForm_LoadCustomers(Form, TCustomerManager(ACustomerMgr), AQuote.CustomerID);
    Form.edtReference.Text := AQuote.Reference;
    Form.memoNotes.Text := AQuote.Notes;
    Form.StatusToCombo(AQuote.Status);
    Form.edtTaxRate.Text := FloatToStr(AQuote.TaxRatePercent, FS);
    Form.chkTaxExempt.Checked := AQuote.TaxExempt;
    Form.dtpValidUntil.Date := DateOf(AQuote.ValidUntil);
    Form.edtSiteName.Text := AQuote.SiteName;
    Form.memoSiteAddress.Lines.Text := AQuote.SiteAddress;
    Form.ReloadProductCombo;
    Form.edtQty.Text := '1';
    Form.cmbManualKind.ItemIndex := 0;
    Form.edtManualDesc.Clear;
    Form.edtManualQty.Text := '1';
    Form.edtManualPrice.Text := '0';
    Form.chkManualTaxable.Checked := True;
    Form.RefreshLineList;
    Form.FormResize(Form);
    Result := Form.ShowModal = mrOK;
  finally
    Form.Free;
  end;
end;

procedure TQuoteDetailForm.ApplyEditsToQuote;
var
  I: Integer;
  FS: TFormatSettings;
  CID: Integer;
begin
  FS := TFormatSettings.Invariant;
  if FIsNewQuote then
  begin
    CID := SelectedCustomerID;
    if CID > 0 then
      FQuote.CustomerID := CID;
  end;
  FQuote.Reference := Trim(edtReference.Text);
  FQuote.Notes := memoNotes.Text;
  FQuote.Status := StatusFromCombo;
  FQuote.TaxRatePercent := ParseTaxRate;
  FQuote.TaxExempt := chkTaxExempt.Checked;
  FQuote.ValidUntil := DateOf(dtpValidUntil.Date);
  FQuote.SiteName := Trim(edtSiteName.Text);
  FQuote.SiteAddress := Trim(memoSiteAddress.Lines.Text);
  FQuote.ClearItems;
  FEditLines.OwnsObjects := False;
  try
    for I := 0 to FEditLines.Count - 1 do
      FQuote.Items.Add(FEditLines[I]);
    FEditLines.Clear;
  finally
    FEditLines.OwnsObjects := True;
  end;
end;

procedure TQuoteDetailForm.btnOKClick(Sender: TObject);
begin
  ApplyEditsToQuote;
  ModalResult := mrOK;
end;

procedure TQuoteDetailForm.btnCancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TQuoteDetailForm.btnAddFromProductClick(Sender: TObject);
var
  P: TProduct;
  Qty: Integer;
  NewLine: TQuoteItem;
begin
  if (cmbProduct.ItemIndex < 0) or (cmbProduct.Items.Count = 0) then
  begin
    ShowMessage('No products in catalog to add.');
    Exit;
  end;
  P := TProduct(cmbProduct.Items.Objects[cmbProduct.ItemIndex]);
  if not TryStrToInt(Trim(edtQty.Text), Qty) then
  begin
    ShowMessage('Enter a valid quantity.');
    Exit;
  end;
  if Qty < 1 then
    Qty := 1;
  NewLine := TQuoteItem.Create;
  NewLine.LineType := qltProduct;
  NewLine.Description := P.Description;
  NewLine.Quantity := Qty;
  NewLine.UnitPrice := P.BasePrice;
  NewLine.ProductID := P.ProductID;
  NewLine.WidthMm := P.Width;
  NewLine.HeightMm := P.Height;
  NewLine.Taxable := True;
  FEditLines.Add(NewLine);
  RefreshLineList;
end;

procedure TQuoteDetailForm.btnAddManualLineClick(Sender: TObject);
var
  NewLine: TQuoteItem;
  Qty: Integer;
  Price: Currency;
  FS: TFormatSettings;
begin
  FS := TFormatSettings.Invariant;
  if Trim(edtManualDesc.Text) = '' then
  begin
    ShowMessage('Enter a description for the manual line.');
    Exit;
  end;
  if not TryStrToInt(Trim(edtManualQty.Text), Qty) then
  begin
    ShowMessage('Invalid quantity.');
    Exit;
  end;
  if not TryStrToCurr(Trim(edtManualPrice.Text), Price, FS) then
    Price := 0;
  NewLine := TQuoteItem.Create;
  NewLine.LineType := ManualKindToLineType(cmbManualKind.ItemIndex);
  NewLine.Description := Trim(edtManualDesc.Text);
  NewLine.Quantity := Qty;
  NewLine.UnitPrice := Price;
  NewLine.Taxable := chkManualTaxable.Checked;
  FEditLines.Add(NewLine);
  RefreshLineList;
end;

procedure TQuoteDetailForm.btnApplyLineDiscClick(Sender: TObject);
var
  Line: TQuoteItem;
  Pct: Double;
  FS: TFormatSettings;
begin
  Line := SelectedItem;
  if Line = nil then
  begin
    ShowMessage('Select a line first.');
    Exit;
  end;
  if Line.LineType = qltDiscount then
  begin
    ShowMessage('Discount lines use unit price only in this POC.');
    Exit;
  end;
  FS := TFormatSettings.Invariant;
  Pct := StrToFloatDef(Trim(edtLineDiscPct.Text), 0, FS);
  Pct := Max(0, Min(90, Pct));
  Line.LineDiscountPercent := Pct;
  RefreshLineList;
end;

procedure TQuoteDetailForm.btnRemoveLineClick(Sender: TObject);
var
  Line: TQuoteItem;
begin
  Line := SelectedItem;
  if Line = nil then
  begin
    ShowMessage('Select a line to remove.');
    Exit;
  end;
  if MessageDlg('Remove this line from the quote?', mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;
  FEditLines.Remove(Line);
  RefreshLineList;
end;

end.
