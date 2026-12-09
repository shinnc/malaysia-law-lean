(() => {
  "use strict";

  const root = document.documentElement;
  const copy = document.querySelector(".copy-commands");
  if (navigator.clipboard && typeof navigator.clipboard.writeText === "function") {
    copy.hidden = false;
    copy.addEventListener("click", async () => {
      const commands = document.querySelector("#reproduce-commands").textContent.trim();
      const status = document.querySelector(".copy-status");
      try {
        await navigator.clipboard.writeText(commands);
        status.textContent = "Copied.";
      } catch {
        status.textContent = "Select the commands to copy them.";
      }
    });
  }

  if (typeof window.matchMedia !== "function" || typeof window.requestAnimationFrame !== "function" ||
      !window.CSS || !CSS.supports("position", "sticky")) return;

  const motion = matchMedia("(prefers-reduced-motion: no-preference)");
  const pinFits = matchMedia("(min-height: 29rem)");
  const wide = matchMedia("(min-width: 54rem)");
  const mast = document.querySelector(".mast");
  const pin = document.querySelector(".comic-pin");
  const stage = document.querySelector(".comic-stage");
  const captions = [...document.querySelectorAll(".pose-caption")];
  const dots = [...document.querySelectorAll(".comic-dots span")];
  const hint = document.querySelector(".scroll-hint");
  const layers = Object.fromEntries([...stage.querySelectorAll("[data-layer]")].map(
    (layer) => [layer.dataset.layer, layer]
  ));
  const paths = ["link-top", "link-bottom"].map((id) => {
    const path = document.getElementById(id);
    if (typeof path.getTotalLength !== "function" || typeof path.getPointAtLength !== "function") return [];
    try {
      const length = path.getTotalLength();
      return Array.from({length: 31}, (_, index) => path.getPointAtLength(length * index / 30));
    } catch {
      return [];
    }
  });
  const hero = document.querySelector(".hero");
  const doodles = [...hero.querySelectorAll("[data-speed]")].map(
    (element) => ({element, speed: Number(element.dataset.speed)})
  );
  const pipeline = document.querySelector(".pipeline-diagram");
  const track = pipeline.querySelector(".pipeline-track");
  const trace = pipeline.querySelector(".pipeline-line");
  const packet = pipeline.querySelector(".pipeline-packet");
  const nodes = [...pipeline.querySelectorAll(".pipeline-node")];
  const nodeMarkers = nodes.map((node) => node.querySelector(".node-number"));
  const observed = [...document.querySelectorAll("[data-observe]")];
  const pendingCounts = new Map();
  const played = new WeakSet();

  const clamp = (value) => Math.min(1, Math.max(0, value));
  const segment = (progress, start, end) => clamp((progress - start) / (end - start));
  const format = new Intl.NumberFormat("en");
  let frame = 0;
  let lastTime = null;
  let dirty = true;
  let current = null;
  let target = 0;
  let activePose = -1;
  let observer;
  let navHeight = 0;

  function setOpacity(element, opacity) {
    element.style.opacity = opacity.toFixed(3);
  }

  function drawString(layer, amount, opacity = 1) {
    setOpacity(layer, amount > 0 ? opacity : 0);
    layer.firstElementChild.style.strokeDashoffset = (1 - amount).toFixed(3);
  }

  function drawComic(progress) {
    const pose = Math.min(captions.length - 1, Math.floor(progress * captions.length));
    if (pose !== activePose) {
      captions.forEach((caption, index) => caption.classList.toggle("active", pose === index));
      dots.forEach((dot, index) => dot.classList.toggle("active", pose === index));
      stage.dataset.pose = pose + 1;
      layers.robot.firstElementChild.setAttribute("href", pose === 3 ? "#verified-robot" : "#proof-robot");
      activePose = pose;
    }

    const verified = segment(progress, .6, .666);
    drawString(layers.first, segment(progress, .19, .34), 1 - verified);
    drawString(layers.second, segment(progress, .38, .51), 1 - verified);
    setOpacity(layers.good, verified);

    const walkingSecond = progress >= .51;
    const walk = walkingSecond ? segment(progress, .51, .62) : segment(progress, .4, .49);
    const points = paths[Number(walkingSecond)];
    const point = points[Math.round(walk * 30)] ?? {x: 245 + 130 * walk, y: 188};
    const park = segment(progress, .62, .75);
    const scale = .54 + .23 * park;
    const x = (point.x - 23) * (1 - park) + 329 * park;
    const step = Math.sin(walk * Math.PI * 6) * 5;
    const y = Math.max(7, point.y - 62 - step) * (1 - park) + 152 * park;
    const visibility = walkingSecond ? segment(progress, .51, .53)
      : segment(progress, .39, .42) * (1 - segment(progress, .487, .51));
    setOpacity(layers.robot, visibility);
    layers.robot.firstElementChild.setAttribute("transform", `translate(${x} ${y}) scale(${scale})`);

    drawString(layers.broken, segment(progress, .781, .887));
    setOpacity(layers.stop, segment(progress, .8, .88));
    setOpacity(hint, 1 - segment(progress, .77, 1));
  }

  function drawPipeline(offsets, distance) {
    const length = offsets.at(-1);
    const travel = Math.max(0, Math.min(length, distance));
    track.style.height = `${length}px`;
    trace.style.transform = `scaleY(${travel / length})`;
    packet.style.transform = `translateY(${travel}px)`;
    nodes.forEach((node, index) => node.classList.toggle("active", distance >= offsets[index] - .5));
  }

  function schedule() {
    if (!frame && motion.matches) frame = requestAnimationFrame(draw);
  }

  function invalidate() {
    dirty = true;
    schedule();
  }

  function draw(now) {
    frame = 0;
    // Read the current geometry only after scroll or layout changes.
    let offsets, distance, doodleScroll, nextNavHeight;
    const pinning = pinFits.matches;
    if (dirty) {
      nextNavHeight = mast.getBoundingClientRect().height;
      const viewport = window.innerHeight;
      if (pinning) {
        const box = pin.getBoundingClientRect();
        const range = box.height - stage.getBoundingClientRect().height;
        target = range > 0 ? clamp((nextNavHeight - box.top) / range) : 0;
      }

      const top = pipeline.getBoundingClientRect().top + nodeMarkers[0].getBoundingClientRect().height / 2;
      offsets = nodeMarkers.map((marker) => {
        const box = marker.getBoundingClientRect();
        return box.top + box.height / 2 - top;
      });
      distance = viewport * .7 - top;

      if (wide.matches) {
        const box = hero.getBoundingClientRect();
        doodleScroll = Math.max(0, Math.min(box.height, nextNavHeight - box.top));
      }
    }

    // Apply visual updates after all geometry reads.
    if (dirty) {
      if (nextNavHeight !== navHeight) {
        navHeight = nextNavHeight;
        document.body.style.setProperty("--nav-height", `${navHeight}px`);
      }
      drawPipeline(offsets, distance);
      if (doodleScroll !== undefined) {
        for (const {element, speed} of doodles) {
          element.style.transform = `translateY(${(doodleScroll * speed).toFixed(2)}px)`;
        }
      }
      dirty = false;
    }

    if (pinning) {
      const elapsed = lastTime === null ? 16 : now - lastTime;
      current = current === null ? target : current + (target - current) * (1 - Math.exp(-elapsed / 85));
      if (Math.abs(current - target) < .0005) current = target;
      drawComic(current);
    }

    for (const [element, counter] of pendingCounts) {
      counter.start ??= now;
      const progress = clamp((now - counter.start) / 900);
      element.textContent = format.format(Math.round(counter.value * (1 - (1 - progress) ** 3)));
      if (progress === 1) pendingCounts.delete(element);
    }

    if ((pinning && current !== target) || pendingCounts.size) {
      lastTime = now;
      schedule();
    } else {
      lastTime = null;
    }
  }

  function observe() {
    if (typeof window.IntersectionObserver !== "function") return;
    observer = new IntersectionObserver((entries) => {
      for (const {target: section, isIntersecting, intersectionRatio} of entries) {
        if (!isIntersecting || intersectionRatio < .3 || !motion.matches) continue;
        observer.unobserve(section);
        section.classList.remove("awaiting");
        played.add(section);
        for (const element of section.querySelectorAll("[data-count]")) {
          pendingCounts.set(element, {value: Number(element.dataset.count), start: null});
        }
      }
      schedule();
    }, {threshold: .3});
    for (const section of observed) {
      if (played.has(section)) continue;
      section.classList.add("awaiting");
      observer.observe(section);
    }
  }

  function syncMotion() {
    if (motion.matches) {
      root.classList.add("js");
      observe();
      invalidate();
      return;
    }
    root.classList.remove("js");
    observer?.disconnect();
    if (frame) cancelAnimationFrame(frame);
    frame = 0;
    current = null;
    lastTime = null;
    for (const section of observed) section.classList.remove("awaiting");
    for (const [element, {value}] of pendingCounts) element.textContent = format.format(value);
    pendingCounts.clear();
    for (const {element} of doodles) element.style.removeProperty("transform");
  }

  window.addEventListener("scroll", invalidate, {passive: true});
  window.addEventListener("resize", invalidate, {passive: true});
  window.addEventListener("pageshow", invalidate);
  if (typeof motion.addEventListener === "function") motion.addEventListener("change", syncMotion);
  if (typeof window.ResizeObserver === "function") {
    const layout = new ResizeObserver(invalidate);
    for (const element of [mast, pin, stage, hero, pipeline]) layout.observe(element);
  }
  syncMotion();
})();
