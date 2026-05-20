//Summary
//  Product detail form
//
//Compiler
//  Delphi
//
//Namespace
//  V6
//
//Description
//  Full product information editor for the V6 POC catalog
//
//Copyright
//  (c) POC Implementation
unit V6.Product.Detail.Form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.UITypes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls,
  V6.Core.Product;

type
  TProductDetailForm = class(TForm)
    lblProductID: TLabel;
    grpBasic: TGroupBox;
    lblCode: TLabel;
    lblDesc: TLabel;
    lblType: TLabel;
    lblPrice: TLabel;
    lblMaterial: TLabel;
    lblColor: TLabel;
    lblGlass: TLabel;
    lblWeight: TLabel;
    edtCode: TEdit;
    edtDescription: TEdit;
    cmbType: TComboBox;
    edtPrice: TEdit;
    cmbMaterial: TComboBox;
    edtColor: TEdit;
    cmbGlass: TComboBox;
    edtWeight: TEdit;
    grpDimensions: TGroupBox;
    lblWidth: TLabel;
    lblHeight: TLabel;
    lblAreaVal: TLabel;
    edtWidth: TEdit;
    edtHeight: TEdit;
    grpStock: TGroupBox;
    lblStock: TLabel;
    lblMinOrd: TLabel;
    lblLead: TLabel;
    edtStock: TEdit;
    edtMinOrder: TEdit;
    edtLeadDays: TEdit;
    chkActive: TCheckBox;
    grpSupplier: TGroupBox;
    lblSupplier: TLabel;
    lblNotes: TLabel;
    edtSupplier: TEdit;
    edtNotes: TEdit;
    pnlBottom: TPanel;
    lblStockStatus: TLabel;
    btnOK: TButton;
    btnCancel: TButton;
    procedure btnOKClick(Sender: TObject);
  private
    FProduct: TProduct;
    FIsNew: Boolean;
    procedure LoadFromProduct;
    procedure SaveToProduct;
    function Validate: Boolean;
  public
    class function Execute(AProduct: TProduct; AIsNew: Boolean): Boolean;
  end;

implementation

{$R *.dfm}

class function TProductDetailForm.Execute(AProduct: TProduct; AIsNew: Boolean): Boolean;
var
  Form: TProductDetailForm;
begin
  Form := TProductDetailForm.Create(nil);
  try
    Form.FProduct := AProduct;
    Form.FIsNew := AIsNew;
    if AIsNew then
      Form.Caption := 'New Product'
    else
      Form.Caption := 'Edit Product - ' + AProduct.ProductCode;
    Form.LoadFromProduct;
    Result := Form.ShowModal = mrOK;
  finally
    Form.Free;
  end;
end;

procedure TProductDetailForm.LoadFromProduct;
var
  W, H: Double;
begin
  lblProductID.Caption := 'Product ID: ' + IntToStr(FProduct.ProductID);
  edtCode.Text := FProduct.ProductCode;
  edtDescription.Text := FProduct.Description;
  cmbType.ItemIndex := Ord(FProduct.ProductType);
  edtPrice.Text := CurrToStr(FProduct.BasePrice);
  cmbMaterial.ItemIndex := Ord(FProduct.Material);
  edtColor.Text := FProduct.Color;
  cmbGlass.ItemIndex := Ord(FProduct.GlassType);
  edtWeight.Text := FormatFloat('0.##', FProduct.Weight);
  edtWidth.Text := FormatFloat('0', FProduct.Width);
  edtHeight.Text := FormatFloat('0', FProduct.Height);
  edtStock.Text := IntToStr(FProduct.StockQty);
  edtMinOrder.Text := IntToStr(FProduct.MinOrderQty);
  edtLeadDays.Text := IntToStr(FProduct.LeadTimeDays);
  chkActive.Checked := FProduct.Active;
  edtSupplier.Text := FProduct.Supplier;
  edtNotes.Text := FProduct.Notes;

  W := FProduct.Width;
  H := FProduct.Height;
  if (W > 0) and (H > 0) then
    lblAreaVal.Caption := Format('%.2f m2', [(W * H) / 1000000])
  else
    lblAreaVal.Caption := '';

  if FProduct.NeedsReorder and FProduct.Active then
    lblStockStatus.Caption := 'Low stock - reorder recommended'
  else if not FProduct.Active then
    lblStockStatus.Caption := 'Product inactive'
  else
    lblStockStatus.Caption := '';
end;

function TProductDetailForm.Validate: Boolean;
begin
  Result := False;
  if Trim(edtCode.Text) = '' then
  begin
    ShowMessage('Product code is required.');
    edtCode.SetFocus;
    Exit;
  end;
  if Trim(edtDescription.Text) = '' then
  begin
    ShowMessage('Description is required.');
    edtDescription.SetFocus;
    Exit;
  end;
  if StrToCurrDef(edtPrice.Text, -1) < 0 then
  begin
    ShowMessage('Enter a valid base price (>= 0).');
    edtPrice.SetFocus;
    Exit;
  end;
  if StrToFloatDef(edtWidth.Text, -1) < 0 then
  begin
    ShowMessage('Enter a valid width (>= 0).');
    edtWidth.SetFocus;
    Exit;
  end;
  if StrToFloatDef(edtHeight.Text, -1) < 0 then
  begin
    ShowMessage('Enter a valid height (>= 0).');
    edtHeight.SetFocus;
    Exit;
  end;
  Result := True;
end;

procedure TProductDetailForm.SaveToProduct;
begin
  FProduct.ProductCode := Trim(edtCode.Text);
  FProduct.Description := Trim(edtDescription.Text);
  FProduct.ProductType := TProductType(cmbType.ItemIndex);
  FProduct.BasePrice := StrToCurrDef(edtPrice.Text, 0);
  FProduct.Material := TProductMaterial(cmbMaterial.ItemIndex);
  FProduct.Color := Trim(edtColor.Text);
  FProduct.GlassType := TGlassType(cmbGlass.ItemIndex);
  FProduct.Weight := StrToFloatDef(edtWeight.Text, 0);
  FProduct.Width := StrToFloatDef(edtWidth.Text, 0);
  FProduct.Height := StrToFloatDef(edtHeight.Text, 0);
  FProduct.StockQty := StrToIntDef(edtStock.Text, 0);
  FProduct.MinOrderQty := StrToIntDef(edtMinOrder.Text, 1);
  FProduct.LeadTimeDays := StrToIntDef(edtLeadDays.Text, 7);
  FProduct.Active := chkActive.Checked;
  FProduct.Supplier := Trim(edtSupplier.Text);
  FProduct.Notes := Trim(edtNotes.Text);
end;

procedure TProductDetailForm.btnOKClick(Sender: TObject);
begin
  if not Validate then
    Exit;
  SaveToProduct;
  ModalResult := mrOK;
end;

end.
