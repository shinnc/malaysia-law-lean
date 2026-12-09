(() => {
  if (typeof window.IntersectionObserver !== "function" ||
      !window.matchMedia("(prefers-reduced-motion: no-preference)").matches) return;

  const observer = new IntersectionObserver((entries) => {
    for (const {target, isIntersecting} of entries) {
      if (!isIntersecting) continue;
      target.classList.remove("awaiting");
      observer.unobserve(target);
    }
  });

  for (const element of document.querySelectorAll("[data-observe]")) {
    element.classList.add("awaiting");
    observer.observe(element);
  }
  document.documentElement.classList.add("js");
})();
