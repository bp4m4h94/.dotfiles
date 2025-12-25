# 自動找出所有 .symlink 檔案並建立連結
for src in $(find ~/.dotfiles -name "*.symlink"); do
  dst="$HOME/.$(basename "${src%.symlink}")"
  ln -sf "$src" "$dst"
done