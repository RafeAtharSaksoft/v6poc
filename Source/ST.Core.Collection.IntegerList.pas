//Summary
//  Integer list collection
//
//Compiler
//  Delphi
//
//Namespace
//  ST.Core
//
//Description
//  Provides a list for storing integers with basic operations
//
//Copyright
//  (c) POC Implementation
unit ST.Core.Collection.IntegerList;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TSTIntegerList = class
  private
    FList: TList<Integer>;
    function GetCount: Integer;
    function GetItem(Index: Integer): Integer;
    procedure SetItem(Index: Integer; const Value: Integer);
  public
    constructor Create;
    destructor Destroy; override;
    
    procedure Add(const Value: Integer);
    procedure Clear;
    procedure Delete(Index: Integer);
    function IndexOf(const Value: Integer): Integer;
    
    property Count: Integer read GetCount;
    property Items[Index: Integer]: Integer read GetItem write SetItem; default;
  end;

implementation

{ TSTIntegerList }

constructor TSTIntegerList.Create;
begin
  inherited Create;
  FList := TList<Integer>.Create;
end;

destructor TSTIntegerList.Destroy;
begin
  FList.Free;
  inherited;
end;

procedure TSTIntegerList.Add(const Value: Integer);
begin
  FList.Add(Value);
end;

procedure TSTIntegerList.Clear;
begin
  FList.Clear;
end;

procedure TSTIntegerList.Delete(Index: Integer);
begin
  FList.Delete(Index);
end;

function TSTIntegerList.GetCount: Integer;
begin
  Result := FList.Count;
end;

function TSTIntegerList.GetItem(Index: Integer): Integer;
begin
  Result := FList[Index];
end;

function TSTIntegerList.IndexOf(const Value: Integer): Integer;
begin
  Result := FList.IndexOf(Value);
end;

procedure TSTIntegerList.SetItem(Index: Integer; const Value: Integer);
begin
  FList[Index] := Value;
end;

end.
