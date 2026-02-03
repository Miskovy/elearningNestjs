$baseUrl = "http://localhost:3000"
$email = "test@example.com"
$password = "password123"

Write-Host "1. Signup..."
try {
    $body = @{ email = $email; password = $password } | ConvertTo-Json
    $signupResponse = Invoke-RestMethod -Uri "$baseUrl/auth/signup" -Method Post -Body $body -ContentType "application/json"
    Write-Host "Signup Success: $($signupResponse | ConvertTo-Json)"
} catch {
    Write-Host "Signup Failed (maybe already exists): $_"
}

Write-Host "2. Login..."
try {
    $body = @{ email = $email; password = $password } | ConvertTo-Json
    $loginResponse = Invoke-RestMethod -Uri "$baseUrl/auth/login" -Method Post -Body $body -ContentType "application/json"
    $token = $loginResponse.access_token
    Write-Host "Login Success. Token acquired."
} catch {
    Write-Host "Login Failed: $_"
    exit 1
}

if ($token) {
    Write-Host "3. Get Profile..."
    try {
        $profileResponse = Invoke-RestMethod -Uri "$baseUrl/auth/profile" -Method Get -Headers @{ Authorization = "Bearer $token" }
        Write-Host "Profile Success: $($profileResponse | ConvertTo-Json)"
    } catch {
        Write-Host "Profile Failed: $_"
    }
}
