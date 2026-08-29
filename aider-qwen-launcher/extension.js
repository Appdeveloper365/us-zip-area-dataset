const vscode = require('vscode');

const TERMINAL_NAME = 'Aider Qwen Flutter';
const AIDER_COMMAND = 'aider --model ollama_chat/qwen2.5-coder:14b --no-auto-commits';

class AiderQwenLauncherViewProvider {
  resolveWebviewView(webviewView) {
    webviewView.webview.options = {
      enableScripts: true,
    };

    webviewView.webview.html = this.getHtml();
    webviewView.webview.onDidReceiveMessage((message) => {
      if (message.command === 'launch') {
        vscode.commands.executeCommand('aiderQwenLauncher.launch');
      }
    });
  }

  getHtml() {
    return `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta http-equiv="Content-Security-Policy" content="default-src 'none'; style-src 'unsafe-inline'; script-src 'unsafe-inline';">
  <title>Aider Qwen Flutter</title>
  <style>
    body {
      padding: 16px;
      color: var(--vscode-foreground);
      background: var(--vscode-sideBar-background);
      font-family: var(--vscode-font-family);
    }

    button {
      width: 100%;
      padding: 8px 12px;
      border: 0;
      color: var(--vscode-button-foreground);
      background: var(--vscode-button-background);
      cursor: pointer;
    }

    button:hover {
      background: var(--vscode-button-hoverBackground);
    }

    button:focus-visible {
      outline: 1px solid var(--vscode-focusBorder);
      outline-offset: 2px;
    }
  </style>
</head>
<body>
  <button id="launch" type="button">Launch Aider Qwen</button>
  <script>
    const vscode = acquireVsCodeApi();
    document.getElementById('launch').addEventListener('click', () => {
      vscode.postMessage({ command: 'launch' });
    });
  </script>
</body>
</html>`;
  }
}

function activate(context) {
  const provider = new AiderQwenLauncherViewProvider();

  context.subscriptions.push(
    vscode.window.registerWebviewViewProvider(
      'aiderQwenLauncherView',
      provider,
    ),
    vscode.commands.registerCommand('aiderQwenLauncher.launch', () => {
      const workspaceFolder = vscode.workspace.workspaceFolders?.[0];
      const existingTerminal = vscode.window.terminals.find(
        (terminal) => terminal.name === TERMINAL_NAME,
      );
      const terminal = existingTerminal ?? vscode.window.createTerminal({
        name: TERMINAL_NAME,
        cwd: workspaceFolder?.uri.fsPath,
        env: {
          OLLAMA_API_BASE: 'http://127.0.0.1:11434',
        },
      });

      terminal.show();
      if (!existingTerminal) {
        terminal.sendText(AIDER_COMMAND, true);
      }
    }),
  );
}

function deactivate() {}

module.exports = {
  activate,
  deactivate,
};