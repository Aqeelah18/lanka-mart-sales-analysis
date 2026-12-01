// Power Query (M) - paste into Home > Transform data > New Source > Blank Query > Advanced Editor
// Change the file path below to where you saved data/sales_data.csv
let
    Source = Csv.Document(
        File.Contents("C:\Projects\lanka-mart-sales-analysis\data\sales_data.csv"),
        [Delimiter = ",", Columns = 10, Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    ChangedTypes = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"Order ID", type text}, {"Order Date", type date}, {"Branch", type text},
            {"Category", type text}, {"Product", type text}, {"Unit Price (LKR)", Int64.Type},
            {"Quantity", Int64.Type}, {"Discount %", type number},
            {"Payment Method", type text}, {"Customer Type", type text}
        },
        "en-US"
    ),
    AddedRevenue = Table.AddColumn(
        ChangedTypes, "Revenue (LKR)",
        each [#"Unit Price (LKR)"] * [Quantity] * (1 - [#"Discount %"]),
        type number
    )
in
    AddedRevenue
