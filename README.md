# Cloud & Local Dotfiles (Neovim)

Repositório pessoal de configurações do **Neovim** (com foco em **LaTeX** e **Verilog/SystemVerilog**), desenhado para ser **Zero-Touch** em containers na nuvem e facilmente replicável em máquinas locais.

O gerenciamento de plugins é feito com [`lazy.nvim`](https://github.com/folke/lazy.nvim), com versões travadas em `nvim/lazy-lock.json`.

---

## Estrutura

```text
dotfiles/
├── nvim/
│   ├── init.lua        # Configuração principal do Neovim
│   └── lazy-lock.json  # Versões travadas dos plugins
├── install.sh          # Cria o symlink ~/.config/nvim -> ./nvim
└── README.md
```

---

## O que está configurado

- **Clipboard**: integrado à área de transferência do sistema (`unnamedplus`).
- **Bootstrap automático**: o `lazy.nvim` é clonado automaticamente na primeira abertura do Neovim.
- **Plugins**:
  - `lervag/vimtex` — suporte a LaTeX.
  - `nvim-treesitter/nvim-treesitter` — highlight e indentação (`c`, `lua`, `vim`, `vimdoc`, `query`, `verilog`).
  - `neovim/nvim-lspconfig` — LSP `verible` configurado via API nativa do Neovim 0.11+.
- **Diagnósticos**: `virtual_text`, `signs` e `underline` desativados para manter a tela limpa.
- **Terminal rápido (`Alt + q`)**: alterna o foco entre a janela de código e o terminal embutido (abre um split inferior de 12 linhas caso ainda não exista).

---

## Deploy na Nuvem (GitHub Codespaces / Docker)

Se você está rodando em um ambiente de nuvem, **não é necessário clonar este repositório manualmente.**

O provisionamento é feito automaticamente pelo `devcontainer.json` do projeto principal via `postCreateCommand`, que baixa este repositório e executa o `install.sh`.

---

## Deploy Local (Linux / macOS)

### Pré-requisitos

- **Neovim 0.11+** (usa `vim.lsp.config` e `vim.lsp.enable`)
- **Git** (usado no bootstrap do `lazy.nvim`)
- **Verible** no `PATH` (opcional, necessário apenas para o LSP de Verilog/SystemVerilog)

### Instalação

1. Clone o repositório:

```bash
git clone https://github.com/josedercysilva/dotfiles.git
```

2. Entre na pasta clonada e execute o script de instalação (substitui `~/.config/nvim` por um symlink apontando para `./nvim`):

```bash
cd dotfiles
./install.sh
```

Na primeira vez que você abrir o `nvim`, o `lazy.nvim` fará o bootstrap automático. Para restaurar exatamente as versões travadas no lockfile, execute `:Lazy restore` dentro do Neovim.
