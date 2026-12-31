@{<NOTE>
<TITLE>Making plots</TITLE>
<HEAD1>Making plots</HEAD1>
Python and R have quite a few different plotting packages. We
shall discuss two of them here. <CODE>matplotlib</CODE>
and <CODE>seaborn</CODE> for Python and <CODE>ggplot2</CODE> for
R. These packages are somewhat overwhelming. Let us understand
their philosophies first.

<HEAD2>Philosophy of Python plots</HEAD2>
<CODE>matplotlib</CODE> is the lowlevel plotting package,
and <CODE>seaborn</CODE> uses it to create high level plots.

We shall always start with the following imports:
<PY>
import matplotlib.pyplot as plt
import seaborn as sns
</PY>
Now imagine the plotting as being done on a number of different
  pages, each called a <TERM>figure</TERM> in Python's
  jargon. Each figure can hold a rectangular array of plots, each
called an <TERM>axes</TERM>. This is how you get hold of them:
<PY>
fig, ax = plt.subplots(2,3)
</PY>
Even if you have a single page and a
single plot on it, you should use <CODE>subplots</CODE> as
<PY>
fig, ax = plt.subplots()
</PY>



Now remember that:
<UL>
  <LI>When you plot, you plot on an axes: <CODE>ax.plot()</CODE></LI>
  <LI>When you save a plot as a file, you save a figure: <CODE>fig.savefig()</CODE></LI>
  <LI>When you display the plots, you show all the pages
  together: <CODE>plt.show()</CODE></LI>
</UL>
If you have just one page with only one plot on it,
then  <CODE>plt.plot()</CODE> and <CODE>plt.savefig()</CODE> will
also work. But for multiple plots, you must stick to using
figures for saving and axes for plotting to avoid unexpected
behaviours. Also no plots are shown until you call <CODE>plt.show()</CODE>.

<HEAD2>Philosophy of R plots</HEAD2>
Just as Python has a lowlevel package and a highlevel one sitting
on its top, R also has two levels. The lower level routine is
called <CODE>plot</CODE> and is part of base R (i.e., no package
is needed for that). There are many higher level plotting
packages in R. We shall use <CODE>ggplot2</CODE>. It has an
interesting philosophy that is given in <LINK to="https://ggplot2-book.org/mastery.html">this
  ggplot2 book chapter</LINK>. 

<HEAD2>The main plot categories</HEAD2>

<HEAD3>Histogram</HEAD3>
<PY>
import matplotlib.pyplot as plt
import seaborn as sns

df = sns.load_dataset("mpg").dropna(subset=["mpg"])
ax = sns.histplot(data=df, x="mpg", bins=8, color="#2b6cb0")
ax.set_title("Fuel Efficiency Distribution")
ax.set_xlabel("Miles per Gallon")
ax.set_ylabel("Count")
plt.tight_layout()
plt.show()
</PY>
<R>
library(ggplot2)

ggplot(mtcars, aes(x = mpg)) +
  geom_histogram(bins = 8, fill = "#2b6cb0", color = "white") +
  labs(title = "Fuel Efficiency Distribution", x = "Miles per Gallon", y = "Count")
</R>
<HEAD3>Box-n-whisker plot</HEAD3>
<PY>
import matplotlib.pyplot as plt
import seaborn as sns

df = sns.load_dataset("mpg").dropna(subset=["cylinders", "mpg"])
ax = sns.boxplot(data=df, x="cylinders", y="mpg")
ax.set_title("MPG by Cylinder Count")
ax.set_xlabel("Cylinders")
ax.set_ylabel("Miles per Gallon")
plt.tight_layout()
plt.show()
</PY>
<R>
library(ggplot2)

ggplot(mtcars, aes(x = factor(cyl), y = mpg, fill = factor(cyl))) +
  geom_boxplot(show.legend = FALSE) +
  labs(title = "MPG by Cylinder Count", x = "Cylinders", y = "Miles per Gallon")
</R>
<HEAD3>Bar chart</HEAD3>
<PY>
import matplotlib.pyplot as plt
import seaborn as sns

df = sns.load_dataset("mpg").dropna(subset=["cylinders"])
ax = sns.countplot(data=df, x="cylinders", color="#2b6cb0")
ax.set_title("Vehicle Count by Cylinder Group")
ax.set_xlabel("Cylinders")
ax.set_ylabel("Number of Cars")
plt.tight_layout()
plt.show()
</PY>

<R>
library(ggplot2)

ggplot(mtcars, aes(x = factor(cyl))) +
  geom_bar(fill = "#2b6cb0") +
  labs(title = "Vehicle Count by Cylinder Group", x = "Cylinders", y = "Number of Cars")
</R>
<HEAD3>Line chart</HEAD3>
<PY>
import matplotlib.pyplot as plt
import seaborn as sns

flights = sns.load_dataset("flights")
annual = flights.groupby("year", as_index=False)["passengers"].sum()

ax = sns.lineplot(data=annual, x="year", y="passengers", marker="o", color="#2b6cb0")
ax.set_title("Total Passengers by Year")
ax.set_xlabel("Year")
ax.set_ylabel("Passengers")
plt.tight_layout()
plt.show()
</PY>

<R>
library(ggplot2)

ggplot(economics, aes(x = date, y = unemploy)) +
  geom_line(color = "#2b6cb0", linewidth = 0.8) +
  labs(title = "US Unemployment Over Time", x = "Date", y = "Unemployed (Thousands)")
</R>

<HEAD3>Scatter plot</HEAD3>
<PY>
import matplotlib.pyplot as plt
import seaborn as sns

df = sns.load_dataset("mpg").dropna(subset=["horsepower", "mpg"])
ax = sns.regplot(
    data=df,
    x="horsepower",
    y="mpg",
    scatter_kws={"alpha": 0.7, "color": "#2b6cb0"},
    line_kws={"color": "#c53030"},
    ci=None,
)
ax.set_title("Horsepower vs. Fuel Efficiency")
ax.set_xlabel("Horsepower")
ax.set_ylabel("Miles per Gallon")
plt.tight_layout()
plt.show()
</PY>

<R>
library(ggplot2)

ggplot(mtcars, aes(x = hp, y = mpg)) +
  geom_point(color = "#2b6cb0", alpha = 0.8) +
  geom_smooth(method = "lm", se = FALSE, color = "#c53030") +
  labs(title = "Horsepower vs. Fuel Efficiency", x = "Horsepower", y = "Miles per Gallon")
</R>

<HEAD3>Pie chart</HEAD3>
<PY>
import matplotlib.pyplot as plt

# Data
categories = ['Housing', 'Food', 'Transportation', 'Utilities', 'Savings']
expenses = [1200, 450, 300, 200, 500]
colors = ['#ff9999', '#66b3ff', '#99ff99', '#ffcc99', '#c2c2f0']
explode = (0.05, 0, 0, 0, 0)  # Slightly pull out the first slice

# Create chart
plt.figure(figsize=(7, 7))
plt.pie(
    expenses,
    labels=categories,
    colors=colors,
    explode=explode,
    autopct='%1.1f%%',  # Show percentages
    startangle=140,     # Rotate starting position
    wedgeprops={'edgecolor': 'white', 'linewidth': 1.5}
)

plt.title('Monthly Expense Breakdown', fontsize=14, fontweight='bold')
plt.axis('equal')  # Ensures the pie is drawn as a circle
plt.show()
</PY>
Simple:
<R>
# Data
values <- c(40, 20, 15, 10, 15)
categories <- c("Housing", "Food", "Transport", "Utilities", "Savings")

# Calculate percentages for labels
pct <- round(values / sum(values) * 100, 1)
labels <- paste(categories, "-", pct, "%", sep = " ")

# Create chart
pie(
  values,
  labels = labels,
  main = "Monthly Budget Breakdown",
  col = rainbow(length(values)),
  init.angle = 90
)
</R>
Fancy:
<R>
library(ggplot2)

# Data
df <- data.frame(
  category = c("Housing", "Food", "Transport", "Utilities", "Savings"),
  value = c(40, 20, 15, 10, 15)
)

# Create chart
ggplot(df, aes(x = "", y = value, fill = category)) +
  geom_bar(stat = "identity", width = 1, color = "white") +
  coord_polar("y", start = 0) +
  theme_void() +  # Removes background grid and axes
  labs(title = "Monthly Budget Breakdown", fill = "Category") +
  geom_text(
    aes(label = paste0(value, "%")),
    position = position_stack(vjust = 0.5),
    color = "white",
    fontface = "bold"
  )
</R>
<HEAD3>Heat map</HEAD3>
<PY>
import matplotlib.pyplot as plt
import seaborn as sns

df = sns.load_dataset("mpg")[["mpg", "displacement", "horsepower", "weight"]].dropna()
corr = df.corr()

ax = sns.heatmap(corr, annot=True, fmt=".2f", cmap="RdBu_r", center=0, vmin=-1, vmax=1)
ax.set_title("Correlation Matrix")
plt.tight_layout()
plt.show()
</PY>

<R>
library(ggplot2)

corr_mat = cor(mtcars[, c("mpg", "disp", "hp", "wt")])
corr_df = as.data.frame(as.table(corr_mat))
names(corr_df) = c("Var1", "Var2", "Correlation")

ggplot(corr_df, aes(x = Var1, y = Var2, fill = Correlation)) +
  geom_tile(color = "white") +
  scale_fill_gradient2(low = "#2b6cb0", mid = "white", high = "#c53030",
                       midpoint = 0, limits = c(-1, 1)) +
  labs(title = "Correlation Matrix", x = NULL, y = NULL)
                  </R>

<HEAD2>Saving plots</HEAD2>

  For saving/exporting use ggsave() and fig.saveFig().

<PY>
import matplotlib.pyplot as plt

fig,ax = plt.subplots()
ax.plot([1, 2, 3, 4], [10, 20, 25, 30])
ax.title("Sample Line Plot")

# Save the plot BEFORE calling plt.show()
fig.savefig("my_plot.png", dpi=300, bbox_inches="tight")

plt.show()
</PY>

<PY>
  ax.set_title("local title")
  fig.suptitle("global title")

  # All public methods and attributes on ax
public_items = [m for m in dir(ax) if not m.startswith("_")]
print(public_items)

# Filter specifically for setter methods (like set_title, set_xlabel, set_xlim)
setters = [m for m in dir(ax) if m.startswith("set_")]
print(setters)
</PY>

<R>
library(ggplot2)

# 1. Create and store a plot in a variable
p <- ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point() +
  labs(title = "Car Weight vs. MPG")

# 2. Explicit save (Recommended - works like fig.savefig)
ggsave("my_plot.png", plot = p, width = 8, height = 5, units = "in", dpi = 300)

# 3. Implicit save (Works like plt.savefig - saves whichever plot ran last)
ggsave("last_plot.pdf")

     </R>

See: 
<HEAD2>Data summary</HEAD2>
<PY>
data.describe()
</PY>

<R>
summary(dat)
</R>
<COMMENT>
Local variables:
  cust-comp-comm: "dobookpage"
End:
</COMMENT>
</NOTE>@}
