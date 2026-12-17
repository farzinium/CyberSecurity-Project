Get-NetConnectionProfile
New-NetFirewallRule `
-DisplayName "Lab-Allow-ICMPv4-Ping" `
-Direction Inbound `
-Protocol ICMPv4 `
-IcmpType 8 `
-RemoteAddress 192.168.1.0/24 `
-Action Allow `
-Profile Private
New-NetFirewallRule `
-DisplayName "Lab-Allow-TCP-8000" `
-Direction Inbound `
-Protocol TCP `
-LocalPort 8000 `
-RemoteAddress 192.168.1.0/24 `
-Action Allow `
-Profile Private