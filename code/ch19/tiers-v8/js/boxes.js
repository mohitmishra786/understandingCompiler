// How many boxes can be filled with n eggs? The size of a box is known when the program starts.
const PER_BOX = Number(process.argv[2]);

// ANCHOR: full
function full(eggs) {
  return (eggs / PER_BOX) | 0;
}
// ANCHOR_END: full

function block(calls) {
  const start = process.hrtime.bigint();
  let sum = 0;
  for (let i = 0; i < calls; i++) sum = (sum + full(i)) | 0;
  const end = process.hrtime.bigint();
  if (sum === 1) console.log();
  return Number(end - start) / calls;
}

for (let calls = 10; calls <= 1e8; calls *= 10)
  console.log(`${calls.toLocaleString("en").padStart(11)} calls ${block(calls).toFixed(2).padStart(8)} ns each`);
