importScripts('https://www.gstatic.com/firebasejs/8.3.2/firebase-app.js');
importScripts('https://www.gstatic.com/firebasejs/8.3.2/firebase-messaging.js');

firebase.initializeApp({
    apiKey: "AIzaSyCHDkSSTa2zgbnLW9P1Wk9sZPC6fLp3eKw",
    projectId: "warraty-database",
    messagingSenderId: "897038364401",
    appId: "1:897038364401:web:5e3efedded5111fd008350"
});

const messaging = firebase.messaging();
messaging.setBackgroundMessageHandler(function({data:{title,body,icon}}) {
    return self.registration.showNotification(title,{body,icon});
});
