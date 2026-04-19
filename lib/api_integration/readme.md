## 🛠️ API Used
This project uses [JSONPlaceholder](https://jsonplaceholder.typicode.com/), a free fake API for testing and prototyping.
* **GET Endpoint:** `https://jsonplaceholder.typicode.com/posts`
* **POST Endpoint:** `https://jsonplaceholder.typicode.com/posts`

## 🧠 Core Concepts Explained

### 1. The GET Request (Reading Data)
Think of a GET request like reading a book from a library. We ask the server for information, and it sends us a giant JSON `String`. We then use `json.decode()` to convert that string into a Dart List so we can display it on the screen.

### 2. The POST Request (Sending Data)
Think of a POST request like mailing a letter. We have data in our app (a Dart Map), and we want to save it on the server. We use `json.encode()` to turn our map into a JSON string, and we add `headers` to tell the server what format we are sending.

### 3. Status Codes
* `200 OK`: The GET request was successful!
* `201 Created`: The POST request successfully created a new record!
* `400 / 404 / 500`: There was an error (either our fault or the server's fault).

## 👨‍🏫 For Students
* Run this code and click the **GET Data** button first. Watch the debug console!
* Click the **POST Data** button and look at the console to see the server's response confirming your new post.
* Try changing the data inside the `newPostData` map in the `_sendData` function to send your own custom text!
"""
