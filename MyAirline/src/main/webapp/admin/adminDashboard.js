document.addEventListener("DOMContentLoaded", function () {

    const canvas = document.getElementById("airlineChart");
    if (!canvas) return;

    new Chart(canvas, {
        type: "pie",
        data: {
            labels: airlineLabels,
            datasets: [{
                data: airlineData
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                datalabels: {
                    color: "#fff",
                    font: {
                        weight: "bold",
                        size: 14
                    },
                    formatter: value => value
                },
                tooltip: {
                    callbacks: {
                        label: ctx =>
                            ctx.label + ": " + ctx.parsed + " Flights"
                    }
                }
            }
        },
        plugins: [ChartDataLabels]
    });

});
