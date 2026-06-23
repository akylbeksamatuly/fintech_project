import pandas as pd
import numpy as np
import matplotlib.pyplot as plt

# =========================
# DATA (өтінімдер)
# =========================

data = {
    "region": ["Almaty", "Astana", "Almaty", "Shymkent", "Astana", "Almaty"],
    "hour": [9, 10, 11, 12, 13, 14],
    "amount": [50000, 70000, 150000, 40000, 90000, 300000],
    "reject_rate": [10, 15, 20, 10, 25, 30]
}

df = pd.DataFrame(data)

print("📊 Data:")
print(df)

# =========================
# STATISTICS
# =========================

mean_val = df["amount"].mean()
std_val = df["amount"].std()

df["anomaly"] = abs(df["amount"] - mean_val) > std_val

print("\n🚨 Anomalies:")
print(df[df["anomaly"] == True])

# =========================
# GRAPH 1: hourly requests
# =========================

hour_count = df.groupby("hour")["amount"].count()

plt.figure()
plt.bar(hour_count.index, hour_count.values)
plt.title("Hourly Applications Count")
plt.xlabel("Hour")
plt.ylabel("Count")
plt.show()

# =========================
# GRAPH 2: reject rate
# =========================

reject = df.groupby("hour")["reject_rate"].mean()

plt.figure()
plt.plot(reject.index, reject.values)
plt.title("Reject Rate by Hour")
plt.xlabel("Hour")
plt.ylabel("Reject %")
plt.show()