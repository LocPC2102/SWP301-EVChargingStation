/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */


// File: /evgrid-demo-staff/assets/js/staff-scripts.js

document.addEventListener('DOMContentLoaded', () => {
    const sidebar = document.getElementById('staff-sidebar');
    const toggleBtn = document.getElementById('staff-sidebar-toggle');
    const closeBtn = document.getElementById('staff-sidebar-close');
    const backdrop = document.getElementById('sidebar-backdrop');

    // Kiểm tra kỹ xem tất cả element có tồn tại không
    if (sidebar && toggleBtn && closeBtn && backdrop) {

        // Mở sidebar
        toggleBtn.addEventListener('click', () => {
            sidebar.classList.add('open');
            backdrop.classList.add('show');
        });

        // Đóng sidebar (bằng nút X)
        closeBtn.addEventListener('click', () => {
            sidebar.classList.remove('open');
            backdrop.classList.remove('show');
        });

        // Đóng sidebar (bằng cách click vào backdrop)
        backdrop.addEventListener('click', () => {
            sidebar.classList.remove('open');
            backdrop.classList.remove('show');
        });
    }
});

// Hàm định dạng số tiền theo format "50.000"
function formatCurrency(value) {
    return value.toString().replace(/\B(?=(\d{3})+(?!\d))/g, '.');
}

// Hàm xóa định dạng (trả về số nguyên)
function unformatCurrency(value) {
    return value.replace(/\./g, '');
}

// Cập nhật giá trị khi người dùng nhập vào ô Top-up Amount
document.getElementById('topupAmount').addEventListener('input', function (e) {
    const input = e.target;
    const unformattedValue = unformatCurrency(input.value); // Xóa định dạng
    if (!isNaN(unformattedValue) && unformattedValue !== '') {
        if (unformattedValue.length <= 8) { // Giới hạn số tiền tối đa 8 chữ số (99.999.999)
            input.value = formatCurrency(unformattedValue); // Định dạng lại
        } else {
            input.value = formatCurrency(unformattedValue.slice(0, 8)); // Cắt bớt nếu vượt quá
        }
    } else {
        input.value = ''; // Xóa giá trị nếu không hợp lệ
    }
});

// Validate form trước khi submit
(function () {
    const form = document.getElementById('topupForm');
    if (!form)
        return;

    form.addEventListener('submit', function (e) {
        const input = document.getElementById('topupAmount');
        const amount = parseInt(unformatCurrency(input.value)); // Xóa định dạng trước khi gửi

        if (isNaN(amount) || amount < 10000) {
            e.preventDefault();
            alert('Số tiền nạp tối thiểu là 10,000 VND');
            return false;
        }
        if (amount > 50000000) {
            e.preventDefault();
            alert('Số tiền nạp tối đa là 50,000,000 VND');
            return false;
        }

        // Cập nhật giá trị input thành số nguyên trước khi gửi
        input.value = amount;
        return true;
    });
})();