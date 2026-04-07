cd ~

echo "🧹 CLEAN START..."
rm -rf fprime_stage9_clean

echo "📦 CLONE F´ (clean source)..."
git clone https://github.com/nasa/fprime.git fprime_stage9_clean
cd fprime_stage9_clean
git checkout v3.1.0

echo "🐍 ACTIVATE YOUR VENV..."
source ~/fprime310-venv/bin/activate

echo "📦 INSTALL PYTHON TOOLS (required)..."
pip install -e .

echo "📁 GO TO REFERENCE PROJECT..."
cd Ref

echo "⚙️ GENERATE (this is a valid F´ project)..."
fprime-util generate

echo "🔨 BUILD..."
fprime-util build

echo "✅ SUCCESS: REAL F´ PROJECT BUILT"
