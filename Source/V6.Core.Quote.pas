//Summary
//  Quote management for windows/doors
//
//Compiler
//  Delphi
//
//Namespace
//  V6
//
//Description
//  Manages quotes for window and door products
//
//Copyright
//  (c) POC Implementation
unit V6.Core.Quote;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TQuoteStatus = (qsPending, qsApproved, qsRejected, qsCompleted);

  TQuoteLineType = (qltProduct, qltService, qltFreight, qltDiscount);

  TQuoteItem = class
  private
    FDescription: string;
    FQuantity: Integer;
    FUnitPrice: Currency;
    FProductID: Integer;
    FWidthMm: Double;
    FHeightMm: Double;
    FLineType: TQuoteLineType;
    FLineDiscountPercent: Double;
    FTaxable: Boolean;
  public
    property Description: string read FDescription write FDescription;
    property Quantity: Integer read FQuantity write FQuantity;
    property UnitPrice: Currency read FUnitPrice write FUnitPrice;
    property ProductID: Integer read FProductID write FProductID;
    property WidthMm: Double read FWidthMm write FWidthMm;
    property HeightMm: Double read FHeightMm write FHeightMm;
    property LineType: TQuoteLineType read FLineType write FLineType;
    property LineDiscountPercent: Double read FLineDiscountPercent write FLineDiscountPercent;
    property Taxable: Boolean read FTaxable write FTaxable;
    constructor Create;
    function GetTotal: Currency;
    function Clone: TQuoteItem;
  end;

  TQuote = class
  private
    FQuoteID: Integer;
    FCustomerID: Integer;
    FQuoteDate: TDateTime;
    FStatus: TQuoteStatus;
    FItems: TObjectList<TQuoteItem>;
    FReference: string;
    FNotes: string;
    FSiteName: string;
    FSiteAddress: string;
    FTaxRatePercent: Double;
    FValidUntil: TDateTime;
    FTaxExempt: Boolean;
  public
    constructor Create;
    destructor Destroy; override;
    
    property QuoteID: Integer read FQuoteID write FQuoteID;
    property CustomerID: Integer read FCustomerID write FCustomerID;
    property QuoteDate: TDateTime read FQuoteDate write FQuoteDate;
    property Status: TQuoteStatus read FStatus write FStatus;
    property Items: TObjectList<TQuoteItem> read FItems;
    property Reference: string read FReference write FReference;
    property Notes: string read FNotes write FNotes;
    property SiteName: string read FSiteName write FSiteName;
    property SiteAddress: string read FSiteAddress write FSiteAddress;
    property TaxRatePercent: Double read FTaxRatePercent write FTaxRatePercent;
    property ValidUntil: TDateTime read FValidUntil write FValidUntil;
    property TaxExempt: Boolean read FTaxExempt write FTaxExempt;
    
    function AddItem(const Description: string; Quantity: Integer; UnitPrice: Currency;
      AProductID: Integer = 0; AWidthMm: Double = 0; AHeightMm: Double = 0;
      ALineType: TQuoteLineType = qltProduct; const ALineDiscountPct: Double = 0;
      ATaxable: Boolean = True): TQuoteItem;
    function GetSubTotal: Currency;
    function GetTaxableNet: Currency;
    function GetTaxAmount: Currency;
    function GetGrandTotal: Currency;
    /// <summary>Same as GetGrandTotal (kept for older POC call sites).</summary>
    function GetTotalAmount: Currency;
    procedure ClearItems;
  end;

  TQuoteManager = class
  private
    FQuotes: TObjectList<TQuote>;
  public
    constructor Create;
    destructor Destroy; override;
    
    function CreateQuote(CustomerID: Integer): TQuote;
    function GetQuote(QuoteID: Integer): TQuote;
    function GetQuoteByIndex(Index: Integer): TQuote;
    function GetQuoteCount: Integer;
    procedure DeleteQuote(QuoteID: Integer);
    function SearchQuotes(const SubText: string): TList<TQuote>;
  end;

implementation

uses
  System.DateUtils,
  V6.BL.Pricing;

{ TQuoteItem }

constructor TQuoteItem.Create;
begin
  inherited Create;
  FLineType := qltProduct;
  FLineDiscountPercent := 0;
  FTaxable := True;
end;

function TQuoteItem.GetTotal: Currency;
var
  Gross: Currency;
begin
  Gross := FQuantity * FUnitPrice;
  case FLineType of
    qltDiscount:
      Result := -Abs(Gross);
  else
    Result := Gross * (1 - FLineDiscountPercent / 100);
  end;
end;

