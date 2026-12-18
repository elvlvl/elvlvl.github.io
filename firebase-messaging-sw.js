importScripts("https://www.gstatic.com/firebasejs/10.12.2/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.12.2/firebase-messaging-compat.js");

firebase.initializeApp({
  apiKey: "AIzaSyAl8Rr7Ki9lUWPmNl25Rn436hbEYcozD0M",
  authDomain: "elvlvlproject.firebaseapp.com",
  databaseURL: "https://elvlvlproject-default-rtdb.europe-west1.firebasedatabase.app",
  projectId: "elvlvlproject",
  storageBucket: "elvlvlproject.firebasestorage.app",
  messagingSenderId: "780340348240",
  appId: "1:780340348240:web:2cbd89062d4053d1275855",
  measurementId: "G-CH7522SL18"
});

const messaging = firebase.messaging();
