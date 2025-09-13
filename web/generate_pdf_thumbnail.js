// This JS file should be loaded in web/index.html
// It uses PDF.js to render the first page of a PDF and returns a PNG base64 string
window.generatePdfThumbnail = async function(pdfBytes, callback) {
  // Load PDF.js
  if (!window.pdfjsLib) {
    callback(null);
    return;
  }
  const loadingTask = window.pdfjsLib.getDocument({data: pdfBytes});
  const pdf = await loadingTask.promise;
  const page = await pdf.getPage(1);
  const viewport = page.getViewport({scale: 1.5});
  const canvas = document.createElement('canvas');
  canvas.width = viewport.width;
  canvas.height = viewport.height;
  const context = canvas.getContext('2d');
  await page.render({canvasContext: context, viewport: viewport}).promise;
  const base64 = canvas.toDataURL('image/png').replace(/^data:image\/png;base64,/, '');
  callback(base64);
}
