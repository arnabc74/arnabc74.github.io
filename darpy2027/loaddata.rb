
@{<NOTE>
  <TITLE>Loading data from a data file</TITLE>
  <HEAD1>Loading data from a data file</HEAD1>
  Most often you will load data from a data file. The different
  file formats that we shall discuss here are CSV, Excel and HDF.

  <HEAD2>CSV Format</HEAD2>

  A CSV (Comma-Separated Values) file is a plain-text format used to store tabular data, where each line represents a row and values within a row are separated by commas. It is lightweight, human-readable, and widely supported across spreadsheets, databases, and programming languages.


  The basic structure is as follows:
  <UL>
    <LI><TERM>Header row:</TERM> Often the first line, defining column names (e.g., Name,Age,City).</LI>
    <LI><TERM>Data rows:</TERM> Subsequent lines containing values matching those columns (e.g., Priya,28,Siliguri).</LI>
  </UL>
  

  
  Beware of the special cases:

  <UL>
    <LI><TERM>Commas inside values:</TERM> If a text field contains a comma (e.g., "Siliguri, West Bengal"), the entire value must be wrapped in double quotes so the parser doesn't split it into two columns.</LI>
    <LI><TERM>Quotes inside values:</TERM> A double quote within an already-quoted field must be escaped by doubling it (e.g., "She said ""Hello""").</LI>
    <LI><TERM>Line breaks inside cells:</TERM> Multi-line text within a single cell is valid only if the field is enclosed in double quotes; otherwise, the newline prematurely starts a new row.</LI>
    <LI><TERM>Alternative delimiters:</TERM> In regions where a comma is used as a decimal separator (like parts of Europe), "CSV" files often use semicolons (;) or tabs (\t) instead.</LI>
    <LI><TERM>Trailing spaces and empty values:</TERM> Leading/trailing spaces outside quotes (e.g., Apple, Banana) may or may not be trimmed depending on the parser. Consecutive commas (A,,C) represent an empty/null field.</LI>
  </UL>
  <HEAD3>Python code</HEAD3>
  <PY>import pandas as pd
    
    df = pd.read_csv("data.csv")
    
    print(df)
    print(df.dtypes)</PY>
  <HEAD3>R code</HEAD3>
  <R>df = read.csv("data.csv",
    stringsAsFactors=FALSE)

    print(df)
    str(df)</R>        

  <HEAD2>Excel format</HEAD2>
  You will use this format for most small data sets from
  clients. As an Excel file may contain formatting
  interfering with data loading, it is safest to turn it
  into a CSV file first, and then load it. But if you do
  need to load it directly:

  <PY>import pandas as pd

    df = pd.read_excel("data.xlsx", sheet_name=0)

    print(df)
    print(df.dtypes)

    df = pd.read_excel("data.xlsx", sheet_name="Sheet1")</PY>

  <R>library(readxl)

    df = read_excel("data.xlsx",
    sheet=1)

    df = as.data.frame(df)

    print(df)
    str(df)

    df = read_excel("data.xlsx",
    sheet="Sheet1")</R>

  <HEAD2>Hierarchical Data Format (HDF)</HEAD2>
  HDF (specifically HDF5) is an open-source file format and data model designed to store, manage, and organize large, complex, and heterogeneous datasets efficiently.

  <TODO>Need a diagrammatic representation of the format</TODO>

  <PY>import pandas as pd

    df = pd.read_hdf("data.h5", key="mydata")

    print(df)
    print(df.dtypes)

    with pd.HDFStore("data.h5", mode="r") as store:
    print(store.keys())</PY>

  You can also use:
  <PY>import h5py
    import pandas as pd

    with h5py.File("data.h5", "r") as f:

    print(list(f.keys()))

    x = f["mydata"][:]

    df = pd.DataFrame(x)</PY>

  <R>if (!requireNamespace("BiocManager", quietly=TRUE))
    install.packages("BiocManager")

    BiocManager::install("rhdf5")
    library(rhdf5)

    # Inspect the contents
    h5ls("data.h5")

    # Read a particular dataset
    x = h5read("data.h5", "mydata")

    # Convert to data frame
    df = as.data.frame(x)

    print(df)
    str(df)</R>
  <COMMENT>
    Local variables:
    cust-comp-comm: "dobookpage"
    End:
  </COMMENT>
</NOTE>@}
