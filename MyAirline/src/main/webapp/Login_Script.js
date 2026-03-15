const signUpButton = document.getElementById('signUp');
const signInButton = document.getElementById('signIn');
const container = document.getElementById('container');

signUpButton.addEventListener('click', () => {
    container.classList.add("right-panel-active");
});

signInButton.addEventListener('click', () => {
    container.classList.remove("right-panel-active");
});
document.addEventListener("DOMContentLoaded", function () {
    if (window.location.search.includes("error") || window.location.search.includes("msg")) {
        setTimeout(function () {
            window.history.replaceState({}, document.title, window.location.pathname);
        }, 100);
    }
});
