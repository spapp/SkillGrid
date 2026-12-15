---
id: fl-offline-first
title: Offline first: cache, queue and sync
level: 3
minutes: 12
module: Part 7: Advanced
---
Phones lose signal in lifts and trains. An offline-first app shows what it has at once, lets the user keep working, and syncs when the network returns.

## The shape

1. The UI reads from the **local database** only.
2. A **repository** refreshes the database from the server in the background.
3. Writes go to the local database **and** to an outbox queue.
4. A sync job sends the outbox when online, then pulls changes since the last sync.

```dart
class Note {
  Note(this.id, this.text, this.updatedAt);
  final String id;
  final String text;
  final DateTime updatedAt;
}

abstract class NoteDb {
  Stream<List<Note>> watchAll();
  Future<void> upsert(Note note);
  Future<void> enqueue(Note note);
}

class NoteRepository {
  NoteRepository(this.db);
  final NoteDb db;

  Stream<List<Note>> notes() => db.watchAll();

  Future<void> save(Note note) async {
    await db.upsert(note);
    await db.enqueue(note);
  }
}
```

A database with change streams (drift on SQLite, or Isar) lets the screen update by itself when the sync writes new rows.

## Conflicts

Two devices edit the same note offline. Pick a rule and write it down:

| Rule | Good for |
|---|---|
| Last write wins (by `updatedAt`) | Settings, simple notes, progress |
| Merge fields | Forms where people edit different fields |
| Keep both and ask | Documents where losing text is not acceptable |

Use server time or a version number for ordering; phone clocks are wrong more often than you think.

## Details that bite

- Give items ids on the device (UUIDs) so they exist before the server sees them.
- Make server writes **idempotent**: sending the same outbox item twice must not create two rows.
- Retry with backoff; do not hammer the server when it is down.
- Show sync state honestly: "Saved on this phone" versus "Synced".

?? Where should an offline-first screen read its data from? | The server directly | The local database* | Shared preferences | The server only refreshes the local copy.
?? Why should server writes be idempotent? | Speed | A retried outbox item must not create duplicates* | Smaller payload | Retries happen whenever the network drops mid-call.

Q: Design offline support for a notes app.
A: The UI watches a local database. Saves write locally and to an outbox with a device-made id. A sync job sends the outbox with retries and backoff to idempotent endpoints, then pulls changes since a cursor. Conflicts use a written rule such as last write wins by server version, and the UI shows whether a note is saved locally or synced.
T: Offline
