# Diagrams and Phase 5 (networking and sync)

Built: native diagrams (`CustomPainter` for edges, lanes and arrowheads; positioned widgets for nodes; tap a node for detail; step player) and the account + sync layer (Dio `ApiClient`, single-flight token refresh, `AccountStore`, push dirty records then pull by cursor, newest `updatedAt` wins).

Concepts: `CustomPainter` and path metrics (dashed lines), pure geometry kept apart from widgets so it can be unit tested, `Dio` with `validateStatus`, sharing one in-flight refresh `Future` between concurrent callers, secure storage vs web storage, testing HTTP with a fake `HttpClientAdapter`, app lifecycle (`WidgetsBindingObserver`) to sync on background.

Exercise: add retry with backoff to `ApiClient` for network failures only (never for 4xx), and prove with the fake adapter that a 400 is not retried.

Web note: a browser app calls the server from a different origin, so the FastAPI backend needs CORS (`CORSMiddleware`) before sync works from Chrome. The backend has none yet; this is a change in `backend/app/main.py`, not made here.
