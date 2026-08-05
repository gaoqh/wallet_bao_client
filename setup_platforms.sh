#!/bin/bash
set -e

CLEAN_PATH="/usr/bin:/bin:/usr/local/bin:/opt/homebrew/bin"

echo "=== 修复 shell 配置 ==="
if [ -f ~/.zshrc ]; then
  cp ~/.zshrc ~/.zshrc.broken 2>/dev/null || true
fi
cat > ~/.zshrc << 'ZSHRC_EOF'
# Fixed .zshrc
export PATH="/usr/bin:/bin:/usr/local/bin:/opt/homebrew/bin"
export PATH="$HOME/fvm/default/bin:$PATH"
ZSHRC_EOF
echo "已修复 ~/.zshrc"

echo ""
echo "=== 修复 pub-cache 权限 ==="
chmod -R u+w ~/.pub-cache 2>/dev/null || true
echo "已尝试修复 ~/.pub-cache 权限"

# Try common flutter locations
FLUTTER_BIN=""
for dir in \
  "$HOME/fvm/default/bin" \
  "$HOME/fvm/stable/bin" \
  "$HOME/Library/flutter/bin" \
  "$HOME/development/flutter/bin" \
  "/opt/homebrew/bin" \
  "/usr/local/bin"; do
  if [ -f "$dir/flutter" ]; then
    FLUTTER_BIN="$dir/flutter"
    break
  fi
done

if [ -z "$FLUTTER_BIN" ]; then
  # Try to find flutter in PATH with minimal environment
  FLUTTER_BIN=$(env -i PATH="$CLEAN_PATH" HOME="$HOME" which flutter 2>/dev/null || true)
fi

if [ -z "$FLUTTER_BIN" ]; then
  echo "[错误] 未找到 Flutter SDK"
  echo "请确认 Flutter 已安装，然后手动执行:"
  echo "  flutter create . --platforms=ios,android"
  exit 1
fi

echo "找到 Flutter: $FLUTTER_BIN"
echo "Flutter 版本:"
"$FLUTTER_BIN" --version || true

cd "$(dirname "$0")"

echo ""
echo "正在生成 iOS 和 Android 平台项目..."
"$FLUTTER_BIN" create . --platforms=ios,android --project-name=wallet_bao

echo ""
echo "正在获取依赖..."
"$FLUTTER_BIN" pub get

echo ""
echo "完成！"
echo ""
echo "打开 iOS 项目:"
echo "  open ios/Runner.xcworkspace"
echo ""
echo "运行应用:"
echo "  flutter run"