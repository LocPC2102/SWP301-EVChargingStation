function seeMore() {
    const exContent = document.getElementById("seeMore");
    const exBtn = document.getElementById("exBtn");
    if (exContent.style.display === "none" || exContent.style.display === "") {
        exContent.style.display = "block";
    } else {
        exContent.classList.remove("expanded");
        exContent.style.display = "none";
    }
    exBtn.style.display = "none";
}


function expandContent(element) {
    const targetId = element.getAttribute('data-target');
    const exContent = document.getElementById(targetId);

    if (!exContent) return;

    const isHidden = exContent.style.display === "none" || exContent.style.display === "";

    // Đóng tất cả các exContent khác
    const allContents = document.querySelectorAll('.content__expand');
    allContents.forEach(content => {
        if (content !== exContent) {
            content.style.display = "none";
        }
    });

    // Toggle hiển thị phần được click
    if (isHidden) {
        exContent.style.display = "block";
    } else {
        exContent.style.display = "none";
    }

    // // Ẩn nút được click (nếu cần)
    // if (element.tagName.toLowerCase() === "button" || element.tagName.toLowerCase() === "svg") {
    //     element.style.display = "none";
    // }
}
