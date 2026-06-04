[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "accounts csv_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared #"accounts csv" = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "1520f691-7a0d-459c-a3d1-3d7052f703a7"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "8210dceb-3775-4d61-a0ee-e0355a63d58e"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "landing"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "accounts.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 4", [Delimiter = ",", Columns = 7, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"account_id", type text}, {"customer_id", type text}, {"branch_id", type text}, {"account_type", type text}, {"account_open_date", type date}, {"current_balance", type number}, {"account_status", type text}})
in
  #"Changed column type";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "branches csv_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared #"branches csv" = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "1520f691-7a0d-459c-a3d1-3d7052f703a7"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "8210dceb-3775-4d61-a0ee-e0355a63d58e"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "landing"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "branches.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 4", [Delimiter = ",", Columns = 5, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"branch_id", type text}, {"branch_name", type text}, {"city", type text}, {"region", type text}, {"branch_manager", type text}})
in
  #"Changed column type";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "customers csv_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared #"customers csv" = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "1520f691-7a0d-459c-a3d1-3d7052f703a7"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "8210dceb-3775-4d61-a0ee-e0355a63d58e"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "landing"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "customers.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 4", [Delimiter = ",", Columns = 8, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"customer_id", type text}, {"customer_name", type text}, {"gender", type text}, {"age", Int64.Type}, {"city", type text}, {"customer_segment", type text}, {"onboarding_date", type date}, {"kyc_status", type text}})
in
  #"Changed column type";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "loans csv_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared #"loans csv" = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "1520f691-7a0d-459c-a3d1-3d7052f703a7"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "8210dceb-3775-4d61-a0ee-e0355a63d58e"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "landing"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "loans.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 4", [Delimiter = ",", Columns = 7, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"loan_id", type text}, {"customer_id", type text}, {"loan_type", type text}, {"loan_amount", type number}, {"outstanding_amount", type number}, {"interest_rate", type number}, {"loan_status", type text}})
in
  #"Changed column type";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "transactions csv_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared #"transactions csv" = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "1520f691-7a0d-459c-a3d1-3d7052f703a7"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "8210dceb-3775-4d61-a0ee-e0355a63d58e"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "landing"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "transactions.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 4", [Delimiter = ",", Columns = 7, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"transaction_id", type text}, {"account_id", type text}, {"transaction_date", type date}, {"transaction_type", type text}, {"transaction_amount", type number}, {"transaction_status", type text}, {"channel", type text}})
in
  #"Changed column type";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "transactions_late_arriving csv_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared #"transactions_late_arriving csv" = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "1520f691-7a0d-459c-a3d1-3d7052f703a7"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "8210dceb-3775-4d61-a0ee-e0355a63d58e"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "landing"]}[Content],
  #"Navigation 4" = #"Navigation 3"{[Name = "transactions_late_arriving.csv"]}[Content],
  #"Imported CSV" = Csv.Document(#"Navigation 4", [Delimiter = ",", Columns = 7, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"transaction_id", type text}, {"account_id", type text}, {"transaction_date", type date}, {"transaction_type", type text}, {"transaction_amount", Int64.Type}, {"transaction_status", type text}, {"channel", type text}})
in
  #"Changed column type";
shared #"accounts csv_DataDestination" = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true]),
  Navigation_1 = Pattern{[workspaceId = "1520f691-7a0d-459c-a3d1-3d7052f703a7"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "8210dceb-3775-4d61-a0ee-e0355a63d58e"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "bronze_accounts", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared #"branches csv_DataDestination" = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true]),
  Navigation_1 = Pattern{[workspaceId = "1520f691-7a0d-459c-a3d1-3d7052f703a7"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "8210dceb-3775-4d61-a0ee-e0355a63d58e"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "bronze_branches", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared #"customers csv_DataDestination" = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true]),
  Navigation_1 = Pattern{[workspaceId = "1520f691-7a0d-459c-a3d1-3d7052f703a7"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "8210dceb-3775-4d61-a0ee-e0355a63d58e"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "bronze_customers", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared #"loans csv_DataDestination" = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true]),
  Navigation_1 = Pattern{[workspaceId = "1520f691-7a0d-459c-a3d1-3d7052f703a7"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "8210dceb-3775-4d61-a0ee-e0355a63d58e"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "bronze_loans", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared #"transactions csv_DataDestination" = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true]),
  Navigation_1 = Pattern{[workspaceId = "1520f691-7a0d-459c-a3d1-3d7052f703a7"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "8210dceb-3775-4d61-a0ee-e0355a63d58e"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "bronze_transactions", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared #"transactions_late_arriving csv_DataDestination" = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true]),
  Navigation_1 = Pattern{[workspaceId = "."]}[Data],
  Navigation_2 = Navigation_1{[lakehouseName = "lh_learning"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "bronze_transactions_late_arriving", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
