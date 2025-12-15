Write-Host "Installing Hybrid Local AI Code Reviewer..."

# Install Python dependencies
cd daemon
pip install -r requirements.txt

# Initialize database
python -c "from db.db import init_db; init_db()"

# Install VS Code extension
cd ../vscode-extension
npm install
npm run compile

Write-Host "Installation complete!"
Write-Host "Start daemon with: cd daemon && python start.py"
