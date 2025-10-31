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