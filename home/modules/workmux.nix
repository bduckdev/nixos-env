{ inputs, pkgs, ... }:

{
  home.packages = [ inputs.workmux.packages.${pkgs.system}.default ];

  xdg.configFile."workmux/config.yaml".text = ''
      dashboard:
      commit: "Commit staged changes with a descriptive message"
      merge: "!workmux merge"
      layout: stacked
      preview_size: 60
      agent_columns:
        [number, project, worktree, git, pr, window, status, time, title]
      worktree_columns: [number, project, worktree, git, pr, mux, age, agent]
      close_on_jump: true
      input_exit_key: Esc

    nerdfont: true
    agent: omp
    mode: session
    merge_strategy: rebase

    files:
      symlink:
        - .claude/settings.local.json

    windows:
      - name: neovim
        panes:
          - command: nvim .
            focus: false
      - name: shell
        panes:
          - command: zsh
            focus: false
      - name: agent
        panes:
          - command: omp
            focus: true
  '';
}
