# 🚀 QUICK START GUIDE

Get your dashboard running in 3 simple steps!

---

## ⚡ Quick Setup (5 minutes)

### **Step 1: Extract Files**
Extract all files from the downloaded folder. You should see:
```
dashboard-folder/
├── app.py
├── requirements.txt
├── README.md
├── setup.sh (for Mac/Linux)
├── setup.bat (for Windows)
├── QUICKSTART.md (this file)
└── data/
    ├── faculty_master.csv
    ├── faculty_yearly_metrics.csv
    ├── students_master.csv
    └── student_yearly_metrics.csv
```

### **Step 2: Run Setup Script**

**For Windows:**
```bash
# Double-click setup.bat
# OR run in command prompt:
setup.bat
```

**For Mac/Linux:**
```bash
# In terminal:
chmod +x setup.sh
./setup.sh
```

**Manual Installation (if scripts don't work):**
```bash
pip install -r requirements.txt
```

### **Step 3: Launch Dashboard**
```bash
streamlit run app.py
```

🎉 **That's it!** The dashboard will automatically open in your browser at `http://localhost:8501`

---

## 📱 First Time Using the Dashboard?

### **Navigation Overview**

**Left Sidebar:**
- 🎛️ **Global Filters** (apply to all pages)
  - Department selection
  - Month range
  - Aggregation method
- 🔔 **Anomaly Alerts** (automatic detection)
- 📄 **Page Navigation** (4 main pages)

**Main Pages:**
1. **📌 Executive Overview** - High-level KPIs and scorecards
2. **🎓 Student Analytics** - Student performance details
3. **👨‍🏫 Faculty Analytics** - Faculty efficiency and AI usage
4. **🔀 Comparative Analysis** - Cross-functional insights

### **How to Use Filters**

1. **Global Filters (Sidebar):**
   - Select departments → affects all pages
   - Choose months → focuses on specific time periods
   - Change aggregation → see mean/latest/sum

2. **Local Filters (On each page):**
   - Student page: Degree level, year, score range
   - Faculty page: Designation, experience range
   - Automatically refine the global filter results

3. **Interactive Charts:**
   - **Hover** over points to see details
   - **Click** legend items to show/hide series
   - **Zoom** by dragging on charts (double-click to reset)

### **Understanding Flashcards**

Each visualization has **2 flashcards below it:**

📊 **Statistical Analysis (Pink/Red):**
- Mean, median, standard deviation
- Outlier counts
- Correlation coefficients
- Anomaly detection results

💡 **Business Insights (Blue):**
- Actionable recommendations
- Strategic implications
- Risk identification
- Best practices

---

## 🎯 Common Use Cases

### **For Academic Leadership:**
1. Go to **Executive Overview**
2. Check department performance scorecard
3. Review anomaly alerts in sidebar
4. Export key metrics for board meeting

### **For Student Support:**
1. Go to **Student Analytics**
2. Set score range to 0-60 (at-risk students)
3. Check attendance vs performance chart
4. Review engagement analysis
5. Note students needing intervention

### **For Faculty Development:**
1. Go to **Faculty Analytics**
2. Review AI dependency vs efficiency
3. Compare by designation and experience
4. Identify training needs

### **For Strategic Planning:**
1. Go to **Comparative Analysis**
2. Review correlation matrix
3. Compare student vs faculty AI usage
4. Use department scorecard for resource allocation

---

## 🆘 Troubleshooting

### **"Data not loading" Error**

**Solution:**
1. Verify data folder exists: `ls data/` (Mac/Linux) or `dir data` (Windows)
2. Ensure all 4 CSV files are present
3. Check file names match exactly (case-sensitive)

### **"Module not found" Error**

**Solution:**
```bash
pip install -r requirements.txt --upgrade
```

### **Dashboard won't start**

**Solution:**
```bash
# Try different port
streamlit run app.py --server.port 8502

# Clear cache
streamlit cache clear
```

### **Charts not displaying**

**Solution:**
1. Clear browser cache (Ctrl+Shift+Delete)
2. Try different browser (Chrome recommended)
3. Check browser console for errors (F12)

---

## 💡 Pro Tips

### **Performance Optimization:**
- Use "Latest" aggregation for faster loading
- Limit month selection to current term
- Apply department filters early

### **Better Insights:**
- Start with Executive Overview for context
- Use anomaly alerts to prioritize actions
- Compare time periods using month filter
- Cross-reference flashcards for full picture

### **Data Export (if needed in future):**
- Take screenshots of charts (built-in browser tool)
- Copy flashcard text for reports
- Use browser print to PDF for sharing

---

## 📊 Quick Reference: Key Metrics

### **Student Metrics:**
- **Attendance %**: Class attendance percentage
- **Avg Score**: Academic performance (0-100)
- **AI Usage Hours**: Time spent with AI tools
- **Performance Delta**: Change from baseline
- **Engagement Score**: Overall participation (0-100)

### **Faculty Metrics:**
- **Teaching Hours**: Weekly teaching load
- **AI Usage Hours**: Time using AI in teaching
- **AI Dependency Ratio**: AI hours / Teaching hours
- **Efficiency Score**: Productivity metric (0-100)
- **Student Avg Score**: Performance of taught students

### **Performance Categories:**
- 🟢 **Good**: Score > 75
- 🟡 **Average**: Score 60-75
- 🔴 **Poor**: Score < 60

### **Anomaly Thresholds:**
- 🚨 Low Attendance: < 70%
- ⚠️ Low Score: < 40
- 🤖 High AI Dependency: > 1.0

---

## 🔄 Updating Data

To update with new data:
1. Replace CSV files in `data/` folder
2. Keep same file names and structure
3. Restart Streamlit (`Ctrl+C` then `streamlit run app.py`)
4. Dashboard will automatically reload with new data

---

## 📞 Need More Help?

1. Check the full **README.md** for detailed documentation
2. Review code comments in **app.py**
3. Check Python error messages for specific issues

---

## ✅ Pre-Flight Checklist

Before presenting to stakeholders:

- [ ] Data loaded successfully (no errors on startup)
- [ ] All 4 pages accessible
- [ ] Global filters working
- [ ] Charts displaying correctly
- [ ] Flashcards appearing below each chart
- [ ] Anomaly alerts showing in sidebar
- [ ] Test on presentation device/browser

---

**🎉 You're all set! Enjoy exploring your data!**

*For questions, refer to README.md or check inline code comments*
