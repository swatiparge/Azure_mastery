// Tiny single-page app: the browser changes the URL without asking the server.
// Refreshing on /about only works if the server sends index.html for unknown paths.
const pages = {
  "/": "<h1>Home</h1><p>Click About, then press refresh.</p>",
  "/about": "<h1>About</h1><p>If you refreshed here and still see this, the fallback works.</p>"
};
function render() {
  const path = location.pathname;
  const view = document.getElementById("view");
  if (pages[path]) view.innerHTML = pages[path];
  else if (path.startsWith("/products/")) view.innerHTML = "<h1>Product " + path.split("/")[2] + "</h1>";
  else view.innerHTML = "<h1>Page not found (inside the app)</h1>";
}
document.addEventListener("click", (e) => {
  const a = e.target.closest("a[data-link]");
  if (!a) return;
  e.preventDefault();
  history.pushState({}, "", a.getAttribute("href"));
  render();
});
window.addEventListener("popstate", render);
render();
