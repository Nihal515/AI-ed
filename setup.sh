#!/bin/bash

echo "================================================"
echo "Educational Analytics Dashboard - Setup Script"
echo "================================================"
echo ""

# Check Python version
echo "Checking Python version..."
python3 --version

if [ $? -ne 0 ]; then
    echo "❌ Python 3 is not installed. Please install Python 3.8 or higher."
    exit 1
fi

echo "✅ Python is installed"
echo ""

# Install dependencies
echo "Installing dependencies..."
pip install -r requirements.txt

if [ $? -ne 0 ]; then
    echo "❌ Failed to install dependencies"
    exit 1
fi

echo "✅ Dependencies installed successfully"
echo ""

# Check data folder
if [ -d "data" ]; then
    echo "✅ Data folder found"
    
    # Check for required CSV files
    required_files=("faculty_master.csv" "faculty_yearly_metrics.csv" "students_master.csv" "student_yearly_metrics.csv")
    all_files_present=true
    
    for file in "${required_files[@]}"; do
        if [ -f "data/$file" ]; then
            echo "  ✓ $file"
        else
            echo "  ✗ $file - MISSING"
            all_files_present=false
        fi
    done
    
    if [ "$all_files_present" = true ]; then
        echo ""
        echo "✅ All data files are present"
        echo ""
        echo "================================================"
        echo "Setup complete! 🎉"
        echo "================================================"
        echo ""
        echo "To start the dashboard, run:"
        echo "  streamlit run app.py"
        echo ""
        echo "The dashboard will open in your browser at:"
        echo "  http://localhost:8501"
        echo ""
    else
        echo ""
        echo "⚠️  Some data files are missing!"
        echo "Please ensure all 4 CSV files are in the 'data' folder"
    fi
else
    echo "⚠️  Data folder not found!"
    echo ""
    echo "Please create a 'data' folder and add your CSV files:"
    echo "  mkdir data"
    echo "  # Then copy your 4 CSV files into the data folder"
fi
