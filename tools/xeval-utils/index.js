'use strict';

// xeval-utils: small internal helpers for expression evaluation.

function add(a, b) {
  return a + b;
}

module.exports = { add };

if (require.main === module) {
  if (add(1, 2) !== 3 || add(-1, 1) !== 0) {
    console.error('basic checks failed');
    process.exit(1);
  }
  console.log('xeval-utils basic checks passed');
}
