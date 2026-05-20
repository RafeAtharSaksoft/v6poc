//Summary
//  Product/Window/Door management
//
//Compiler
//  Delphi
//
//Namespace
//  V6
//
//Description
//  Manages window and door products with full catalog attributes
//
//Copyright
//  (c) POC Implementation
unit V6.Core.Product;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TProductType = (ptWindow, ptDoor, ptAccessory);

  TProductMaterial = (pmAluminium, pmTimber, pmUPVC, pmComposite, pmSteel);

  TGlassType = (gtSingleGlazed, gtDoubleGlazed, gtTripleGlazed, gtLaminated, gtToughened, gtNone);

  TProduct = class
  private
    FProductID: Integer;
    FProductCode: string;
    FDescription: string;
    FProductType: TProductType;
    FBasePrice: Currency;
    FWidth: Double;
    FHeight: Double;
    FMaterial: TProductMaterial;
    FGlassType: TGlassType;
    FColor: string;
    FSupplier: string;
    FStockQty: Integer;
    FMinOrderQty: Integer;
    FLeadTimeDays: Integer;
    FActive: Boolean;
    FWeight: Double;
    FNotes: string;
  public
    constructor Create;

    property ProductID: Integer read FProductID write FProductID;
    property ProductCode: string read FProductCode write FProductCode;
    property Description: string read FDescription write FDescription;
    property ProductType: TProductType read FProductType write FProductType;
    property BasePrice: Currency read FBasePrice write FBasePrice;
    property Width: Double read FWidth write FWidth;
    property Height: Double read FHeight write FHeight;
    property Material: TProductMaterial read FMaterial write FMaterial;
    property GlassType: TGlassType read FGlassType write FGlassType;
    property Color: string read FColor write FColor;
    property Supplier: string read FSupplier write FSupplier;
    property StockQty: Integer read FStockQty write FStockQty;
    property MinOrderQty: Integer read FMinOrderQty write FMinOrderQty;
    property LeadTimeDays: Integer read FLeadTimeDays write FLeadTimeDays;
    property Active: Boolean read FActive write FActive;
    property Weight: Double read FWeight write FWeight;
    property Notes: string read FNotes write FNotes;

    function GetArea: Double;
    function GetPerimeter: Double;
    function IsInStock: Boolean;
    function NeedsReorder: Boolean;
  end;

  TProductCatalog = class
  private
    FProducts: TObjectList<TProduct>;
    FNextID: Integer;
  public
    constructor Create;
    destructor Destroy; override;

    function AddProduct(const Code, Description: string; ProductType: TProductType;
      BasePrice: Currency; Width, Height: Double): TProduct; overload;
    function AddProduct: TProduct; overload;
    function GetProduct(ProductID: Integer): TProduct;
    function FindProductByCode(const Code: string): TProduct;
    function GetProductCount: Integer;
    function GetProductByIndex(Index: Integer): TProduct;
    function GetAllProducts: TObjectList<TProduct>;
    function SearchProducts(const SearchText: string): TList<TProduct>;
    function GetLowStockProducts: TList<TProduct>;
    procedure DeleteProduct(ProductID: Integer);
  end;

implementation

{ TProduct }

constructor TProduct.Create;
begin
  inherited Create;
  FActive := True;
  FStockQty := 0;
  FMinOrderQty := 1;
  FLeadTimeDays := 7;
  FMaterial := pmAluminium;
  FGlassType := gtDoubleGlazed;
  FColor := 'White';
  FWeight := 0;
end;

function TProduct.GetArea: Double;
begin
  Result := FWidth * FHeight;
end;

function TProduct.GetPerimeter: Double;
begin
  Result := 2 * (FWidth + FHeight);
end;

function TProduct.IsInStock: Boolean;
begin
  Result := FStockQty > 0;
end;

function TProduct.NeedsReorder: Boolean;
begin
  Result := FStockQty <= FMinOrderQty;
end;

{ TProductCatalog }

constructor TProductCatalog.Create;
begin
  inherited Create;
  FProducts := TObjectList<TProduct>.Create(True);
  FNextID := 1;
end;

destructor TProductCatalog.Destroy;
begin
  FProducts.Free;
  inherited;
end;

function TProductCatalog.AddProduct(const Code, Description: string;
  ProductType: TProductType; BasePrice: Currency; Width, Height: Double): TProduct;
begin
  Result := TProduct.Create;
  Result.ProductID := FNextID;
  Inc(FNextID);
  Result.ProductCode := Code;
  Result.Description := Description;
  Result.ProductType := ProductType;
  Result.BasePrice := BasePrice;
  Result.Width := Width;
  Result.Height := Height;
  FProducts.Add(Result);
end;

function TProductCatalog.AddProduct: TProduct;
begin
  Result := TProduct.Create;
  Result.ProductID := FNextID;
  Inc(FNextID);
  Result.ProductCode := 'NEW-' + IntToStr(Result.ProductID);
  Result.Description := 'New Product';
  FProducts.Add(Result);
end;

function TProductCatalog.GetProduct(ProductID: Integer): TProduct;
var
  Product: TProduct;
begin
  Result := nil;
  for Product in FProducts do
  begin
    if Product.ProductID = ProductID then
    begin
      Result := Product;
      Break;
    end;
  end;
end;

function TProductCatalog.FindProductByCode(const Code: string): TProduct;
var
  Product: TProduct;
begin
  Result := nil;
  for Product in FProducts do
  begin
    if SameText(Product.ProductCode, Code) then
    begin
      Result := Product;
      Break;
    end;
  end;
end;

function TProductCatalog.GetProductCount: Integer;
begin
  Result := FProducts.Count;
end;

function TProductCatalog.GetProductByIndex(Index: Integer): TProduct;
begin
  Result := FProducts[Index];
end;

function TProductCatalog.GetAllProducts: TObjectList<TProduct>;
begin
  Result := FProducts;
end;

function TProductCatalog.SearchProducts(const SearchText: string): TList<TProduct>;
var
  Product: TProduct;
  LowerSearch: string;
begin
  Result := TList<TProduct>.Create;
  LowerSearch := LowerCase(SearchText);
  for Product in FProducts do
  begin
    if (Pos(LowerSearch, LowerCase(Product.ProductCode)) > 0) or
       (Pos(LowerSearch, LowerCase(Product.Description)) > 0) or
       (Pos(LowerSearch, LowerCase(Product.Supplier)) > 0) or
       (Pos(LowerSearch, LowerCase(Product.Color)) > 0) then
    begin
      Result.Add(Product);
    end;
  end;
end;

function TProductCatalog.GetLowStockProducts: TList<TProduct>;
var
  Product: TProduct;
begin
  Result := TList<TProduct>.Create;
  for Product in FProducts do
  begin
    if Product.Active and Product.NeedsReorder then
      Result.Add(Product);
  end;
end;

procedure TProductCatalog.DeleteProduct(ProductID: Integer);
var
  Product: TProduct;
begin
  Product := GetProduct(ProductID);
  if Assigned(Product) then
    FProducts.Remove(Product);
end;

end.
