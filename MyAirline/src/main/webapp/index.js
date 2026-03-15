
function goToLogin() {
    setTimeout(function () {
        window.location.href = "login_Register_Page.jsp";
    }, 1000); // 1 second delay

    return false; // 🔥 THIS STOPS DEFAULT <a> ACTION
}


// Flight Status page वर redirect करण्यासाठी function
function goToFlightStatus() {
    // browser ला flightStatus.jsp page open करायला सांगतो
    window.location.href = "flightStatus.jsp";
}

// Book A Flight (home) page वर redirect करण्यासाठी function
function goToBooking() {
    // index.jsp (home page) पुन्हा load होईल
    window.location.href = "index.jsp";
}
