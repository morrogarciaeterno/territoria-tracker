TERRITORIA TRACKER - MVP

1) PLATAFORMA
- Abre index.html para probarla.
- Puedes importar un JSON de viaje.
- Para conectarla al Worker, edita API_BASE cerca del final de index.html.

2) CLOUDFLARE
- Crea una base D1.
- Ejecuta schema.sql en D1.
- Crea un Worker, pega worker.js y vincula D1 con el nombre DB.
- Opcional: crea el secreto API_KEY.

3) FORMATO QUE DEBE ENVIAR ANDROID
{
  "driverId":"NICOLAS_001",
  "vehicleId":"AA123BB",
  "tripId":"TRIP_...",
  "tripLabel":"VIAJE 01",
  "startedAt":"2026-12-07T18:00:00-03:00",
  "endedAt":"2026-12-07T18:30:00-03:00",
  "origin":"Godoy Cruz",
  "destination":"Ciudad",
  "distanceKm":18.4,
  "durationSec":1800,
  "avgSpeedKmh":42,
  "maxSpeedKmh":91,
  "brakings":1,
  "accelerations":2,
  "turns":0,
  "schoolSpeeding":0,
  "speeding":0,
  "points":[{"seq":0,"lat":-32.9255,"lon":-68.8442,"time":"18:00:00","speedKmh":0,"bearing":0,"accuracy":4}],
  "events":[{"type":"FRENADA BRUSCA","icon":"!","detail":"Desaceleracion repentina","lat":-32.92,"lon":-68.84,"time":"18:12:10","speedKmh":62}]
}

IMPORTANTE
El MainActivity pegado en el chat esta escapado como HTML y tiene URLs convertidas en etiquetas <a>. Para corregirlo sin romperlo, sube el archivo MainActivity.kt real y mapa_tablet.html real. No pegues la version escapada del chat en Android Studio.
