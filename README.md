# mobile-app-name

## Local product storage

Product records are stored offline with ObjectBox in the device's application
documents directory. The database is opened before the app UI starts, and the
existing product service handles validation and CRUD operations.

After changing an ObjectBox entity, regenerate its model with:

```sh
dart run build_runner build
```
