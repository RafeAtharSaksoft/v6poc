//Summary
//  Customer management
//
//Compiler
//  Delphi
//
//Namespace
//  V6
//
//Description
//  Handles customer data and operations
//
//Copyright
//  (c) POC Implementation
unit V6.Core.Customer;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TCustomer = class
  private
    FCustomerID: Integer;
    FName: string;
    FEmail: string;
    FPhone: string;
    FAddress: string;
    FCity: string;
    FPostalCode: string;
    FCountry: string;
    FCompany: string;
    FTaxID: string;
    FIsPreferred: Boolean;
    FCreatedDate: TDateTime;
    FNotes: string;
    FTaxExempt: Boolean;
  public
    constructor Create;
    property CustomerID: Integer read FCustomerID write FCustomerID;
    property Name: string read FName write FName;
    property Email: string read FEmail write FEmail;
    property Phone: string read FPhone write FPhone;
    property Address: string read FAddress write FAddress;
    property City: string read FCity write FCity;
    property PostalCode: string read FPostalCode write FPostalCode;
    property Country: string read FCountry write FCountry;
    property Company: string read FCompany write FCompany;
    property TaxID: string read FTaxID write FTaxID;
    property IsPreferred: Boolean read FIsPreferred write FIsPreferred;
    property CreatedDate: TDateTime read FCreatedDate write FCreatedDate;
    property Notes: string read FNotes write FNotes;
    property TaxExempt: Boolean read FTaxExempt write FTaxExempt;
  end;

  TCustomerManager = class
  private
    FCustomers: TObjectList<TCustomer>;
  public
    constructor Create;
    destructor Destroy; override;
    
    function AddCustomer(const Name, Email, Phone, Address: string): TCustomer; overload;
    function AddCustomer: TCustomer; overload;
    function GetCustomer(CustomerID: Integer): TCustomer;
    procedure DeleteCustomer(CustomerID: Integer);
    function GetCustomerCount: Integer;
    function GetCustomerByIndex(Index: Integer): TCustomer;
    function SearchCustomers(const SearchText: string): TList<TCustomer>;
  end;

implementation

{ TCustomer }

constructor TCustomer.Create;
begin
  inherited Create;
  FCreatedDate := Now;
  FIsPreferred := False;
  FTaxExempt := False;
end;

{ TCustomerManager }

constructor TCustomerManager.Create;
begin
  inherited Create;
  FCustomers := TObjectList<TCustomer>.Create(True);
end;

destructor TCustomerManager.Destroy;
begin
  FCustomers.Free;
  inherited;
end;

function TCustomerManager.AddCustomer(const Name, Email, Phone, Address: string): TCustomer;
begin
  Result := TCustomer.Create;
  Result.CustomerID := FCustomers.Count + 1;
  Result.Name := Name;
  Result.Email := Email;
  Result.Phone := Phone;
  Result.Address := Address;
  FCustomers.Add(Result);
end;

function TCustomerManager.GetCustomer(CustomerID: Integer): TCustomer;
var
  Customer: TCustomer;
begin
  Result := nil;
  for Customer in FCustomers do
  begin
    if Customer.CustomerID = CustomerID then
    begin
      Result := Customer;
      Break;
    end;
  end;
end;

procedure TCustomerManager.DeleteCustomer(CustomerID: Integer);
var
  Customer: TCustomer;
begin
  Customer := GetCustomer(CustomerID);
  if Assigned(Customer) then
    FCustomers.Remove(Customer);
end;

function TCustomerManager.GetCustomerCount: Integer;
begin
  Result := FCustomers.Count;
end;

function TCustomerManager.GetCustomerByIndex(Index: Integer): TCustomer;
begin
  Result := FCustomers[Index];
end;

function TCustomerManager.AddCustomer: TCustomer;
begin
  Result := TCustomer.Create;
  Result.CustomerID := FCustomers.Count + 1;
  FCustomers.Add(Result);
end;

function TCustomerManager.SearchCustomers(const SearchText: string): TList<TCustomer>;
var
  Customer: TCustomer;
  SearchLower: string;
begin
  Result := TList<TCustomer>.Create;
  SearchLower := LowerCase(SearchText);

  for Customer in FCustomers do
  begin
    if (Pos(SearchLower, LowerCase(Customer.Name)) > 0) or
       (Pos(SearchLower, LowerCase(Customer.Email)) > 0) or
       (Pos(SearchLower, LowerCase(Customer.Phone)) > 0) or
       (Pos(SearchLower, LowerCase(Customer.Company)) > 0) then
    begin
      Result.Add(Customer);
    end;
  end;
end;

end.
