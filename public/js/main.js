/**
 * Main JavaScript file for User Management System UI handling & validation.
 */
document.addEventListener('DOMContentLoaded', function () {

    // 1. Password Visibility Toggle
    const togglePasswordBtn = document.getElementById('togglePassword');
    if (togglePasswordBtn) {
        togglePasswordBtn.addEventListener('click', function () {
            const passwordInput = document.getElementById('password');
            if (passwordInput) {
                const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
                passwordInput.setAttribute('type', type);
                this.querySelector('i').classList.toggle('fa-eye');
                this.querySelector('i').classList.toggle('fa-eye-slash');
            }
        });
    }

    // 2. Client-side Form Validation
    const userForms = document.querySelectorAll('.needs-validation');
    Array.from(userForms).forEach(function (form) {
        form.addEventListener('submit', function (event) {
            let valid = true;

            const nameInput = form.querySelector('#name');
            const emailInput = form.querySelector('#email');
            const passwordInput = form.querySelector('#password');
            const isEditForm = form.classList.contains('edit-form');

            // Name validation
            if (nameInput && nameInput.value.trim() === '') {
                nameInput.classList.add('is-invalid');
                valid = false;
            } else if (nameInput) {
                nameInput.classList.remove('is-invalid');
            }

            // Email validation
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (emailInput && (!emailRegex.test(emailInput.value.trim()))) {
                emailInput.classList.add('is-invalid');
                valid = false;
            } else if (emailInput) {
                emailInput.classList.remove('is-invalid');
            }

            // Password validation (required for add, min 6 chars if filled in edit)
            if (passwordInput) {
                const pwdVal = passwordInput.value.trim();
                if (!isEditForm && pwdVal.length < 6) {
                    passwordInput.classList.add('is-invalid');
                    valid = false;
                } else if (isEditForm && pwdVal.length > 0 && pwdVal.length < 6) {
                    passwordInput.classList.add('is-invalid');
                    valid = false;
                } else {
                    passwordInput.classList.remove('is-invalid');
                }
            }

            if (!valid) {
                event.preventDefault();
                event.stopPropagation();
            }
        }, false);
    });

    // 3. Delete Confirmation Modal Setup
    const deleteModal = document.getElementById('deleteConfirmModal');
    if (deleteModal) {
        deleteModal.addEventListener('show.bs.modal', function (event) {
            const button = event.relatedTarget;
            const userId = button.getAttribute('data-user-id');
            const userName = button.getAttribute('data-user-name');

            const modalUserName = deleteModal.querySelector('#deleteUserName');
            const deleteForm = deleteModal.querySelector('#deleteForm');
            const deleteUserIdInput = deleteModal.querySelector('#deleteUserIdInput');

            if (modalUserName) modalUserName.textContent = userName;
            if (deleteUserIdInput) deleteUserIdInput.value = userId;
        });
    }

    // 4. Auto Dismiss Alerts after 5 seconds
    const autoAlerts = document.querySelectorAll('.alert-dismissible');
    autoAlerts.forEach(function (alert) {
        setTimeout(function () {
            const bsAlert = bootstrap.Alert.getOrCreateInstance(alert);
            if (bsAlert) bsAlert.close();
        }, 5000);
    });

    // 5. Search Bar Clear Button
    const searchInput = document.getElementById('searchInput');
    const clearSearchBtn = document.getElementById('clearSearch');
    if (searchInput && clearSearchBtn) {
        searchInput.addEventListener('input', function () {
            clearSearchBtn.style.display = this.value.length > 0 ? 'block' : 'none';
        });
        clearSearchBtn.addEventListener('click', function () {
            searchInput.value = '';
            this.style.display = 'none';
            searchInput.focus();
        });
    }
});
