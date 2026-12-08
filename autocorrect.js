function normalizeFootText(str) {
  return String(str || "")
    .toLowerCase()
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .replace(/[^a-z0-9\s]/g, " ")
    .replace(/\s+/g, " ")
    .trim();
}

function levenshteinDistance(a, b) {
  const m = a.length, n = b.length;
  if (!m) return n;
  if (!n) return m;
  const dp = Array.from({ length: m + 1 }, (_, i) => [i]);
  for (let j = 1; j <= n; j++) dp[0][j] = j;

  for (let i = 1; i <= m; i++) {
    for (let j = 1; j <= n; j++) {
      const cost = a[i - 1] === b[j - 1] ? 0 : 1;
      dp[i][j] = Math.min(
        dp[i - 1][j] + 1,
        dp[i][j - 1] + 1,
        dp[i - 1][j - 1] + cost
      );
    }
  }
  return dp[m][n];
}

function findMatchingAnswer(userInput, questionAnswers) {
  const inputNorm = normalizeFootText(userInput);
  if (!inputNorm) return null;

  const maxTypos = inputNorm.length <= 4 ? 0 : inputNorm.length <= 7 ? 1 : 2;
  let bestMatch = null;
  let bestDistance = Infinity;

  for (const ans of questionAnswers) {
    const aliasList = Array.isArray(ans.aliases)
      ? ans.aliases
      : String(ans.aliases || "").split(",");
    const candidates = [ans.text, ...aliasList];

    for (const cand of candidates) {
      const candNorm = normalizeFootText(cand);
      if (!candNorm) continue;

      if (candNorm === inputNorm) {
        return ans;
      }

      const dist = levenshteinDistance(inputNorm, candNorm);
      if (dist <= maxTypos && dist < bestDistance) {
        bestDistance = dist;
        bestMatch = ans;
      }
    }
  }

  return bestMatch;
}