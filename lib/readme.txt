this is a spotify lite project basically u can look up songs and add them as favorite 
 
 (must do to be able to look up spotify songs)
 -token should be restarted every 30mins cuz t dies and here is the terminal command to get new token just paste it down :
 (Invoke-RestMethod -Uri "https://accounts.spotify.com/api/token" -Method Post -Body "grant_type=client_credentials&client_id=3416526a723f43ecaf0762d739ee7d8f&client_secret=c7aa89805df440e78ae8e2fb4916392b" -ContentType "application/x-www-form-urlencoded").access_token

 -in the pubspec.yaml should add this dependencies:
 dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.5+1
  http: ^1.1.0
  audioplayers: ^6.5.1
  firebase_core: ^4.3.0
  firebase_auth: ^6.1.3
  shared_preferences: ^2.5.4
  cloud_firestore: ^6.1.1