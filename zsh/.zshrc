
# >>> POKETERM SCRIPT BEGIN >>>
export PATH="/home/rob/.local/bin:$PATH"
if command -v poketerm >/dev/null 2>&1; then
  poketerm
fi
# <<< POKETERM SCRIPT END <<<
export PATH="$HOME/.local/bin:$HOME/go/bin:$HOME/.cargo/bin:$PATH"
eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/mytheme.omp.json)"
