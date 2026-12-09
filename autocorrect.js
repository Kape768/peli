(function (global) {
  const ignoredInitials = new Set(["a", "an", "and", "for", "in", "of", "on", "the", "to"]);

  function normalizeFootText(value) {
    return String(value || "")
      .toLowerCase()
      .normalize("NFD")
      .replace(/[\u0300-\u036f]/g, "")
      .replace(/[^a-z0-9\s]/g, " ")
      .replace(/\s+/g, " ")
      .trim();
  }

  function editDistance(a, b, limit) {
    if (Math.abs(a.length - b.length) > limit) return limit + 1;

    let previous = Array.from({ length: b.length + 1 }, (_, index) => index);
    for (let i = 1; i <= a.length; i++) {
      const current = [i];
      let rowMinimum = i;

      for (let j = 1; j <= b.length; j++) {
        const cost = a[i - 1] === b[j - 1] ? 0 : 1;
        current[j] = Math.min(
          previous[j] + 1,
          current[j - 1] + 1,
          previous[j - 1] + cost
        );
        rowMinimum = Math.min(rowMinimum, current[j]);
      }

      if (rowMinimum > limit) return limit + 1;
      previous = current;
    }

    return previous[b.length];
  }

  function getVariants(value) {
    const variants = [value];
    const withoutParentheses = value.replace(/\s*\([^)]*\)/g, " ").trim();
    if (withoutParentheses !== value) variants.push(withoutParentheses);

    for (const match of value.matchAll(/\(([^)]+)\)/g)) {
      variants.push(match[1]);
    }
    for (const part of value.split(/[\/|]/)) {
      variants.push(part.trim());
    }

    return variants.map(normalizeFootText).filter(Boolean);
  }

  function getCandidates(answer) {
    const aliases = Array.isArray(answer.aliases)
      ? answer.aliases
      : String(answer.aliases || "").split(",");
    const rawValues = [answer.text, ...aliases].filter(Boolean);
    const exactCandidates = new Set();
    const partialCandidates = new Set();

    for (const rawValue of rawValues) {
      const variants = getVariants(String(rawValue));
      for (const variant of variants) {
        exactCandidates.add(variant);

        const words = variant.split(" ");
        for (const word of words) {
          partialCandidates.add(word);
        }

        const initials = words
          .filter(word => !ignoredInitials.has(word))
          .map(word => word[0])
          .join("");
        if (initials.length > 1) partialCandidates.add(initials);
      }

      const uppercaseAbbreviations = String(rawValue).match(/\b[A-Z][A-Z0-9]{1,}\b/g) || [];
      for (const abbreviation of uppercaseAbbreviations) {
        exactCandidates.add(normalizeFootText(abbreviation));
      }
    }

    exactCandidates.delete("");
    partialCandidates.delete("");
    return { exact: exactCandidates, partial: partialCandidates };
  }

  function allowedTypos(input, candidate) {
    const shorterLength = Math.min(input.length, candidate.length);
    if (shorterLength < 4) return 0;
    return Math.min(3, Math.floor(shorterLength / 3));
  }

  function findMatchingAnswerMatch(userInput, questionAnswers) {
    const input = normalizeFootText(userInput);
    if (!input || !Array.isArray(questionAnswers)) return null;

    const exactMatches = new Set();
    const partialMatches = new Set();
    const fuzzyMatches = new Map();

    for (const answer of questionAnswers) {
      const candidates = getCandidates(answer);
      for (const candidate of candidates.exact) {
        if (candidate === input) {
          exactMatches.add(answer);
          continue;
        }

        const typoLimit = allowedTypos(input, candidate);
        if (!typoLimit) continue;

        const distance = editDistance(input, candidate, typoLimit);
        if (distance <= typoLimit) {
          const previousDistance = fuzzyMatches.get(answer);
          if (previousDistance === undefined || distance < previousDistance) {
            fuzzyMatches.set(answer, distance);
          }
        }
      }

      for (const candidate of candidates.partial) {
        if (candidate === input) {
          partialMatches.add(answer);
          continue;
        }

        const typoLimit = allowedTypos(input, candidate);
        if (!typoLimit) continue;

        const distance = editDistance(input, candidate, typoLimit);
        if (distance <= typoLimit) {
          const previousDistance = fuzzyMatches.get(answer);
          if (previousDistance === undefined || distance < previousDistance) {
            fuzzyMatches.set(answer, distance);
          }
        }
      }
    }

    if (exactMatches.size > 0) {
      return exactMatches.size === 1
        ? { answer: exactMatches.values().next().value, exact: true }
        : null;
    }
    if (partialMatches.size > 0) {
      return partialMatches.size === 1
        ? { answer: partialMatches.values().next().value, exact: false }
        : null;
    }
    if (fuzzyMatches.size === 0) return null;

    const bestDistance = Math.min(...fuzzyMatches.values());
    const bestMatches = Array.from(fuzzyMatches)
      .filter(([, distance]) => distance === bestDistance)
      .map(([answer]) => answer);

    return bestMatches.length === 1
      ? { answer: bestMatches[0], exact: false }
      : null;
  }

  global.findMatchingAnswerMatch = findMatchingAnswerMatch;
  global.findMatchingAnswer = function (userInput, questionAnswers) {
    const match = findMatchingAnswerMatch(userInput, questionAnswers);
    return match ? match.answer : null;
  };
})(window);
