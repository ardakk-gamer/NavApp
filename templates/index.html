<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pro Navigasyon & Trafik / ETA</title>
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
    <style>
        body, html { margin: 0; padding: 0; width: 100%; height: 100%; font-family: sans-serif; }
        #map { width: 100%; height: 100vh; }
        #ui {
            position: absolute; top: 20px; left: 50%; transform: translateX(-50%);
            background: rgba(15, 23, 42, 0.95); color: white; padding: 14px 24px;
            border-radius: 14px; z-index: 1000; box-shadow: 0 4px 20px rgba(0,0,0,0.4);
            font-size: 14px; font-weight: bold; border: 1px solid rgba(255,255,255,0.15);
            text-align: center; max-width: 440px; width: 90%;
        }
        #instruction { margin-top: 6px; font-size: 13px; color: #38bdf8; font-weight: normal; }
        #eta-box { margin-top: 8px; font-size: 12px; color: #4ade80; background: rgba(0,0,0,0.3); padding: 4px 8px; border-radius: 6px; display: inline-block; }
    </style>
</head>
<body>
    <div id="ui">
        <div id="status-text">GPS uydularına bağlanılıyor...</div>
        <div id="instruction">Haritadan bir hedef seçerek navigasyonu başlat.</div>
        <div id="eta-box" style="display:none;">Tahmini Süre: <span id="eta-time">0 dk</span> | Trafik: <span id="traffic-status">Normal 🟢</span></div>
    </div>
    <div id="map"></div>

    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
    <script>
        const map = L.map('map').setView([41.0082, 28.9784], 15);
        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', { 
            maxZoom: 19,
            attribution: '© OpenStreetMap contributors'
        }).addTo(map);

        let currentLatLng = null;
        let destinationLatLng = null;
        let carMarker = null;
        let endMarker = null;
        let routeLayer = null;

        let graph = {};
        let nodeCoords = {};
        let currentRouteNodes = [];
        let isNavigating = false;

        // GPS Takibi
        if ("geolocation" in navigator) {
            navigator.geolocation.watchPosition(
                position => {
                    const lat = position.coords.latitude;
                    const lon = position.coords.longitude;
                    currentLatLng = [lat, lon];

                    if (!carMarker) {
                        map.setView(currentLatLng, 17);
                        let carIcon = L.divIcon({
                            html: '<div style="font-size: 24px; text-align: center;">🚗</div>',
                            className: 'car-icon',
                            iconSize: [30, 30],
                            iconAnchor: [15, 15]
                        });
                        carMarker = L.marker(currentLatLng, { icon: carIcon }).addTo(map);
                        document.getElementById('status-text').innerText = "Konumun alındı. Gitmek istediğin yere tıkla.";
                        fetchRoadsFromOSM(lat, lon);
                    } else {
                        carMarker.setLatLng(currentLatLng);
                        if (isNavigating && destinationLatLng) {
                            checkOffRouteAndRerouting(lat, lon);
                        }
                    }
                },
                error => { console.error("GPS Hatası:", error); },
                { enableHighAccuracy: true, maximumAge: 1000, timeout: 5000 }
            );
        } else {
            alert("Tarayıcın GPS desteklemiyor.");
        }

        async function fetchRoadsFromOSM(lat, lon) {
            const query = `[out:json][timeout:25];(way(around:1500, ${lat}, ${lon})[highway];);(._;>;);out body;`;
            try {
                let res = await fetch('https://overpass-api.de/api/interpreter?data=' + encodeURIComponent(query));
                let data = await res.json();
                buildGraph(data);
            } catch (e) { console.error("Harita çekilemedi", e); }
        }

        function buildGraph(osmData) {
            graph = {};
            nodeCoords = {};
            osmData.elements.forEach(el => {
                if (el.type === 'node') nodeCoords[el.id] = { lat: el.lat, lon: el.lon };
            });
            osmData.elements.forEach(el => {
                if (el.type === 'way' && el.nodes) {
                    for (let i = 0; i < el.nodes.length - 1; i++) {
                        let u = el.nodes[i], v = el.nodes[i+1];
                        if (nodeCoords[u] && nodeCoords[v]) {
                            let baseDist = getDist(nodeCoords[u].lat, nodeCoords[u].lon, nodeCoords[v].lat, nodeCoords[v].lon);
                            
                            // Trafik Simülasyonu: Rastgele bazı sokaklara yoğunluk katmanı ekle (%15 ihtimalle tıkalı yol)
                            let trafficMultiplier = 1.0;
                            if (Math.random() < 0.15) {
                                trafficMultiplier = 2.5; // Yoğun trafik / yavaş geçiş
                            }

                            let finalCost = baseDist * trafficMultiplier;

                            if (!graph[u]) graph[u] = {};
                            if (!graph[v]) graph[v] = {};
                            graph[u][v] = finalCost;
                            graph[v][u] = finalCost;
                        }
                    }
                }
            });
        }

        function getDist(lat1, lon1, lat2, lon2) {
            let R = 6371000;
            let dLat = (lat2-lat1) * Math.PI/180;
            let dLon = (lon2-lon1) * Math.PI/180;
            let a = Math.sin(dLat/2)**2 + Math.cos(lat1*Math.PI/180)*Math.cos(lat2*Math.PI/180)*Math.sin(dLon/2)**2;
            return R * (2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a)));
        }

        map.on('click', function(e) {
            if (!currentLatLng || Object.keys(graph).length === 0) return;

            destinationLatLng = [e.latlng.lat, e.latlng.lng];
            if (endMarker) map.removeLayer(endMarker);
            endMarker = L.marker(destinationLatLng).addTo(map).bindPopup("Hedef").openPopup();

            calculateAndDrawRoute(currentLatLng[0], currentLatLng[1], destinationLatLng[0], destinationLatLng[1]);
            isNavigating = true;
        });

        function calculateAndDrawRoute(startLat, startLon, endLat, endLon) {
            let startNodeId = findNearestNode(startLat, startLon);
            let endNodeId = findNearestNode(endLat, endLon);

            let result = runDijkstraWithCost(startNodeId, endNodeId);
            currentRouteNodes = result.path;

            if (currentRouteNodes) {
                let latlngs = currentRouteNodes.map(id => [nodeCoords[id].lat, nodeCoords[id].lon]);
                if (routeLayer) map.removeLayer(routeLayer);
                
                // Trafik yoğunluğuna göre rota rengini değiştir
                let routeColor = result.totalCost > (result.rawDistance * 1.5) ? '#f59e0b' : '#3b82f6'; // Yoğunsa turuncu, normalse mavi
                routeLayer = L.polyline(latlngs, { color: routeColor, weight: 6 }).addTo(map);

                // ETA Hesabı (Ortalama şehir içi hız: 30 km/s -> ~500 metre/dakika)
                let distanceMeters = result.rawDistance;
                let estimatedMinutes = Math.max(1, Math.round(distanceMeters / 450));

                document.getElementById('status-text').innerText = "Navigasyon Aktif 🚗";
                document.getElementById('instruction').innerText = "Rota üzerinde ilerliyorsun...";
                document.getElementById('eta-box').style.display = 'inline-block';
                document.getElementById('eta-time').innerText = estimatedMinutes + " dk (" + Math.round(distanceMeters) + " m)";
                
                if (routeColor === '#f59e0b') {
                    document.getElementById('traffic-status').innerText = "Yoğun Trafik 🟠";
                } else {
                    document.getElementById('traffic-status').innerText = "Akıcı 🟢";
                }

            } else {
                alert("Bu hedefe yol bulunamadı.");
            }
        }

        function checkOffRouteAndRerouting(lat, lon) {
            if (!currentRouteNodes || currentRouteNodes.length === 0) return;

            let minDistanceToRoute = Infinity;
            currentRouteNodes.forEach(nodeId => {
                let nCoord = nodeCoords[nodeId];
                let d = getDist(lat, lon, nCoord.lat, nCoord.lon);
                if (d < minDistanceToRoute) minDistanceToRoute = d;
            });

            if (minDistanceToRoute > 25) {
                document.getElementById('status-text').innerText = "Rotadan sapıldı! Rota yeniden hesaplanıyor...";
                document.getElementById('instruction').innerText = "Yeniden hesaplanıyor...";
                calculateAndDrawRoute(lat, lon, destinationLatLng[0], destinationLatLng[1]);
            }
        }

        function findNearestNode(lat, lon) {
            let nearest = null, minDist = Infinity;
            for (let id in nodeCoords) {
                let d = getDist(lat, lon, nodeCoords[id].lat, nodeCoords[id].lon);
                if (d < minDist) { minDist = d; nearest = id; }
            }
            return nearest;
        }

        // Dijkstra hem toplam maliyeti (trafik dahil) hem de gerçek mesafeyi döner
        function runDijkstraWithCost(startId, endId) {
            let distances = {}, previous = {}, pq = [{ id: startId, cost: 0 }], visited = new Set();
            for (let id in graph) distances[id] = Infinity;
            distances[startId] = 0;

            while (pq.length > 0) {
                pq.sort((a, b) => a.cost - b.cost);
                let curr = pq.shift();
                if (visited.has(curr.id)) continue;
                visited.add(curr.id);
                if (curr.id === endId) break;

                if (graph[curr.id]) {
                    for (let v in graph[curr.id]) {
                        let alt = distances[curr.id] + graph[curr.id][v];
                        if (alt < distances[v]) {
                            distances[v] = alt;
                            previous[v] = curr.id;
                            pq.push({ id: v, cost: alt });
                        }
                    }
                }
            }
            let path = [], c = endId;
            while (c !== undefined) { path.unshift(c); c = previous[c]; }
            
            if (path.length <= 1) return { path: null, totalCost: 0, rawDistance: 0 };

            // Gerçek ham mesafeyi ve trafikli maliyeti hesapla
            let totalCost = distances[endId];
            let rawDistance = 0;
            for(let i = 0; i < path.length - 1; i++) {
                let u = path[i], v = path[i+1];
                rawDistance += getDist(nodeCoords[u].lat, nodeCoords[u].lon, nodeCoords[v].lat, nodeCoords[v].lon);
            }

            return { path, totalCost, rawDistance };
        }
    </script>
</body>
</html>
