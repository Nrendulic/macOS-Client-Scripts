#!/bin/bash

# ----------- Configuration -----------
adminUser="yourAdminUser"      # Replace with the administrator username
adminPassword="yourAdminPassword"      # Replace with the administrator password
logFile="/var/log/bootstrap_token_reset.log"

# ----------- Logging Setup -----------
exec > >(tee -a "$logFile") 2>&1
echo "========== $(date) =========="

# ----------- Check for expect -----------
if ! command -v expect &>/dev/null; then
    echo "Expect is not installed. Installing via Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    brew install expect
fi

# ----------- Remove Bootstrap Token -----------
echo "Removing existing bootstrap token..."
/usr/bin/expect <<EOF
spawn sudo profiles remove -type bootstraptoken
expect "Enter the admin user name:"
send "$adminUser\r"
expect "Enter the password for user '$adminUser':"
send "$adminPassword\r"
expect eof
EOF

# Wait to ensure removal completes
sleep 5

# ----------- Install Bootstrap Token -----------
echo "Installing new bootstrap token..."
/usr/bin/expect <<EOF
spawn sudo profiles install -type bootstraptoken
expect "Enter the admin user name:"
send "$adminUser\r"
expect "Enter the password for user '$adminUser':"
send "$adminPassword\r"
expect eof
EOF

echo "Bootstrap token reset completed successfully."
exit 0
