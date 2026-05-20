//Summary
//  Application-wide activity log
//
//Compiler
//  Delphi
//
//Namespace
//  V6
//
//Description
//  Records user actions for audit trail and recent activity display
//
//Copyright
//  (c) POC Implementation
unit V6.Core.ActivityLog;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TActivityCategory = (acCustomer, acQuote, acProduct, acOrder, acSystem);

  TActivityEntry = class
  private
    FTimestamp: TDateTime;
    FCategory: TActivityCategory;
    FAction: string;
    FDetail: string;
    FUserName: string;
  public
    constructor Create(ACategory: TActivityCategory; const AAction, ADetail: string);
    property Timestamp: TDateTime read FTimestamp;
    property Category: TActivityCategory read FCategory;
    property Action: string read FAction;
    property Detail: string read FDetail;
    property UserName: string read FUserName;
  end;

  TActivityLog = class
  private
    FEntries: TObjectList<TActivityEntry>;
    FMaxEntries: Integer;
  public
    constructor Create(AMaxEntries: Integer = 200);
    destructor Destroy; override;

    procedure Log(ACategory: TActivityCategory; const AAction, ADetail: string);
    function GetRecentEntries(ACount: Integer): TList<TActivityEntry>;
    function GetEntriesByCategory(ACategory: TActivityCategory): TList<TActivityEntry>;
    function EntryCount: Integer;
    function GetEntry(Index: Integer): TActivityEntry;

    class function CategoryName(ACat: TActivityCategory): string;
  end;

var
  GlobalActivityLog: TActivityLog;

implementation

uses
  ST.Core.Utils;

{ TActivityEntry }

constructor TActivityEntry.Create(ACategory: TActivityCategory; const AAction, ADetail: string);
begin
  inherited Create;
  FTimestamp := Now;
  FCategory := ACategory;
  FAction := AAction;
  FDetail := ADetail;
  FUserName := TSTCoreUtils.GetUserName;
end;

{ TActivityLog }

constructor TActivityLog.Create(AMaxEntries: Integer);
begin
  inherited Create;
  FMaxEntries := AMaxEntries;
  FEntries := TObjectList<TActivityEntry>.Create(True);
end;

destructor TActivityLog.Destroy;
begin
  FEntries.Free;
  inherited;
end;

procedure TActivityLog.Log(ACategory: TActivityCategory; const AAction, ADetail: string);
begin
  FEntries.Insert(0, TActivityEntry.Create(ACategory, AAction, ADetail));
  while FEntries.Count > FMaxEntries do
    FEntries.Delete(FEntries.Count - 1);
end;

function TActivityLog.GetRecentEntries(ACount: Integer): TList<TActivityEntry>;
var
  I, Limit: Integer;
begin
  Result := TList<TActivityEntry>.Create;
  Limit := ACount;
  if Limit > FEntries.Count then
    Limit := FEntries.Count;
  for I := 0 to Limit - 1 do
    Result.Add(FEntries[I]);
end;

function TActivityLog.GetEntriesByCategory(ACategory: TActivityCategory): TList<TActivityEntry>;
var
  E: TActivityEntry;
begin
  Result := TList<TActivityEntry>.Create;
  for E in FEntries do
    if E.Category = ACategory then
      Result.Add(E);
end;

function TActivityLog.EntryCount: Integer;
begin
  Result := FEntries.Count;
end;

function TActivityLog.GetEntry(Index: Integer): TActivityEntry;
begin
  Result := FEntries[Index];
end;

class function TActivityLog.CategoryName(ACat: TActivityCategory): string;
begin
  case ACat of
    acCustomer: Result := 'Customer';
    acQuote:    Result := 'Quote';
    acProduct:  Result := 'Product';
    acOrder:    Result := 'Order';
    acSystem:   Result := 'System';
  else
    Result := 'Other';
  end;
end;

initialization
  GlobalActivityLog := TActivityLog.Create;

finalization
  GlobalActivityLog.Free;

end.
