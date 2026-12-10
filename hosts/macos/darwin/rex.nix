# The Rex server, started at login with the tailnet listener, so the Rex app
# attaches to it instead of starting one on the Unix socket only. Runs the
# server the app installs ($REX_BIN_DIR), which follows app updates. launchd
# restarts it when it exits, e.g. before tailscaled is up.
let
  users = import ../../../config/users.nix;
  home = "/Users/${users.default.username}";
in
{
  launchd.user.agents.rex-server.serviceConfig = {
    ProgramArguments = [
      "${home}/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS/rex"
      "server"
      "run"
      "--extra-listen"
      "tailnet://:7297"
    ];
    RunAtLoad = true;
    KeepAlive = true;
    ThrottleInterval = 10;
    StandardOutPath = "${home}/Library/Logs/rex-server.log";
    StandardErrorPath = "${home}/Library/Logs/rex-server.log";
  };
}
