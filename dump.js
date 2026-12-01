const confirmationType =
    "<%= locals.confirmationType || '' %>";
    
    
    
    
if (confirmationType === "api") {
    updateApiPreview();
} else if (confirmationType === "uploadConfig") {
    updateUploadConfigPreview();
}






