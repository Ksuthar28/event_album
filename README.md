# 📸 Event Album App

A Flutter app that displays **events and their photo albums** using a mock REST API from [MockAPI.io](https://mockapi.io).

## 🚀 Features
- Google-style login simulation
- Event list with thumbnails
- Photo grid for each event
- Fullscreen photo viewer with **Like button**
- **Slideshow mode** with Play/Pause
- State management with **Provider**
- API integration with **MockAPI.io**
- Clean folder structure + comments

---

## 🛠 Setup

### 1️⃣ Clone the repo
```bash
git clone https://github.com/your-username/event_album.git
cd event_album
```

### 2️⃣ Install dependencies
```bash
flutter pub get
```

### 3️⃣ Run app
```bash
flutter run
```


## 🔗 Mock API Setup

Creates 2 endpoints in [mockapi.io](https://mockapi.io):

### 1. Events
**Endpoint:** `/events`  
**Sample:**
```json
[
  { "id": "1", "name": "Wedding Ceremony", "thumbnailUrl": "https://picsum.photos/200" },
  { "id": "2", "name": "Birthday Party", "thumbnailUrl": "https://picsum.photos/201" }
]
```

### 2. Photos
**Endpoint:** `/photos`  
**Sample:**
```json
[
  { "id": "1", "eventId": "1", "url": "https://picsum.photos/200", "isLiked": "false" },
  { "id": "2", "eventId": "2", "url": "https://picsum.photos/201", "isLiked": "true" }
]
```

### 🧪 Bonus
### 1. Simple unit test for liking a photo toggles correctly.
### 2. Added Slideshow play/pause mode for photos.


✅ This is the **full updated codebase** with **two APIs** (Events + Photos), `isLiked` feature, and **slideshow with play/pause**.  