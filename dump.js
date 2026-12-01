const alertContainer = document.getElementById("alertMessage");
const alertText = document.getElementById("alertText");

const showErrorAlert = (message) => {
    if (!alertContainer || !alertText) {
        return;
    }

    alertText.textContent = message;

    alertContainer.classList.remove(
        "d-none",
        "alert-success"
    );

    alertContainer.classList.add(
        "alert-danger",
        "show"
    );

    alertContainer.scrollIntoView({
        behavior: "smooth",
        block: "center"
    });
};

const hideAlert = () => {
    if (!alertContainer || !alertText) {
        return;
    }

    alertContainer.classList.add("d-none");
    alertContainer.classList.remove(
        "alert-danger",
        "alert-success",
        "show"
    );

    alertText.textContent = "";
};






const hasUploadConfigChanges = () => {

    const numericInputs = [
        maxFileMB,
        maxFiles,
        maxTotalMB
    ];

    const hasLimitChanges = numericInputs.some(input => {
        return input.value !== input.dataset.currentValue;
    });

    const extensionCheckboxes = document.querySelectorAll(
        ".extension-checkbox"
    );

    const hasExtensionChanges = Array.from(
        extensionCheckboxes
    ).some(checkbox => {
        const originalValue =
            checkbox.dataset.currentActive === "true";

        return checkbox.checked !== originalValue;
    });

    return hasLimitChanges || hasExtensionChanges;
};








form.addEventListener("submit", (event) => {

    const fileSize = Number(maxFileMB.value);
    const fileCount = Number(maxFiles.value);
    const totalSize = Number(maxTotalMB.value);

    const activeExtensions = document.querySelectorAll(
        ".extension-checkbox:checked"
    );

    // Validasi angka
    if (
        !Number.isInteger(fileSize) ||
        !Number.isInteger(fileCount) ||
        !Number.isInteger(totalSize) ||
        fileSize <= 0 ||
        fileCount <= 0 ||
        totalSize <= 0
    ) {
        event.preventDefault();

        showErrorAlert(
            "All upload limits must be positive whole numbers."
        );

        return;
    }

    // Validasi hubungan ukuran file dan total upload
    if (totalSize < fileSize) {
        event.preventDefault();

        showErrorAlert(
            "Max Total MB cannot be smaller than Max MB per File."
        );

        return;
    }

    // Validasi ekstensi
    if (activeExtensions.length === 0) {
        event.preventDefault();

        showErrorAlert(
            "Select at least one allowed file extension."
        );

        return;
    }

    // Validasi apakah ada perubahan
    if (!hasUploadConfigChanges()) {
        event.preventDefault();

        showErrorAlert(
            "Tidak ada perubahan konfigurasi upload. Silakan ubah pengaturan terlebih dahulu sebelum menyimpan."
        );

        return;
    }

    hideAlert();

});










form.addEventListener("input", hideAlert);
form.addEventListener("change", hideAlert);









