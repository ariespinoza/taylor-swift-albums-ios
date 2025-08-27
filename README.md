# Taylor Swift Albums (SwiftUI + MVVM)

SwiftUI app that connects to a custom API and displays Taylor Swift albums with a **List → Detail** flow with cards and swipeable image carousel in albums with Taylor´s versions. Each ablum has a detail view with the cover, name, release date, and tracklist of that specific album.

## Requirements
- Xcode 15+ (iOS 17 target)  
- macOS 14+  
- Docker Desktop (to run the local API)  

## API
**GET** `http://localhost:4000/albums`  
**GitHub (API repo)**: `https://github.com/ariespinoza/tswift-api`

Example response:
```json
{ 
  "count": 12,
  "items": [
    {
      "id": 1,
      "name": "Taylor Swift",
      "imageName": ["Debut"],
      "releaseDate": "October 24, 2006",
      "trackList": ["Tim McGraw", "Picture to Burn", "..."]
    }
  ]
}
```

### How to run the API locally
```bash
docker run --rm -d -p 4000:3000 ghcr.io/ariespinoza/tswift-api:latest

# test:
curl http://localhost:4000/albums
```

## How to run the app
1. Open the project in **Xcode**.  
2. Run on the **iOS Simulator** → uses `http://localhost:4000/albums`.  
  

## Architecture (MVVM)
- **Models**: `Album`, `AlbumsResponse`  
- **ViewModel**: `AlbumViewModel` (`loadAPI()` with URLSession)  
- **Views**:  
  - `AlbumsTabView` (list/cards)  
  - `AlbumDetailView` (detail with swipeable carousel)  
  - `CoverImageView` (album cover from assets)  

## Error handling & loading
- **Errors**: clear messages for offline mode, timeouts, or server codes.  
- **Loading**: `ProgressView` while fetching + `.refreshable` for pull-to-refresh.  

