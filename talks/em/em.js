(() => {
"use strict";
const $ = id => document.getElementById(id);
const n = 100, trials = 5;
const choose = [1, 5, 10, 10, 5, 1];
let xs = [], oddCount = 0, sumX = 0, history = [], iteration = 0;

const clamp = p => Math.max(1e-8, Math.min(1 - 1e-8, p));
const fmt = x => Number(x).toFixed(5);

function generateData() {
  xs = [];
  oddCount = 0;
  sumX = 0;
  for (let i = 0; i < n; i++) {
    let x = 0;
    for (let j = 0; j < trials; j++) if (Math.random() < 0.5) x++;
    xs.push(x);
    sumX += x;
    if (x % 2) oddCount++;
  }
  $("odd").textContent = oddCount;
  $("even").textContent = n - oddCount;
}

function conditionalMean(p, parity) {
  let denominator = 0, numerator = 0;
  for (let k = 0; k <= trials; k++) {
    if (k % 2 !== parity) continue;
    const weight = choose[k] * p ** k * (1 - p) ** (trials - k);
    denominator += weight;
    numerator += k * weight;
  }
  return numerator / denominator;
}

function expectedTotal(p) {
  return oddCount * conditionalMean(p, 1) +
    (n - oddCount) * conditionalMean(p, 0);
}

function emUpdate(p) {
  return clamp(expectedTotal(p) / (n * trials));
}

// q(p) = P_p(X is odd). The observed likelihood has a unique
// maximizer in [0,1], apart from the flat case oddCount = n/2.
function oddProbability(p) {
  return (1 - (1 - 2 * p) ** trials) / 2;
}

function observedMLE() {
  if (oddCount === n / 2) return 0.5;
  const qHat = oddCount / n;
  return (1 - Math.sign(1 - 2 * qHat) *
    Math.abs(1 - 2 * qHat) ** (1 / trials)) / 2;
}

function logTerm(count, probability) {
  if (count === 0) return 0;
  if (probability <= 0) return -Infinity;
  return count * Math.log(probability);
}

function observedLogLikelihood(p) {
  const q = oddProbability(p);
  return logTerm(oddCount, q) + logTerm(n - oddCount, 1 - q);
}

function completeLogLikelihood(p) {
  return logTerm(sumX, p) + logTerm(n * trials - sumX, 1 - p);
}

function qLogLikelihood(p, currentP) {
  const a = expectedTotal(currentP);
  return logTerm(a, p) + logTerm(n * trials - a, 1 - p);
}

function safeMLE(x) { return clamp(x); }

function normalized(fn, maximumP) {
  const maximum = fn(maximumP);
  return p => {
    const value = fn(p);
    return Number.isFinite(value) ? Math.max(-100, value - maximum) : -100;
  };
}

function drawPlot(currentP, nextP) {
  const canvas = $("plot"), ctx = canvas.getContext("2d");
  const width = canvas.clientWidth, height = canvas.clientHeight;
  if (!width || !height) return;
  const dpr = window.devicePixelRatio || 1;
  canvas.width = Math.round(width * dpr);
  canvas.height = Math.round(height * dpr);
  ctx.setTransform(dpr, 0, 0, dpr, 0, 0);

  const left = 52, right = 14, top = 22, bottom = 34;
  const plotW = width - left - right, plotH = height - top - bottom;
  const x = p => left + p * plotW;
  const y = v => top + (-v / 100) * plotH;
  const lower = -100;

  const completeMLE = safeMLE(sumX / (n * trials));
  const obsMLE = safeMLE(observedMLE());
  const qMaxP = safeMLE(expectedTotal(currentP) / (n * trials));

  const curves = [
    { fn: normalized(p => qLogLikelihood(p, currentP), qMaxP), color: "#3187e8" },
    { fn: normalized(completeLogLikelihood, completeMLE), color: "#e28a35" },
    { fn: normalized(observedLogLikelihood, obsMLE), color: "#239b70" }
  ];

  ctx.clearRect(0, 0, width, height);
  const styles = getComputedStyle(document.body);
  ctx.font = "11px system-ui";
  ctx.fillStyle = styles.color;
  ctx.globalAlpha = 0.7;
  ctx.strokeStyle = "#8888";
  ctx.lineWidth = 1;

  for (let v = 0; v >= lower; v -= 20) {
    const yy = y(v);
    ctx.beginPath(); ctx.moveTo(left, yy); ctx.lineTo(width - right, yy); ctx.stroke();
    ctx.fillText(String(v), 12, yy + 4);
  }
  for (let v = 0; v <= 1.001; v += 0.2) {
    const xx = x(v);
    ctx.beginPath(); ctx.moveTo(xx, top); ctx.lineTo(xx, height - bottom); ctx.stroke();
    ctx.fillText(v.toFixed(1), xx - 9, height - 10);
  }
  ctx.globalAlpha = 1;

  ctx.save();
  ctx.beginPath(); ctx.rect(left, top, plotW, plotH); ctx.clip();

  for (const curve of curves) {
    ctx.beginPath();
    ctx.strokeStyle = curve.color;
    ctx.lineWidth = 2.4;
    for (let i = 0; i <= 700; i++) {
      const p = 0.0001 + i * 0.9998 / 700;
      const value = Math.max(lower, curve.fn(p));
      if (i === 0) ctx.moveTo(x(p), y(value));
      else ctx.lineTo(x(p), y(value));
    }
    ctx.stroke();
  }

  const markers = [
    { p: nextP, color: "#3187e8", label: "Q argmax" },
    { p: completeMLE, color: "#e28a35", label: "Complete MLE" },
    { p: obsMLE, color: "#239b70", label: "Observed MLE" }
  ];
  for (const marker of markers) {
    ctx.beginPath();
    ctx.setLineDash([5, 4]);
    ctx.strokeStyle = marker.color;
    ctx.lineWidth = 1.7;
    ctx.moveTo(x(marker.p), top);
    ctx.lineTo(x(marker.p), height - bottom);
    ctx.stroke();
    ctx.setLineDash([]);
  }
  ctx.restore();

  // Labels are staggered so nearby maximizers remain readable.
  const labelY = [top + 12, top + 27, top + 42];
  markers.forEach((marker, i) => {
    ctx.fillStyle = marker.color;
    const labelX = Math.max(left + 2, Math.min(width - 92, x(marker.p) + 4));
    ctx.fillText(marker.label, labelX, labelY[i]);
  });
}

function draw() {
  const p = history[iteration];
  const nextP = emUpdate(p);
  const completeMLE = sumX / (n * trials);
  const obsMLE = observedMLE();
  $("iteration").textContent = iteration;
  $("pt").textContent = fmt(p);
  $("pn").textContent = fmt(nextP);
  $("completeMLE").textContent = fmt(completeMLE);
  $("observedMLE").textContent = fmt(obsMLE);
  $("muOdd").textContent = fmt(conditionalMean(p, 1));
  $("muEven").textContent = fmt(conditionalMean(p, 0));
  $("expectedSum").textContent = fmt(expectedTotal(p));
  $("formula").textContent =
    "M-step: pₜ₊₁ = Eₚₜ[ΣXᵢ | Y₁,…,Y₁₀₀] / 500 = " +
    fmt(expectedTotal(p)) + " / 500 = " + fmt(nextP) + ".";
  $("status").textContent = iteration === 0 ? "Initial estimate" :
    "E-step and M-step at iteration " + iteration;
  $("back").disabled = iteration === 0;
  $("scrub").max = history.length - 1;
  $("scrub").value = iteration;
  $("scrubVal").textContent = iteration;
  drawPlot(p, nextP);
}

function stepForward() {
  if (iteration < history.length - 1) {
    iteration++;
  } else {
    history.push(emUpdate(history[history.length - 1]));
    iteration++;
  }
  draw();
}

function reset() {
  const p0 = Number($("init").value);
  if (!Number.isFinite(p0) || p0 <= 0 || p0 >= 1) {
    $("init").setCustomValidity("Enter an initial value strictly between 0 and 1.");
    $("init").reportValidity();
    return;
  }
  $("init").setCustomValidity("");
  generateData();
  history = [p0];
  iteration = 0;
  draw();
}

$("reset").addEventListener("click", reset);
$("init").addEventListener("input", () => $("init").setCustomValidity(""));
$("back").addEventListener("click", () => {
  if (iteration > 0) { iteration--; draw(); }
});
$("forward").addEventListener("click", stepForward);
$("scrub").addEventListener("input", () => {
  iteration = Number($("scrub").value);
  draw();
});
if ("ResizeObserver" in window) new ResizeObserver(draw).observe($("plot"));

generateData();
history = [Number($("init").value)];
draw();
})();