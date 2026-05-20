//Summary
//  Order / Job tracking
//
//Compiler
//  Delphi
//
//Namespace
//  V6
//
//Description
//  Tracks manufacturing orders created from approved quotes
//
//Copyright
//  (c) POC Implementation
unit V6.Core.Order;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TOrderStatus = (osNew, osInProgress, osOnHold, osCompleted, osCancelled);

  TOrderPriority = (opLow, opNormal, opHigh, opUrgent);

  TOrder = class
  private
    FOrderID: Integer;
    FQuoteID: Integer;
    FCustomerID: Integer;
    FOrderRef: string;
    FStatus: TOrderStatus;
    FPriority: TOrderPriority;
    FCreatedDate: TDateTime;
    FDueDate: TDateTime;
    FCompletedDate: TDateTime;
    FAssignedTo: string;
    FNotes: string;
    FProgressPercent: Integer;
  public
    constructor Create;

    property OrderID: Integer read FOrderID write FOrderID;
    property QuoteID: Integer read FQuoteID write FQuoteID;
    property CustomerID: Integer read FCustomerID write FCustomerID;
    property OrderRef: string read FOrderRef write FOrderRef;
    property Status: TOrderStatus read FStatus write FStatus;
    property Priority: TOrderPriority read FPriority write FPriority;
    property CreatedDate: TDateTime read FCreatedDate write FCreatedDate;
    property DueDate: TDateTime read FDueDate write FDueDate;
    property CompletedDate: TDateTime read FCompletedDate write FCompletedDate;
    property AssignedTo: string read FAssignedTo write FAssignedTo;
    property Notes: string read FNotes write FNotes;
    property ProgressPercent: Integer read FProgressPercent write FProgressPercent;

    function IsOverdue: Boolean;
    function DaysRemaining: Integer;
  end;

  TOrderManager = class
  private
    FOrders: TObjectList<TOrder>;
    FNextID: Integer;
  public
    constructor Create;
    destructor Destroy; override;

    function CreateOrder(AQuoteID, ACustomerID: Integer): TOrder;
    function GetOrder(AOrderID: Integer): TOrder;
    function GetOrderByIndex(Index: Integer): TOrder;
    function GetOrderCount: Integer;
    function GetActiveOrders: TList<TOrder>;
    function GetOverdueOrders: TList<TOrder>;
    procedure DeleteOrder(AOrderID: Integer);
  end;

implementation

uses
  System.DateUtils;

{ TOrder }

constructor TOrder.Create;
begin
  inherited Create;
  FStatus := osNew;
  FPriority := opNormal;
  FCreatedDate := Now;
  FDueDate := IncDay(Now, 14);
  FProgressPercent := 0;
  FAssignedTo := '';
end;

function TOrder.IsOverdue: Boolean;
begin
  Result := (FStatus in [osNew, osInProgress]) and (Now > FDueDate);
end;

function TOrder.DaysRemaining: Integer;
begin
  Result := DaysBetween(FDueDate, Now);
  if Now > FDueDate then
    Result := -Result;
end;

{ TOrderManager }

constructor TOrderManager.Create;
begin
  inherited Create;
  FOrders := TObjectList<TOrder>.Create(True);
  FNextID := 1;
end;

destructor TOrderManager.Destroy;
begin
  FOrders.Free;
  inherited;
end;

function TOrderManager.CreateOrder(AQuoteID, ACustomerID: Integer): TOrder;
begin
  Result := TOrder.Create;
  Result.OrderID := FNextID;
  Inc(FNextID);
  Result.QuoteID := AQuoteID;
  Result.CustomerID := ACustomerID;
  Result.OrderRef := Format('ORD-%4.4d', [Result.OrderID]);
  FOrders.Add(Result);
end;

function TOrderManager.GetOrder(AOrderID: Integer): TOrder;
var
  O: TOrder;
begin
  Result := nil;
  for O in FOrders do
    if O.OrderID = AOrderID then
    begin
      Result := O;
      Break;
    end;
end;

function TOrderManager.GetOrderByIndex(Index: Integer): TOrder;
begin
  Result := FOrders[Index];
end;

function TOrderManager.GetOrderCount: Integer;
begin
  Result := FOrders.Count;
end;

function TOrderManager.GetActiveOrders: TList<TOrder>;
var
  O: TOrder;
begin
  Result := TList<TOrder>.Create;
  for O in FOrders do
    if O.Status in [osNew, osInProgress, osOnHold] then
      Result.Add(O);
end;

function TOrderManager.GetOverdueOrders: TList<TOrder>;
var
  O: TOrder;
begin
  Result := TList<TOrder>.Create;
  for O in FOrders do
    if O.IsOverdue then
      Result.Add(O);
end;

procedure TOrderManager.DeleteOrder(AOrderID: Integer);
var
  O: TOrder;
begin
  O := GetOrder(AOrderID);
  if Assigned(O) then
    FOrders.Remove(O);
end;

end.
