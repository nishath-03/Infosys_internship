$baseUrl = "http://localhost:8080/api/v1"
$adminEmail = "admin@test.com"
$adminPassword = "Password@123"

# 1. Register a NEW Farmer
$rand = Get-Random
$farmerEmail = "farmer$rand@test.com"
$farmerPassword = "password123"

Write-Host "`n[1] Registering specific Farmer: $farmerEmail..." -ForegroundColor Cyan
$regBody = @{
    name = "Demo Farmer $rand"
    email = $farmerEmail
    password = $farmerPassword
    role = "FARMER"
} | ConvertTo-Json

try {
    $regResponse = Invoke-RestMethod -Uri "$baseUrl/auth/register" -Method Post -Body $regBody -ContentType "application/json" -ErrorAction Stop
    Write-Host "Success: $($regResponse.message)" -ForegroundColor Green
} catch {
    Write-Error "Registration Failed: $_"
    exit
}

# 2. Login as Admin
Write-Host "`n[2] Logging in as Admin ($adminEmail)..." -ForegroundColor Cyan
$adminAuthBody = @{
    email = $adminEmail
    password = $adminPassword
    role = "ADMIN"
} | ConvertTo-Json

try {
    $adminLogin = Invoke-RestMethod -Uri "$baseUrl/auth/authenticate" -Method Post -Body $adminAuthBody -ContentType "application/json" -ErrorAction Stop
    $adminToken = $adminLogin.access_token
    Write-Host "Admin Logged In. Token length: $($adminToken.Length)" -ForegroundColor Green
} catch {
    Write-Error "Admin Login Failed. Check if admin credentials in DatabaseSeeder match '$adminEmail'."
    Write-Error $_
    exit
}

# 3. List Pending Farmers
Write-Host "`n[3] Fetching Pending Farmers..." -ForegroundColor Cyan
$headers = @{ Authorization = "Bearer $adminToken" }
try {
    $pending = Invoke-RestMethod -Uri "$baseUrl/admin/pending-farmers" -Method Get -Headers $headers -ErrorAction Stop
    
    # PowerShell sometimes converts single item array to object, ensure array
    if ($pending -isnot [System.Array]) { $pending = @($pending) }
    
    $targetUser = $pending | Where-Object { $_.email -eq $farmerEmail }
    if ($targetUser) {
        Write-Host "Found Pending Farmer: $($targetUser.email) (ID: $($targetUser.id))" -ForegroundColor Green
    } else {
        Write-Error "Could not find the newly registered farmer ($farmerEmail) in the pending list!"
        Write-Host "Current Pending List: $(($pending).email -join ', ')"
        exit
    }
} catch {
    Write-Error "Fetch Pending Failed: $_"
    exit
}

# 4. Approve Farmer
Write-Host "`n[4] Approving Farmer (ID: $($targetUser.id))..." -ForegroundColor Cyan
try {
    $approveMsg = Invoke-RestMethod -Uri "$baseUrl/admin/approve/$($targetUser.id)" -Method Put -Headers $headers -ErrorAction Stop
    Write-Host "Approval Response: $approveMsg" -ForegroundColor Green
} catch {
    Write-Error "Approval Failed: $_"
    exit
}

# 5. Login as Farmer
Write-Host "`n[5] Logging in as the new Farmer..." -ForegroundColor Cyan
$farmerAuthBody = @{
    email = $farmerEmail
    password = $farmerPassword
    role = "FARMER"
} | ConvertTo-Json

try {
    $farmerLogin = Invoke-RestMethod -Uri "$baseUrl/auth/authenticate" -Method Post -Body $farmerAuthBody -ContentType "application/json" -ErrorAction Stop
    $farmerToken = $farmerLogin.access_token
    
    if ([string]::IsNullOrEmpty($farmerToken)) {
        Write-Error "Login returned success but token is missing/null!"
        exit
    }
    
    Write-Host "Farmer Logged In! Token received." -ForegroundColor Green
    Write-Host "Token: $farmerToken" -ForegroundColor DarkGray
} catch {
    Write-Error "Farmer Login Failed (Account might not be active?): $_"
    exit
}

Write-Host "`n--- DEMO COMPLETE: API IS WORKING CORRECTLY ---" -ForegroundColor Magenta
