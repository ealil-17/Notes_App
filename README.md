# Flutter Notes & Files App

A simple Flutter app to create folders and add different types of pages (notes, todos, files, and media) inside each folder.  
Supports file uploads, image/media attachments, plain text notes, and checklist/todo lists.

---

## ✨ Features

- **Folders**: Organize your pages by folders.
- **Add Page Dialog**: After creating a folder, add a page with one of:
  - Upload File (PDF, DOCX, etc.)
  - Upload Media (Photo/Video)
  - Create Text Note
  - Create Todo List (checklist)
- **Rich Note Model**: Supports text, todos, file/media attachments.
- **Persistent Storage**: Stores data locally with path_provider.
- **Modern UI**: Clean and easy-to-use interface.

---

## 📦 Dependencies

- [`image_picker`](https://pub.dev/packages/image_picker) – pick images/media from gallery/camera
- [`file_picker`](https://pub.dev/packages/file_picker) – pick any file type
- [`path_provider`](https://pub.dev/packages/path_provider) – save files to app directory
- [`flutter`](https://flutter.dev/)

---

## 🚀 Getting Started

1. **Clone the repo**

    ```sh
    git clone https://github.com/your-username/your-repo.git
    cd your-repo
    ```

2. **Install packages**

    ```sh
    flutter pub get
    ```

3. **Set up permissions**

    - **Android**:  
      Edit `android/app/src/main/AndroidManifest.xml` and add:
      ```xml
      <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
      <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
      <uses-permission android:name="android.permission.CAMERA"/>
      <uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
      <uses-permission android:name="android.permission.READ_MEDIA_VIDEO"/>
      ```

    - **iOS**:  
      Edit `ios/Runner/Info.plist` and add:
      ```xml
      <key>NSPhotoLibraryUsageDescription</key>
      <string>This app needs access to the photo library.</string>
      <key>NSCameraUsageDescription</key>
      <string>This app needs access to the camera.</string>
      ```

4. **Run the app**

    ```sh
    flutter run
    ```

---

## 🛠️ Project Structure

```
lib/
  main.dart
  models/
    note.dart
    folder.dart
  screens/
    folder_screen.dart
    page_screen.dart
  widgets/
    add_page_dialog.dart
    note_card.dart
    ...
```

---

## 📚 Usage

- Create a folder.
- Tap "Add Page" in a folder.
- Choose to upload a file, upload media, create a note, or make a todo list.
- Your content is stored locally on the device.

---

## 🧩 Customization

- Add cloud storage or sync by integrating with services like Firebase.
- Expand note types and features as needed.

---

## 🤝 Contributions

PRs welcome! Please open issues for feature requests or bugs.

---

## 📄 License

[MIT](LICENSE)
