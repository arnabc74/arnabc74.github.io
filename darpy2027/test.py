# %% [markdown]
# # Introduction to Time Series
# In this lecture, we inspect a small series using **pandas** and **matplotlib**.
#
# Key points:
# * Series store 1D labeled data
# * `.plot()` renders directly below the cell

# %%
import pandas as pd

s = pd.Series([1, 3, 2, 5])
p=s.plot(kind="line", title="Lecture Example")
p.show()

import matplotlib.pyplot as plt
plt.ion()  # Enables live, non-blocking plot windows
plt.plot([1,2,3])
plt.show()
# %% [markdown]
# ## Summary Statistics
# We can also compute quick descriptive metrics:

# %%
s.describe()
