
# Arman Callink

Arman Callink aplikasi chatting dengan 3 fitur utama
1. Voice call menggunakan WebRTC
2. Video call menggunakan WebRTC
3. Group call menggunakan Jitsi


## Architecture
Untuk Architecture yang saya gunakan adalah Clean Architecture DDD dengan state management GetX.


## Server
Server yang saya pakai untuk chat dan WebRTC, saya pakai server matrix (matrix.org). Dan untuk server jitsi, dikarenakan sekarang server jitsi yang resmi sudah diharuskan mengirim access_token, jadi saya pakai server lain yang tidak mengharuskan mengirim access token (https://meet.engagemedia.org/)


