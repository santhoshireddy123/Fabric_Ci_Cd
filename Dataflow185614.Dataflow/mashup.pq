[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "input_DataDestination", IsNewTarget = true], Settings = [Kind = "Manual", AllowCreation = true, ColumnSettings = [Mappings = {[SourceColumnName = "customer_id", DestinationColumnName = "customer_id"], [SourceColumnName = "first_name", DestinationColumnName = "first_name"], [SourceColumnName = "last_name", DestinationColumnName = "last_name"], [SourceColumnName = "gender", DestinationColumnName = "gender"], [SourceColumnName = "age", DestinationColumnName = "age"], [SourceColumnName = "city", DestinationColumnName = "city"], [SourceColumnName = "state", DestinationColumnName = "state"], [SourceColumnName = "customer_segment", DestinationColumnName = "customer_segment"], [SourceColumnName = "onboarding_date", DestinationColumnName = "onboarding_date"], [SourceColumnName = "kyc_status", DestinationColumnName = "kyc_status"]}], DynamicSchema = false, UpdateMethod = [Kind = "Replace"], TypeSettings = [Kind = "Table"]]]}]
shared input = let
  Source = AzureStorage.Blobs("https://shruadls.blob.core.windows.net"),
  #"Navigation 1" = Source{[Name = "input"]}[Data],
  Navigation = #"Navigation 1"{[#"Folder Path" = "https://shruadls.blob.core.windows.net/input/", Name = "customers.csv"]}[Content],
  #"Imported CSV" = Csv.Document(Navigation, [Delimiter = ",", Columns = 9, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"customer_id", type text}, {"customer_name", type text}, {"gender", type text}, {"age", Int64.Type}, {"city", type text}, {"state", type text}, {"customer_segment", type text}, {"onboarding_date", type date}, {"kyc_status", type text}}),
  #"Split column by delimiter" = Table.SplitColumn(#"Changed column type", "customer_name", Splitter.SplitTextByDelimiter(" "), {"customer_id.1", "customer_id.2"}),
  #"Renamed columns" = Table.RenameColumns(#"Split column by delimiter", {{"customer_id.1", "first_name"}, {"customer_id.2", "last_name"}}),
  #"Filtered rows" = Table.SelectRows(#"Renamed columns", each ([state] = "Telangana"))
in
  #"Filtered rows";
shared input_DataDestination = let
  Pattern = Fabric.Warehouse([CreateNavigationProperties = false, HierarchicalNavigation = true]),
  Navigation_1 = Pattern{[workspaceId = "0daed0aa-7697-4b90-9585-2ae80e2d2446"]}[Data],
  Navigation_2 = Navigation_1{[warehouseId = "66dbfd39-bdd4-494f-a8cb-98128c4a769c"]}[Data],
  Navigation_3 = Navigation_2{[Schema = "user1856_14"]}[Data],
  TableNavigation = Navigation_3{[Name = "customer"]}?[Data]?
in
  TableNavigation;