function TQuoteItem.Clone: TQuoteItem;
begin
  Result := TQuoteItem.Create;
  Result.Description := FDescription;
  Result.Quantity := FQuantity;
  Result.UnitPrice := FUnitPrice;
  Result.ProductID := FProductID;
  Result.WidthMm := FWidthMm;
  Result.HeightMm := FHeightMm;
  Result.LineType := FLineType;
  Result.LineDiscountPercent := FLineDiscountPercent;
  Result.Taxable := FTaxable;
end;

{ TQuote }

constructor TQuote.Create;
begin
  inherited Create;
  FItems := TObjectList<TQuoteItem>.Create(True);
  FQuoteDate := Now;
  FStatus := qsPending;
  FTaxRatePercent := 15;
  FValidUntil := IncMonth(Now, 1);
  FTaxExempt := False;
end;

destructor TQuote.Destroy;
begin
  FItems.Free;
  inherited;
end;

function TQuote.AddItem(const Description: string; Quantity: Integer; UnitPrice: Currency;
  AProductID: Integer; AWidthMm: Double; AHeightMm: Double; ALineType: TQuoteLineType;
  const ALineDiscountPct: Double; ATaxable: Boolean): TQuoteItem;
begin
  Result := TQuoteItem.Create;
  Result.Description := Description;
  Result.Quantity := Quantity;
  Result.UnitPrice := UnitPrice;
  Result.ProductID := AProductID;
  Result.WidthMm := AWidthMm;
  Result.HeightMm := AHeightMm;
  Result.LineType := ALineType;
  Result.LineDiscountPercent := ALineDiscountPct;
  Result.Taxable := ATaxable;
  FItems.Add(Result);
end;

function TQuote.GetSubTotal: Currency;
var
  Item: TQuoteItem;
begin
  Result := 0;
  for Item in FItems do
    Result := Result + Item.GetTotal;
end;

function TQuote.GetTaxableNet: Currency;
var
  Item: TQuoteItem;
begin
  Result := 0;
  for Item in FItems do
    if Item.Taxable then
      Result := Result + Item.GetTotal;
end;

function TQuote.GetTaxAmount: Currency;
begin
  Result := v6TaxFromTaxableNet(GetTaxableNet, FTaxRatePercent, FTaxExempt);
end;

function TQuote.GetGrandTotal: Currency;
begin
  Result := v6RoundCurrency(GetSubTotal + GetTaxAmount);
end;

function TQuote.GetTotalAmount: Currency;
begin
  Result := GetGrandTotal;
end;

procedure TQuote.ClearItems;
begin
  FItems.Clear;
end;

{ TQuoteManager }

constructor TQuoteManager.Create;
begin
  inherited Create;
  FQuotes := TObjectList<TQuote>.Create(True);
end;

destructor TQuoteManager.Destroy;
begin
  FQuotes.Free;
  inherited;
end;

function TQuoteManager.CreateQuote(CustomerID: Integer): TQuote;
begin
  Result := TQuote.Create;
  Result.QuoteID := FQuotes.Count + 1;
  Result.CustomerID := CustomerID;
  FQuotes.Add(Result);
end;

function TQuoteManager.GetQuote(QuoteID: Integer): TQuote;
var
  Quote: TQuote;
begin
  Result := nil;
  for Quote in FQuotes do
  begin
    if Quote.QuoteID = QuoteID then
    begin
      Result := Quote;
      Break;
    end;
  end;
end;

function TQuoteManager.GetQuoteCount: Integer;
begin
  Result := FQuotes.Count;
end;

function TQuoteManager.GetQuoteByIndex(Index: Integer): TQuote;
begin
  Result := FQuotes[Index];
end;

procedure TQuoteManager.DeleteQuote(QuoteID: Integer);
var
  Quote: TQuote;
begin
  Quote := GetQuote(QuoteID);
  if Assigned(Quote) then
    FQuotes.Remove(Quote);
end;

function TQuoteManager.SearchQuotes(const SubText: string): TList<TQuote>;
var
  Q: TQuote;
  St: string;
  StatusStr: string;
begin
  Result := TList<TQuote>.Create;
  St := LowerCase(Trim(SubText));
  if St = '' then
    Exit;

  for Q in FQuotes do
  begin
    case Q.Status of
      qsPending: StatusStr := 'pending';
      qsApproved: StatusStr := 'approved';
      qsRejected: StatusStr := 'rejected';
      qsCompleted: StatusStr := 'completed';
    else
      StatusStr := '';
    end;

    if (Pos(St, LowerCase(Q.Reference)) > 0) or
       (Pos(St, LowerCase(IntToStr(Q.QuoteID))) > 0) or
       (Pos(St, LowerCase(IntToStr(Q.CustomerID))) > 0) or
       (Pos(St, StatusStr) > 0) or
       (Pos(St, LowerCase(Q.SiteName)) > 0) then
      Result.Add(Q);
  end;
end;

end.
