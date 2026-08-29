const vscode = require('vscode');

const OPEN_CODE_URL = 'http://127.0.0.1:4096/';

class OpenCodeLauncherViewProvider {
  resolveWebviewView(webviewView) {
    webviewView.webview.options = {
      enableScripts: true,
    };

    webviewView.webview.html = this.getHtml();
    webviewView.webview.onDidReceiveMessage((message) => {
      if (message.command === 'launch') {
        vscode.commands.executeCommand('opencodeLauncher.openWebUI');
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
  <title>OpenCode</title>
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
  <button id="launch" type="button">Launch Web UI</button>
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
  const provider = new OpenCodeLauncherViewProvider();

  context.subscriptions.push(
    vscode.window.registerWebviewViewProvider(
      'opencodeLauncherView',
      provider,
    ),
    vscode.commands.registerCommand('opencodeLauncher.openWebUI', () => {
      return vscode.env.openExternal(vscode.Uri.parse(OPEN_CODE_URL));
    }),
  );
}

function deactivate() {}

module.exports = {
  activate,
  deactivate,
};