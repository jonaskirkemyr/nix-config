# Client-side container tooling. The engine itself (Podman, with the `docker` and
# `docker compose` commands) is part of the OS image, because it needs a systemd
# socket and setuid helpers that a dev shell cannot provide — so no docker here.
pkgs: {
  packages = with pkgs; [
    hadolint # Dockerfile linter
    dive # inspect image layers
    lazydocker # TUI; talks to the same socket as the docker CLI
  ];

  # Cheap on purpose (a stat, not `docker info`), since it runs on every shell entry.
  shellHook = ''
    case "''${DOCKER_HOST:-}" in
      unix://*) [ -S "''${DOCKER_HOST#unix://}" ] || echo "extras/containers: no container socket at $DOCKER_HOST (systemctl --user start podman.socket)" >&2 ;;
      *) echo "extras/containers: DOCKER_HOST is not set; this expects the OS image's rootless Podman socket" >&2 ;;
    esac
  '';
}
