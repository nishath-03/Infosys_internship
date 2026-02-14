$ErrorActionPreference = "Stop"

function Assert-Success ($response, $stepName) {
    if ($response.StatusCode -ne 200) {
        Write-Error "Step '$stepName' failed using status code $($response.StatusCode). Content: $($response.Content)"
    }
    Write-Host "Success: $stepName"
}

# 1. Register Farmer
$farmerEmail = "demo_farmer_$(Get-Random)@example.com"
$registerBody = @{
    name     = "Demo Farmer"
    email    = $farmerEmail
    password = "password123"
    role     = "FARMER"
} | ConvertTo-Json

Write-Host "Registering Farmer: $farmerEmail ..."
try {
    $regResponse = Invoke-WebRequest -Uri "http://localhost:8085/api/v1/auth/register" -Method Post -Body $registerBody -ContentType "application/json" -UseBasicParsing
    Assert-Success $regResponse "Registration"
}
catch {
    Write-Warning "Registration might have hit a snag or requires approval: $_"
}

# 2. Auth Admin (Use Default Super Admin)
$adminEmail = "admin@test.com"
$authBody = @{ email = $adminEmail; password = "Password@123" } | ConvertTo-Json

Write-Host "Authenticating as Default Admin ($adminEmail)..."
try {
    $adminTokenResponse = Invoke-WebRequest -Uri "http://localhost:8085/api/v1/auth/authenticate" -Method Post -Body $authBody -ContentType "application/json" -UseBasicParsing
    $adminToken = ($adminTokenResponse.Content | ConvertFrom-Json).access_token
    Write-Host "Got Admin Token"
}
catch {
    Write-Error "Failed to authenticate as Admin. Check if server is running! Error: $_"
}

# 3. Approve Farmer functionality
$farmerAuthBody = @{ email = $farmerEmail; password = "password123" } | ConvertTo-Json

try {
    # Try login first
    $farmerTokenResponse = Invoke-WebRequest -Uri "http://localhost:8085/api/v1/auth/authenticate" -Method Post -Body $farmerAuthBody -ContentType "application/json" -UseBasicParsing
    $farmerToken = ($farmerTokenResponse.Content | ConvertFrom-Json).access_token
    Write-Host "Farmer logged in successfully (Auto-approved?)"
}
catch {
    Write-Host "Farmer login failed (Expected if pending approval). Approving now..."
    # Get user ID from Admin endpoint
    try {
        $pending = Invoke-WebRequest -Uri "http://localhost:8085/api/v1/admin/pending-farmers" -Headers @{ Authorization = "Bearer $adminToken" } -UseBasicParsing
        $pendingUsers = $pending.Content | ConvertFrom-Json
        $targetUser = $pendingUsers | Where-Object { $_.email -eq $farmerEmail }
        
        if ($targetUser) {
            Write-Host "Found pending farmer ID: $($targetUser.id)"
            Invoke-WebRequest -Uri "http://localhost:8085/api/v1/admin/approve/$($targetUser.id)" -Headers @{ Authorization = "Bearer $adminToken" } -Method Put -UseBasicParsing | Out-Null
            Write-Host "Approved Farmer!"
            
            # Retry Login
            $farmerTokenResponse = Invoke-WebRequest -Uri "http://localhost:8085/api/v1/auth/authenticate" -Method Post -Body $farmerAuthBody -ContentType "application/json" -UseBasicParsing
            $farmerToken = ($farmerTokenResponse.Content | ConvertFrom-Json).access_token
            Write-Host "Farmer logged in successfully after approval!"
        } else {
            Write-Error "Could not find farmer in pending list!"
        }
    } catch {
        Write-Error "Failed during approval process: $_"
    }
}

# 4. Upload Certificate to IPFS
Write-Host "Creating dummy certificate file..."
"This is a legally valid organic certificate for demonstration." | Out-File "demo_cert.txt" -Encoding UTF8

$certificateUrl = "http://placeholder.com/cert.pdf"

# Try uploading using curl.exe (standard on Win10/11)
if (Get-Command curl.exe -ErrorAction SilentlyContinue) {
    Write-Host "Uploading certificate to IPFS (via Pinata)..."
    try {
        # Using curl.exe because Invoke-WebRequest multipart is tricky in older PowerShell
        $ipfsJson = curl.exe -s -F "file=@demo_cert.txt" http://localhost:8085/api/v1/ipfs/upload
        
        if ($ipfsJson) {
            $ipfsObj = $ipfsJson | ConvertFrom-Json
            if ($ipfsObj.success) {
                $certificateUrl = $ipfsObj.ipfsUrl
                Write-Host "IPFS Upload SUCCESS! URL: $certificateUrl"
            } else {
                Write-Warning "IPFS Upload failed logically: $($ipfsObj.message)"
            }
        }
    } catch {
        Write-Warning "Failed to execute curl upload. Using placeholder URL. Error: $_"
    }
} else {
    Write-Warning "curl.exe not found. Skipping real IPFS upload, using placeholder."
}

# 5. Add Crop with Blockchain Traceability
$cropBody = @{
    cropName       = "Organic Soybeans"
    quantity       = "5000kg"
    harvestDate    = "2024-02-20"
    certificateUrl = $certificateUrl
} | ConvertTo-Json

Write-Host "Adding Crop with Blockchain Traceability..."
try {
    $cropResponse = Invoke-WebRequest -Uri "http://localhost:8085/api/v1/crops" -Method Post -Body $cropBody -ContentType "application/json" -Headers @{ Authorization = "Bearer $farmerToken" } -UseBasicParsing
    
    $crop = $cropResponse.Content | ConvertFrom-Json
    
    Write-Host "`n==================================================="
    Write-Host "           MILESTONE 2 DEMO COMPLETE"
    Write-Host "==================================================="
    Write-Host "Crop ID         : $($crop.id)"
    Write-Host "Name            : $($crop.cropName)"
    Write-Host "Quantity        : $($crop.quantity)"
    Write-Host "Certificate URL : $($crop.qualityCertificateUrl)"
    Write-Host "Blockchain Hash : $($crop.blockchainHash)"
    Write-Host "==================================================="

    if ([string]::IsNullOrWhiteSpace($crop.blockchainHash)) {
        Write-Error "TEST FAILED: Blockchain Hash is missing! Traceability not recorded."
    } else {
        Write-Host "TEST PASSED: Crop successfully registered on Blockchain!" -ForegroundColor Green
    }
} catch {
    Write-Error "Failed to add crop: $_"
}
