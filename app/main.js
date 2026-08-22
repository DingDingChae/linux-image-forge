const { app, BrowserWindow, ipcMain, dialog } = require('electron');
const path = require('path');
const fs = require('fs');
const { spawn } = require('child_process');

const historyDir = () => path.join(app.getPath('userData'), 'history');
function ensureHistory() {
  fs.mkdirSync(historyDir(), { recursive: true });
  const git = path.join(historyDir(), '.git');
  if (!fs.existsSync(git)) {
    require('child_process').execFileSync('git', ['init'], { cwd: historyDir(), stdio: 'ignore' });
  }
}
function createWindow() {
  const win = new BrowserWindow({ width: 1280, height: 860, minWidth: 980, minHeight: 640, frame: false, backgroundColor: '#101318', webPreferences: { preload: path.join(__dirname, 'preload.js'), contextIsolation: true, nodeIntegration: false } });
  win.loadFile(path.join(__dirname, 'index.html'));
  ipcMain.handle('window-action', (_, action) => { if (action === 'minimize') win.minimize(); if (action === 'maximize') win.isMaximized() ? win.unmaximize() : win.maximize(); if (action === 'close') win.close(); });
  ipcMain.handle('generate-image', async (event, config) => {
    const script = path.join(__dirname, '..', 'scripts', 'image-pipeline', 'generate-image.js');
    const args = fs.existsSync(script) ? [script, '--config', JSON.stringify(config)] : [];
    const child = args.length ? spawn(process.execPath, args) : null;
    if (!child) { event.sender.send('generation-progress', { percent: 100, message: 'Preview complete (pipeline unavailable in this checkout).' }); return { ok: true, simulated: true }; }
    child.stdout.on('data', data => event.sender.send('generation-progress', { message: data.toString(), percent: 50 }));
    child.stderr.on('data', data => event.sender.send('generation-progress', { message: data.toString(), percent: 50 }));
    return await new Promise(resolve => child.on('close', code => { event.sender.send('generation-progress', { percent: code === 0 ? 100 : 0, message: code === 0 ? 'Image generated.' : 'Image generation failed.' }); resolve({ ok: code === 0, code }); }));
  });
  ipcMain.handle('save-history', (_, payload) => { ensureHistory(); const file = path.join(historyDir(), `config-${Date.now()}.json`); fs.writeFileSync(file, JSON.stringify(payload, null, 2)); require('child_process').execFileSync('git', ['add', '.'], { cwd: historyDir() }); require('child_process').execFileSync('git', ['-c', 'user.name=Linux Image Forge', '-c', 'user.email=local@linux-image-forge', 'commit', '-m', 'Save image configuration'], { cwd: historyDir(), stdio: 'ignore' }); return file; });
  ipcMain.handle('show-save', async (_, data) => { const result = await dialog.showSaveDialog(win, { defaultPath: 'unattended-config.json', filters: [{ name: 'JSON', extensions: ['json'] }, { name: 'YAML', extensions: ['yaml', 'yml'] }, { name: 'TOML', extensions: ['toml'] }] }); if (!result.canceled) fs.writeFileSync(result.filePath, data); return result; });
}
app.whenReady().then(createWindow);
app.on('window-all-closed', () => { if (process.platform !== 'darwin') app.quit(); });
