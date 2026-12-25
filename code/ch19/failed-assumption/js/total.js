// The function sees small whole numbers for a long time. Then a sum is too large for 32 bits, and
// at last one price is 2.5.
// ANCHOR: total
function total(prices) {
  let sum = 0;
  for (let i = 0; i < prices.length; i++) sum += prices[i];
  return sum;
}
// ANCHOR_END: total

function time(name, prices, rounds) {
  const start = process.hrtime.bigint();
  let sum = 0;
  for (let i = 0; i < rounds; i++) sum += total(prices);
  const ns = Number(process.hrtime.bigint() - start) / rounds / prices.length;
  console.log(`${name.padEnd(24)} ${ns.toFixed(2).padStart(6)} ns`);
}

const small = Array.from({ length: 1000 }, (_, i) => i % 9);
const large = small.map((x) => x + 3000000);
const half = small.slice();
half[999] = 2.5;
time("small, not yet hot", small, 10);
time("small", small, 100000);
time("large, the first time", large, 1);
time("large", large, 100000);
time("with 2.5, first time", half, 1);
time("with 2.5", half, 100000);
time("small again", small, 100000);
