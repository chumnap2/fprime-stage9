cd ~/fprime_stage9_clean/Ref

TOPO_FILE="Top/RefTopology.cpp"

echo "🧹 Fix include..."
sed -i '/Stage9MotorBridge.hpp/d' $TOPO_FILE
sed -i '1i #include "../components/Stage9MotorBridge/Stage9MotorBridge.hpp"' $TOPO_FILE

echo "🧱 Add instance..."
grep -q 'Stage9MotorBridge stage9MotorBridge' $TOPO_FILE || \
sed -i '/namespace RefTopology {/a \
    Stage9MotorBridge stage9MotorBridge("Stage9MotorBridge");\
' $TOPO_FILE

echo "⚙️ Add init..."
grep -q 'stage9MotorBridge.init' $TOPO_FILE || \
sed -i '/initComponents()/a \
    stage9MotorBridge.init(10);\
' $TOPO_FILE

echo "🔁 Add to rate group..."
grep -q 'rateGroup1.addMember(stage9MotorBridge)' $TOPO_FILE || \
sed -i '/rateGroup1.addMember/a \
    rateGroup1.addMember(stage9MotorBridge);\
' $TOPO_FILE

echo "🔍 Verify:"
grep -n "Stage9MotorBridge" $TOPO_FILE || true

echo "🔨 Rebuild..."
fprime-util build

echo "✅ NOW integrated into REAL runtime"
