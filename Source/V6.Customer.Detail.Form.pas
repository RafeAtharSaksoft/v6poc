//Summary
//  Customer detail form
//
//Compiler
//  Delphi
//
//Namespace
//  V6
//
//Description
//  Detailed customer information editor
//
//Copyright
//  (c) POC Implementation
unit V6.Customer.Detail.Form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  V6.Core.Customer;

type
  TCustomerDetailForm = class(TForm)
    Panel1: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtName: TEdit;
    edtEmail: TEdit;
    edtPhone: TEdit;
    memoAddress: TMemo;
    Label5: TLabel;
    edtCity: TEdit;
    Label6: TLabel;
    edtPostalCode: TEdit;
    Label7: TLabel;
    cmbCountry: TComboBox;
    GroupBox2: TGroupBox;
    Label8: TLabel;
    edtCompany: TEdit;
    Label9: TLabel;
    edtTaxID: TEdit;
    chkPreferredCustomer: TCheckBox;
    chkTaxExempt: TCheckBox;
    lblCustomerID: TLabel;
    procedure btnOKClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FCustomer: TCustomer;
    FIsNewCustomer: Boolean;
    function ValidateInput: Boolean;
  public
    class function Execute(Customer: TCustomer; IsNew: Boolean = False): Boolean;
  end;

implementation

{$R *.dfm}

uses
  ST.Core.Utils;

class function TCustomerDetailForm.Execute(Customer: TCustomer; IsNew: Boolean): Boolean;
var
  Form: TCustomerDetailForm;
begin
  Form := TCustomerDetailForm.Create(nil);
  try
    Form.FCustomer := Customer;
    Form.FIsNewCustomer := IsNew;
    
    // Load customer data
    if not IsNew then
    begin
      Form.lblCustomerID.Caption := 'Customer ID: ' + IntToStr(Customer.CustomerID);
      Form.edtName.Text := Customer.Name;
      Form.edtEmail.Text := Customer.Email;
      Form.edtPhone.Text := Customer.Phone;
      Form.memoAddress.Lines.Text := Customer.Address;
      Form.edtCity.Text := Customer.City;
      Form.edtPostalCode.Text := Customer.PostalCode;
      Form.edtCompany.Text := Customer.Company;
      Form.edtTaxID.Text := Customer.TaxID;
      Form.chkPreferredCustomer.Checked := Customer.IsPreferred;
      Form.chkTaxExempt.Checked := Customer.TaxExempt;
      
      if Customer.Country <> '' then
        Form.cmbCountry.ItemIndex := Form.cmbCountry.Items.IndexOf(Customer.Country);
    end
    else
    begin
      Form.lblCustomerID.Caption := 'Customer ID: (New)';
    end;
    
    Result := (Form.ShowModal = mrOK);
  finally
    Form.Free;
  end;
end;

procedure TCustomerDetailForm.FormCreate(Sender: TObject);
begin
  // Populate country dropdown
  cmbCountry.Items.Clear;
  cmbCountry.Items.Add('New Zealand');
  cmbCountry.Items.Add('Australia');
  cmbCountry.Items.Add('United States');
  cmbCountry.Items.Add('United Kingdom');
  cmbCountry.Items.Add('Canada');
  cmbCountry.Items.Add('Other');
end;

procedure TCustomerDetailForm.btnOKClick(Sender: TObject);
begin
  if not ValidateInput then
    Exit;
    
  // Save data back to customer object
  FCustomer.Name := edtName.Text;
  FCustomer.Email := edtEmail.Text;
  FCustomer.Phone := edtPhone.Text;
  FCustomer.Address := memoAddress.Lines.Text;
  FCustomer.City := edtCity.Text;
  FCustomer.PostalCode := edtPostalCode.Text;
  FCustomer.Company := edtCompany.Text;
  FCustomer.TaxID := edtTaxID.Text;
  FCustomer.IsPreferred := chkPreferredCustomer.Checked;
  FCustomer.TaxExempt := chkTaxExempt.Checked;
  
  if cmbCountry.ItemIndex >= 0 then
    FCustomer.Country := cmbCountry.Items[cmbCountry.ItemIndex]
  else
    FCustomer.Country := '';
    
  ModalResult := mrOK;
end;

function TCustomerDetailForm.ValidateInput: Boolean;
begin
  Result := False;
  
  if Trim(edtName.Text) = '' then
  begin
    ShowMessage('Please enter customer name.');
    edtName.SetFocus;
    Exit;
  end;
  
  if Trim(edtEmail.Text) = '' then
  begin
    ShowMessage('Please enter email address.');
    edtEmail.SetFocus;
    Exit;
  end;

  if not TSTCoreUtils.IsValidEmail(edtEmail.Text) then
  begin
    ShowMessage('Please enter a valid email address.');
    edtEmail.SetFocus;
    Exit;
  end;

  if Trim(edtPhone.Text) = '' then
  begin
    ShowMessage('Please enter phone number.');
    edtPhone.SetFocus;
    Exit;
  end;

  Result := True;
end;

end.
